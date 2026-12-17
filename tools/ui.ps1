param([string]$Match = '.', [int]$Max = 60)
$adb = "$env:USERPROFILE\android-sdk\platform-tools\adb.exe"
& $adb shell uiautomator dump /sdcard/ui.xml | Out-Null
$x = (& $adb shell cat /sdcard/ui.xml) -join ''
$root = [regex]::Match($x, '<node [^>]*bounds="([^"]+)"').Groups[1].Value
"screen: $root"
[regex]::Matches($x, '<node [^>]*>') | ForEach-Object {
  $n = $_.Value
  $t = [regex]::Match($n, ' text="([^"]*)"').Groups[1].Value
  $c = [regex]::Match($n, 'content-desc="([^"]*)"').Groups[1].Value
  $p = [regex]::Match($n, 'package="([^"]*)"').Groups[1].Value
  $b = [regex]::Match($n, 'bounds="([^"]*)"').Groups[1].Value
  $l = "$t$c"
  if ($p -eq 'app.walletwatch' -and $l -and $l -match $Match) { "$l  $b" }
} | Select-Object -First $Max
