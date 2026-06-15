$ErrorActionPreference = 'SilentlyContinue'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

$raw  = [Console]::In.ReadToEnd()
$data = $raw | ConvertFrom-Json

$model = if ($data.model.display_name) { $data.model.display_name } else { 'Unknown' }
$used  = $data.context_window.used_percentage
$cwd   = if ($data.workspace.current_dir) { $data.workspace.current_dir } else { '' }

$branch = ''
if ($cwd) {
    $branch = (& git -C $cwd --no-optional-locks branch --show-current 2>$null)
    if ($null -eq $branch) { $branch = '' } else { $branch = $branch.Trim() }
}

$esc   = [char]27
$bold  = "$esc[1m"
$reset = "$esc[0m"

[Console]::Out.Write("$bold$model$reset")

if ($null -ne $used) {
    $pct    = [int][math]::Round([double]$used)
    $filled = [int]($pct * 10 / 100)
    $empty  = 10 - $filled
    $bar    = ('=' * $filled) + ('.' * $empty)

    $color = if     ($pct -lt 20) { "$esc[32m" }
             elseif ($pct -lt 30) { "$esc[33m" }
             else                 { "$esc[31m" }

    [Console]::Out.Write("  $color[$bar] $pct%$reset")
}

if ($branch) {
    [Console]::Out.Write("  $esc[36m($branch)$reset")
}
