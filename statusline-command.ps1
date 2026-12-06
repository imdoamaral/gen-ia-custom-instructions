# Claude Code statusLine — context window + rate-limit progress bars (Windows/PowerShell port)
# Port of statusline-command.sh from imdoamaral/gen-ia-custom-instructions

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[System.Threading.Thread]::CurrentThread.CurrentCulture = [System.Globalization.CultureInfo]::InvariantCulture
$esc = [char]27
$RED = "$esc[0;31m"; $YLW = "$esc[0;33m"; $GRN = "$esc[0;32m"; $RST = "$esc[0m"

function Build-Bar([double]$pct, [int]$width) {
    $color = if ($pct -ge 80) { $RED } elseif ($pct -ge 50) { $YLW } else { $GRN }
    $filled = [int][math]::Floor($pct / 100 * $width + 0.5)
    if ($filled -gt $width) { $filled = $width }
    if ($filled -lt 0) { $filled = 0 }
    $bar = ([string][char]0x2588 * $filled) + ([string][char]0x2591 * ($width - $filled))
    "$color[$bar]$RST {0:0}%" -f $pct
}

function Format-K([double]$n) {
    if ($n -ge 1000000) { '{0:0.0}M' -f ($n / 1000000) }
    elseif ($n -ge 1000) { '{0:0}k' -f ($n / 1000) }
    else { '{0:0}' -f $n }
}

$raw = [Console]::In.ReadToEnd()
try { $data = $raw | ConvertFrom-Json } catch { $data = $null }

$CYN = "$esc[0;36m"; $MAG = "$esc[0;35m"; $DIM = "$esc[2m"
$model  = $data.model.display_name
$effort = $data.effort.level

$usedPct = $data.context_window.used_percentage
$totalIn = $data.context_window.total_input_tokens
$ctxSize = $data.context_window.context_window_size
$fivePct = $data.rate_limits.five_hour.used_percentage
$weekPct = $data.rate_limits.seven_day.used_percentage

$out = ''
if ($model)  { $out += "$CYN$model$RST" }
if ($effort) { $out += " $DIM·$RST $MAG$effort$RST" }
if ($out)    { $out += "  $DIM|$RST  " }

if ($null -ne $usedPct) {
    $out += 'ctx ' + (Build-Bar $usedPct 20)
    if ($null -ne $totalIn -and $null -ne $ctxSize) {
        $out += ' ' + (Format-K $totalIn) + '/' + (Format-K $ctxSize)
    }
} else {
    $out += "ctx $GRN[" + ([string][char]0x2591 * 20) + "]$RST  0%"
}

if ($null -ne $fivePct) { $out += '  5h ' + (Build-Bar $fivePct 10) }
if ($null -ne $weekPct) { $out += '  7d ' + (Build-Bar $weekPct 10) }

[Console]::Out.Write($out)
