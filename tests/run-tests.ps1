param([string]$Code = $env:WW_TEST_CODE, [string]$ScreenPin = $env:WW_TEST_SCREEN_PIN, [switch]$WebOnly, [switch]$DeviceOnly, [string]$Serial = 'emulator-5554')
$root = Split-Path $PSScriptRoot; $start = Get-Date; $all = @()
if (-not $DeviceOnly) {
  Write-Host 'Building the page...' -ForegroundColor Cyan
  & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $root 'build-web.ps1') | Out-Host
  Write-Host 'Browser tests (headless Edge)...' -ForegroundColor Cyan
  $all += & (Join-Path $PSScriptRoot 'web\run-web.ps1')
}
if (-not $WebOnly) {
  Write-Host "Emulator tests ($Serial)..." -ForegroundColor Cyan
  if (-not $Code -or -not $ScreenPin) { $all += [pscustomobject]@{ Group = 'Device'; Test = 'unlock code given'; Result = 'SKIP'; Detail = 'pass -Code and -ScreenPin (or set WW_TEST_CODE and WW_TEST_SCREEN_PIN)' } }
  else { $all += & (Join-Path $PSScriptRoot 'device\run-device.ps1') -Code $Code -ScreenPin $ScreenPin -Serial $Serial }
}
$all = @($all | Where-Object { $_ -and $_.PSObject.Properties['Result'] })
$dir = Join-Path $PSScriptRoot 'results'; New-Item -ItemType Directory -Force $dir | Out-Null
$file = Join-Path $dir ('test-' + $start.ToString('yyyy-MM-dd-HHmm') + '.md')
$p = @($all | Where-Object Result -eq 'PASS').Count; $f = @($all | Where-Object Result -eq 'FAIL').Count
$md = @("# Wallet Watch tests, $($start.ToString('yyyy-MM-dd HH:mm'))", '', "$p passed, $f failed, $([int]((Get-Date) - $start).TotalMinutes) min", '')
foreach ($g in $all | Group-Object Group) {
  $md += "## $($g.Name)"; $md += ''; $md += '| Result | Test | Detail |'; $md += '|---|---|---|'
  foreach ($r in $g.Group) { $md += "| $($r.Result) | $($r.Test) | $(("$($r.Detail)" -replace '\|', '/' -replace '\s+', ' ').Trim()) |" }
  $md += ''
}
[IO.File]::WriteAllLines($file, $md, (New-Object Text.UTF8Encoding($false)))
Write-Host ''
$all | Where-Object Result -ne 'PASS' | Format-Table Result, Group, Test, Detail -AutoSize -Wrap | Out-String -Width 200 | Write-Host
Write-Host "$p passed, $f failed. Report: $file" -ForegroundColor $(if ($f) { 'Red' } else { 'Green' })
