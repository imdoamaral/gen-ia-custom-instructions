# gen-ia-custom-instructions

## Files
- `instructions.md` — Instructions for Gen. AI
- `coding-standards-template.md` — CLAUDE.md template for coding standards (Source in the file)
- `statusline-command.sh` — My Claude Code statusline (Linux/macOS)
- `statusline-command.ps1` — Same statusline for Windows

---

## Claude Code Statusline
Displays the model, effort level and colored progress bars in the Claude Code terminal UI:

```
Opus 5.5 · medium  |  ctx [████████░░░░░░░░░░░░] 42% 84k/200k  5h [██░░░░░░░░] 18%  7d [█░░░░░░░░░] 9%
```

## How to Use

#### Linux / macOS
Add to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "sh /path/to/statusline-command.sh"
  }
}
```

#### Windows
Add to `%USERPROFILE%\.claude\settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "pwsh -NoProfile -File C:/Users/<you>/.claude/statusline-command.ps1"
  }
}
```
