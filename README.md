# gen-ia-custom-instructions

Personal customizations and configurations for AI tools.

## Files

- `instructions.md` — System instructions for AI CLIs (Gemini, etc.)
- `coding-standards-template.md` — CLAUDE.md template for coding standards (code style, tests, structure, logging)
- `statusline-command.sh` — Claude Code statusline (Linux/macOS): model, effort, context window + rate-limit progress bars
- `statusline-command.ps1` — Same statusline for Windows (PowerShell, no dependencies)

---

## How to Use

### Gemini CLI (Linux / Windows)
Pass the raw file URL or local path to your CLI configuration:
```bash
# Example loading directly from GitHub Raw
gemini-cli --system-instruction="$(curl -s https://raw.githubusercontent.com/imdoamaral/gen-ia-customized-instructions/master/instructions.md)"
```

### Claude Code Statusline

Displays the model, effort level and colored progress bars in the Claude Code terminal UI:

```
Opus 5.5 · medium  |  ctx [████████░░░░░░░░░░░░] 42% 84k/200k  5h [██░░░░░░░░] 18%  7d [█░░░░░░░░░] 9%
```

The script reads the model name, effort level, context window usage and rate limits (5h/7d) from the JSON piped by Claude Code and renders color-coded bars (green → yellow → red).

#### Linux / macOS

Requires `jq`. Add to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "sh /path/to/statusline-command.sh"
  }
}
```

#### Windows

`statusline-command.ps1` is a PowerShell port with the same output and no external dependencies (no `jq`, no Git Bash). Requires PowerShell 7 (`pwsh`). Add to `%USERPROFILE%\.claude\settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "pwsh -NoProfile -File C:/Users/<you>/.claude/statusline-command.ps1"
  }
}
```

> **Note:** Rate-limit bars only appear for paid Claude.ai subscribers after the first API response.
