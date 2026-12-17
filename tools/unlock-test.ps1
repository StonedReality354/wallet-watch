param([string]$Serial, [string]$Alias, [string]$Wrong, [string]$Right)
$env:ANDROID_SERIAL = $Serial
$adb = "$env:USERPROFILE\android-sdk\platform-tools\adb.exe"
$ui = Join-Path $PSScriptRoot "ui.ps1"
& $adb shell am force-stop app.walletwatch
& $adb logcat -c
& $adb shell am start -n "app.walletwatch/.$Alias" | Out-Null
Start-Sleep 6
$keys = @{}
for ($try = 0; $try -lt 5 -and $keys.Count -lt 11; $try++) {
  & $adb shell uiautomator dump /sdcard/ui.xml | Out-Null
  $x = (& $adb shell cat /sdcard/ui.xml) -join ''
  [regex]::Matches($x, '<node [^>]*text="([0-9]|OK)"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"') | ForEach-Object {
    $g = $_.Groups
    $keys[$g[1].Value] = "$([int](([int]$g[2].Value+[int]$g[4].Value)/2)) $([int](([int]$g[3].Value+[int]$g[5].Value)/2))"
  }
  if ($keys.Count -lt 11) { Start-Sleep 2 }
}
"keys found: $($keys.Count)"
$seq = @()
if ($Wrong) { $seq += ($Wrong.ToCharArray() | ForEach-Object { "$_" }) + 'OK' }
$cmds = ($seq | ForEach-Object { "input tap $($keys[$_])" }) -join '; '
if ($cmds) { & $adb shell $cmds; Start-Sleep -Milliseconds 500 }
$seq2 = ($Right.ToCharArray() | ForEach-Object { "$_" }) + 'OK'
& $adb shell (($seq2 | ForEach-Object { "input tap $($keys[$_])" }) -join '; ')
Start-Sleep 4
"after right: $(& $adb shell run-as app.walletwatch cat shared_prefs/app_lock.xml | Select-String 'fails')"
$s = & $ui -Match 'Settings|Wallet Watch|Unlock|wrong|Wrong' -Max 5
$s
"errors: " + ((& $adb logcat -d -s chromium:E AndroidRuntime:E 2>$null | Select-String 'Uncaught|FATAL|Exception' | Select-Object -First 5) -join ' | ')
