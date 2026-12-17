param([string]$Re, [int]$Scrolls = 0, [int]$MaxY = 0)
$adb = "$env:USERPROFILE\android-sdk\platform-tools\adb.exe"
$ui = Join-Path $PSScriptRoot "ui.ps1"
$size = (& $adb shell wm size) -replace '.*: ', ''
$w, $h = $size.Trim().Split('x') | ForEach-Object { [int]$_ }
if (-not $MaxY) { $MaxY = $h - 120 }
for ($i = 0; $i -le $Scrolls; $i++) {
    $lines = & $ui -Match $Re -Max 5 | Select-Object -Skip 1
    foreach ($l in $lines) {
        if ($l -match '\[(\d+),(\d+)\]\[(\d+),(\d+)\]\s*$' -and [int]$matches[4] -gt [int]$matches[2] + 10 -and [int]$matches[4] -lt $MaxY) {
            & $adb shell input tap ([int](([int]$matches[1] + [int]$matches[3]) / 2)) ([int](([int]$matches[2] + [int]$matches[4]) / 2))
            "tapped: $l"; return
        }
    }
    if ($i -lt $Scrolls) { & $adb shell input swipe ([int]($w * 0.93)) ([int]($h * 0.7)) ([int]($w * 0.93)) ([int]($h * 0.45)) 400; Start-Sleep 1 }
}
"not found: $Re"
