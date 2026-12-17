param([string]$Serial, [string]$Code)
$env:ANDROID_SERIAL = $Serial
$adb = "$env:USERPROFILE\android-sdk\platform-tools\adb.exe"
function Get-Screen { & $adb shell uiautomator dump /sdcard/ui.xml | Out-Null; (& $adb shell cat /sdcard/ui.xml) -join '' }
function Get-Center($m) { "$([int](([int]$m.Groups[2].Value+[int]$m.Groups[4].Value)/2)) $([int](([int]$m.Groups[3].Value+[int]$m.Groups[5].Value)/2))" }
$x = Get-Screen
$card = [regex]::Match($x, '<node [^>]*text="(Code)"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"')
if (-not $card.Success) { "no Code option"; return }
& $adb shell input tap (Get-Center $card); Start-Sleep 2
for ($round = 1; $round -le 2; $round++) {
  $x = Get-Screen; $keys = @{}
  [regex]::Matches($x, '<node [^>]*text="([0-9]|OK)"[^>]*bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"') | ForEach-Object { $keys[$_.Groups[1].Value] = Get-Center $_ }
  $title = [regex]::Match($x, 'text="(Create[^"]*|Enter[^"]*)"').Groups[1].Value
  "round ${round}: '$title', keys $($keys.Count)"
  if ($keys.Count -lt 11) { return }
  & $adb shell ((($Code.ToCharArray() | ForEach-Object { "$_" }) + 'OK' | ForEach-Object { "input tap $($keys[$_])" }) -join '; ')
  Start-Sleep 3
}
Start-Sleep 2
"method: " + (& $adb shell run-as app.walletwatch cat shared_prefs/app_lock.xml | Select-String 'method')
