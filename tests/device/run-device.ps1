param([Parameter(Mandatory)][string]$Code, [Parameter(Mandatory)][string]$ScreenPin, [string]$Serial = 'emulator-5554')
. (Join-Path (Split-Path $PSScriptRoot) 'lib\device.ps1')
$script:Serial = $Serial
$work = Join-Path $env:TEMP 'ww-tests'; New-Item -ItemType Directory -Force $work | Out-Null
$wrong = if ($Code -ne '258025') { '258025' } else { '147036' }
function Get-Method { if ((Invoke-RunAs 'cat shared_prefs/app_lock.xml') -match 'name="method">(\w+)<') { $Matches[1] } else { '' } }
function Unlock-Code { Enter-Code $Code; for ($i = 0; $i -lt 10 -and (Test-Locked); $i++) { Start-Sleep 1 }; Close-SampleSplash }
function Open-Fresh { Start-App -Fresh; if (-not (Test-Locked)) { Start-Sleep 3 } }

if ((Invoke-Adb get-state) -ne 'device') { Add-Result 'Setup' 'emulator online' 'FAIL' "$Serial not connected"; return $script:Results }
if (-not ((Invoke-Shell "pm list packages $script:Pkg") -match $script:Pkg)) { Add-Result 'Setup' 'app installed' 'FAIL' 'app.walletwatch is not installed'; return $script:Results }
if ((Invoke-RunAs 'ls files') -match 'not debuggable|unknown package') { Add-Result 'Setup' 'debug build installed' 'FAIL' 'these tests need the debug build (run-as and WebView debugging)'; return $script:Results }
Invoke-Shell 'svc power stayon true' | Out-Null; Invoke-Shell 'input keyevent KEYCODE_WAKEUP' | Out-Null; Invoke-Shell 'wm dismiss-keyguard' | Out-Null
$startMethod = Get-Method
if ($startMethod -ne 'pin') { Add-Result 'Setup' 'app starts on a code lock' 'FAIL' "lock method is '$startMethod'; set the app to a code first"; return $script:Results }
$backup = Join-Path $work 'data.bin.backup'; Save-AppFile 'files/data.bin' $backup
$hadData = (Test-Path $backup) -and (Get-Item $backup).Length -gt 0
Add-Result 'Setup' 'saved data backed up' $(if ($hadData) { 'PASS' } else { 'INFO' }) "$((Get-Item $backup -ErrorAction SilentlyContinue).Length) bytes"

try {
  # ---------- encryption at rest ----------
  Open-Fresh
  Check 'Lock' 'opens on the lock screen' (Test-Locked) (Get-UiText)
  $r = Invoke-Page 'return 1'
  Check 'Lock' 'no page exists before the first unlock' ($r.error -ne $null -or $r.value -ne 1) "$($r.error)"
  Unlock-Code
  Check 'Lock' 'right code unlocks' (-not (Test-Locked)) ((Get-UiText).Substring(0, [Math]::Min(80, (Get-UiText).Length)))
  $mark = 'WWMARK' + (Get-Random -Maximum 99999999)
  $r = Invoke-Page "return SecureStore.save(JSON.stringify({note:'$mark',list:Array(50).fill('$mark')}))"
  Check 'Encryption' 'test data saves' ($r.value -eq $true) "$($r.value) $($r.error)"
  $tmp = '/data/local/tmp/ww-control.txt'; Invoke-Shell "echo $mark > $tmp; chmod 644 $tmp" | Out-Null; Invoke-RunAs "cp $tmp cache/control.txt" | Out-Null; Invoke-Shell "rm -f $tmp" | Out-Null
  $found = Invoke-RunAs "grep -rl $mark ."
  Check 'Encryption' 'search works (finds the plain control file)' ($found -match 'control.txt') $found
  Check 'Encryption' 'saved data never appears as plain text' (-not ($found -split "`n" | Where-Object { $_ -and $_ -notmatch 'control.txt' })) $found
  $u16 = ($mark.ToCharArray() | ForEach-Object { "$_\x00" }) -join ''
  $f16 = Invoke-RunAs "grep -rlaP '$u16' ."
  Check 'Encryption' 'nor as UTF-16 text' (-not ($f16 -split "`n" | Where-Object { $_ })) $f16
  Invoke-RunAs 'rm -f cache/control.txt' | Out-Null
  $logHits = @((Invoke-Shell 'logcat -d') -split "`n" | Where-Object { $_ -match $mark -and $_ -notmatch ' adbd ' })
  Check 'Encryption' 'nothing in the system log' (-not $logHits.Count) ($logHits -join ' / ')
  $a = Join-Path $work 'save1.bin'; $b = Join-Path $work 'save2.bin'
  Save-AppFile 'files/data.bin' $a; [void](Invoke-Page "return SecureStore.save(JSON.stringify({note:'$mark'}))"); Save-AppFile 'files/data.bin' $b
  $A = [IO.File]::ReadAllBytes($a); $B = [IO.File]::ReadAllBytes($b)
  Check 'Encryption' 'file layout: format byte, 12-byte IV, ciphertext' ($A[0] -eq 0x57 -and $A[1] -eq 12 -and $B[0] -eq 0x57) "first bytes $($A[0]) $($A[1])"
  Check 'Encryption' 'each save uses a new IV' ((($A[2..13]) -join ',') -ne (($B[2..13]) -join ',')) ''
  $B[[int]($B.Length / 2)] = $B[[int]($B.Length / 2)] -bxor 0xFF; $bad = Join-Path $work 'tampered.bin'; [IO.File]::WriteAllBytes($bad, $B)
  Invoke-Shell "am force-stop $script:Pkg" | Out-Null; Set-AppFile $bad 'files/data.bin'
  Open-Fresh; Unlock-Code; Start-Sleep 2
  $r = Invoke-Page 'return SecureStore.load()'
  Check 'Encryption' 'a changed byte is detected' ($r.value -eq '!unreadable') "$($r.value)$($r.error)"
  $r = Invoke-Page "return document.body.innerText.includes('saved data couldn\u2019t be opened')"
  Check 'Encryption' 'the app warns instead of crashing' ($r.value -eq $true -and (Invoke-Shell "pidof $script:Pkg")) "$($r.value)$($r.error)"
  $after = Join-Path $work 'after.bin'; Save-AppFile 'files/data.bin' $after
  Check 'Encryption' 'the damaged file is not overwritten' ((Get-FileHash $after).Hash -eq (Get-FileHash $bad).Hash) ''

  # ---------- lock ----------
  Invoke-Shell "am force-stop $script:Pkg" | Out-Null; if ($hadData) { Set-AppFile $backup 'files/data.bin' }
  Open-Fresh; Unlock-Code; Leave-App; Start-App
  Check 'Lock' 'locks again after leaving the app' (Test-Locked) ''
  $r = Invoke-Page "return JSON.stringify([SecureStore.load(),SecureStore.save('{}'),SecureStore.loadSettings(),SecureStore.wipe(true)])"
  Check 'Lock' 'storage refuses every call while locked' ($r.value -eq '["",false,"",false]') "$($r.value)$($r.error)"
  Check 'Lock' 'screen reader sees no data while locked' (-not ((Get-UiText) -match 'Accounts|Spending|Import')) ''
  $png = Join-Path $work 'locked.png'; Save-Screen $png
  $hi = Get-MaxBrightness $png 160 160
  Check 'Lock' 'screenshots come out black' ($hi -lt 40) "max brightness $hi"
  Check 'Lock' 'window is marked secure (no screenshots or Recents preview)' ((Invoke-Shell 'dumpsys window windows') -match '(?s)app\.walletwatch.{0,4000}?fl=[^\n]*SECURE') ''
  $e = Invoke-Shell "am start -n $script:Pkg/.MainActivity 2>&1"
  Check 'Lock' 'hidden main screen cannot be opened directly' ($e -match 'SecurityException|not exported|Permission Denial') (($e -split "`n" | Where-Object { $_ -match 'Exception|Error' } | Select-Object -First 1))
  $off = @('LogoA', 'LogoB', 'LogoC', 'LogoD') | Where-Object { (Invoke-Shell "pm dump $script:Pkg") -match "(?s)disabledComponents:.*?$script:Pkg\.$_" } | Select-Object -First 1
  if ($off) { $e = Invoke-Shell "am start -n $script:Pkg/.$off 2>&1"; Check 'Lock' 'switched-off launcher icons cannot open it' ($e -match 'Error|does not exist|disabled') (($e -split "`n" | Where-Object { $_ -match 'Exception|Error' } | Select-Object -First 1)) }
  Invoke-Shell 'settings put system accelerometer_rotation 0' | Out-Null; Invoke-Shell 'settings put system user_rotation 1' | Out-Null; Start-Sleep 3
  Check 'Lock' 'stays locked when rotated' (Test-Locked) ''
  Invoke-Shell 'settings put system user_rotation 0' | Out-Null; Start-Sleep 2
  Invoke-Shell 'input keyevent KEYCODE_BACK' | Out-Null; Start-Sleep 2; Start-App
  Check 'Lock' 'stays locked after Back' (Test-Locked) ''
  for ($i = 1; $i -le 3; $i++) { Enter-Code $wrong }
  Check 'Lock' 'warning after 3 wrong codes' ((Get-UiText) -match '2 more tries') ''
  Enter-Code $wrong; Enter-Code $wrong
  Check 'Lock' '30 second wait after 5 wrong codes' ((Get-UiText) -match 'Try again in') ''
  Enter-Code $Code
  Check 'Lock' 'right code refused during the wait' (Test-Locked) ''
  Start-Sleep 31; Enter-Code $wrong
  $t = Get-UiText
  $secs = if ($t -match 'Try again in (\d+):(\d\d)') { 60 * [int]$Matches[1] + [int]$Matches[2] } elseif ($t -match 'Try again in (\d+) s') { [int]$Matches[1] } else { 0 }
  Check 'Lock' 'longer wait after the 6th wrong code' ($secs -gt 35) ($t -replace '.*(Try again in [^|]*).*', '$1')
  Start-Sleep 61; Unlock-Code
  Check 'Lock' 'right code works once the wait is over' (-not (Test-Locked)) ''
  $prefs = Invoke-RunAs 'cat shared_prefs/app_lock.xml'
  Check 'Lock' 'data key is locked by the code (no check value or plain key stored)' ($prefs -match 'name="code_copy"' -and $prefs -notmatch 'name="hash"') ''
  Check 'Lock' 'a copy of the data key opens only with the phone screen lock' ($prefs -match 'name="screen_copy"') ''
  $rounds = if ($prefs -match 'name="rounds" value="(\d+)"') { [int]$Matches[1] } else { 0 }
  Check 'Lock' 'each guess needs slow key stretching' ($rounds -ge 200000) "$rounds rounds"
  $t0 = Get-Date; Leave-App; Start-App; Enter-Code $wrong; $ms = [int]((Get-Date) - $t0).TotalMilliseconds
  Add-Result 'Lock' 'root can still clear the wait counter, but not skip the code' 'INFO' "without the code the data key can't be recovered; each guess costs the key stretching ($rounds rounds) on this phone"
  $prefs2 = (Invoke-RunAs 'cat shared_prefs/app_lock.xml') -replace '<int name="fails" value="\d+" />', '<int name="fails" value="0" />' -replace '\s*<long name="(until|len)" value="\d+" />', ''
  $pf = Join-Path $work 'app_lock.xml'; [IO.File]::WriteAllText($pf, $prefs2); Invoke-Shell "am force-stop $script:Pkg" | Out-Null; Set-AppFile $pf 'shared_prefs/app_lock.xml'
  Open-Fresh; Enter-Code $wrong
  Check 'Lock' 'clearing the counter does not let a wrong code in' (Test-Locked) ''
  Unlock-Code
  $h = "const d=SecureStore.load();return Array.from(new Uint8Array(await crypto.subtle.digest('SHA-256',new TextEncoder().encode(d)))).map(b=>b.toString(16).padStart(2,'0')).join('')"
  $before = (Invoke-Page $h).value
  Leave-App; Start-App; Enter-Code $wrong
  [void](Tap-Label 'Forgot your code?'); Start-Sleep 1; [void](Tap-Label 'Use phone screen lock'); Start-Sleep 3
  Invoke-Shell "input text $ScreenPin" | Out-Null; Invoke-Shell 'input keyevent KEYCODE_ENTER' | Out-Null
  Check 'Lock' 'Forgot your code? opens with the phone screen lock' ([bool](Wait-Text 'Choose how to unlock' 8)) ''
  Leave-App; Start-App; Unlock-Code
  Check 'Lock' 'old code still works if the reset is left halfway' (-not (Test-Locked)) ''
  Leave-App; Start-App; [void](Tap-Label 'Forgot your code?'); Start-Sleep 1; [void](Tap-Label 'Use phone screen lock'); Start-Sleep 3
  Invoke-Shell "input text $ScreenPin" | Out-Null; Invoke-Shell 'input keyevent KEYCODE_ENTER' | Out-Null; [void](Wait-Text 'Choose how to unlock' 8)
  [void](Tap-Label 'Code'); Start-Sleep 2; Enter-Code $Code; Enter-Code $Code; Start-Sleep 2; Close-SampleSplash
  Check 'Lock' 'data kept after resetting the code' ((Invoke-Page $h).value -eq $before -and $before) ''

  # ---------- fingerprint ----------
  if ((Invoke-Shell 'dumpsys fingerprint') -notmatch '"count":[1-9]') {
    if ((Invoke-Shell 'locksettings get-disabled') -match 'true' -or (Invoke-Shell "locksettings verify --old $ScreenPin") -notmatch 'verified') { Invoke-Shell "locksettings set-pin $ScreenPin" | Out-Null }
    Invoke-Shell 'am start -a android.settings.FINGERPRINT_ENROLL' | Out-Null; Start-Sleep 3
    if (Find-Node 'Enter your device PIN') { Invoke-Shell "input text $ScreenPin" | Out-Null; Invoke-Shell 'input keyevent KEYCODE_ENTER' | Out-Null; Start-Sleep 3 }
    for ($i = 0; $i -lt 8 -and -not (Find-Node 'I AGREE') -and -not (Find-Node 'I agree'); $i++) { if (-not (Tap-Label 'MORE')) { [void](Tap-Label 'More') }; Start-Sleep 1.5 }
    if (-not (Tap-Label 'I AGREE')) { [void](Tap-Label 'I agree') }; Start-Sleep 3
    for ($i = 0; $i -lt 15 -and -not (Wait-Text 'Fingerprint added' 1); $i++) { Touch-Finger 1 }
    [void](Tap-Label 'DONE'); Invoke-Shell 'input keyevent KEYCODE_HOME' | Out-Null
  }
  $enrolled = (Invoke-Shell 'dumpsys fingerprint') -match '"count":[1-9]'
  Check 'Fingerprint' 'emulator has a fingerprint enrolled' $enrolled ''
  if ($enrolled) {
    Start-App; if (Test-Locked) { Unlock-Code }
    [void](Invoke-Page "AppUi.changeLock('biometric');return 1"); Start-Sleep 2
    Check 'Fingerprint' 'switching asks for the current code' ((Get-UiText) -match 'Enter your current code') ''
    Enter-Code $Code
    Check 'Fingerprint' 'then asks for the fingerprint' ([bool](Wait-Text 'Touch the fingerprint sensor' 8)) ''
    Touch-Finger 1
    Check 'Fingerprint' 'switch to fingerprint unlock saved' ((Get-Method) -eq 'biometric') (Get-Method)
    Leave-App; Start-App
    Check 'Fingerprint' 'locks again with the fingerprint prompt' ([bool](Wait-Text 'Touch the fingerprint sensor' 8)) ''
    Touch-Finger 2
    Check 'Fingerprint' 'unknown finger is refused' (Test-Locked) ''
    Check 'Fingerprint' 'no data shown after a refused finger' (-not ((Get-UiText) -match 'Accounts|Spending')) ''
    [void](Tap-Label 'Cancel'); Start-Sleep 2
    Check 'Fingerprint' 'Cancel keeps it locked' (Test-Locked) ''
    $r = Invoke-Page "return JSON.stringify([SecureStore.load(),SecureStore.loadSettings()])"
    Check 'Fingerprint' 'storage refuses calls while locked' ($r.value -eq '["",""]') "$($r.value)$($r.error)"
    if (-not (Find-Node 'Touch the fingerprint sensor')) { Leave-App; Start-App; [void](Wait-Text 'Touch the fingerprint sensor' 8) }
    Touch-Finger 1; Start-Sleep 1
    Check 'Fingerprint' 'enrolled finger unlocks' (-not (Test-Locked)) ''
    [void](Invoke-Page "AppUi.changeLock('pin');return 1"); Start-Sleep 2
    Check 'Fingerprint' 'switching back asks for the fingerprint' ([bool](Wait-Text 'Touch the fingerprint sensor' 8)) ''
    Touch-Finger 1
    Check 'Fingerprint' 'then asks for a new code' ([bool](Wait-Text 'Create a code' 8)) ''
    Enter-Code $Code; Enter-Code $Code; Start-Sleep 2
    Check 'Fingerprint' 'back on the code lock' ((Get-Method) -eq 'pin') (Get-Method)
  }
} catch {
  Add-Result 'Device' 'test run finished' 'FAIL' $_.Exception.Message
} finally {
  if ((Get-Method) -ne 'pin') { Add-Result 'Cleanup' 'app lock back on the code' 'FAIL' "lock method is '$(Get-Method)'; switch it back to the code in Settings" }
  Invoke-Shell 'settings put system user_rotation 0' | Out-Null
  Invoke-Shell "am force-stop $script:Pkg" | Out-Null
  if ($hadData) { Set-AppFile $backup 'files/data.bin'; $chk = Join-Path $work 'restored.bin'; Save-AppFile 'files/data.bin' $chk
    Check 'Cleanup' 'original saved data restored' ((Get-FileHash $chk).Hash -eq (Get-FileHash $backup).Hash) '' }
  Start-App; if (Test-Locked) { Unlock-Code }
  Remove-Item (Join-Path $work '*.bin'), (Join-Path $work '*.png') -ErrorAction SilentlyContinue
}
$script:Results
