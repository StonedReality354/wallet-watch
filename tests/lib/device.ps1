$script:Adb = "$env:USERPROFILE\android-sdk\platform-tools\adb.exe"
$script:Pkg = 'app.walletwatch'
$script:Serial = 'emulator-5554'
$script:Results = New-Object System.Collections.ArrayList

function Add-Result([string]$Group, [string]$Name, [string]$State, [string]$Detail = '') {
  [void]$script:Results.Add([pscustomobject]@{ Group = $Group; Test = $Name; Result = $State; Detail = $Detail })
  $c = @{ PASS = 'Green'; FAIL = 'Red'; INFO = 'Yellow'; SKIP = 'DarkGray' }[$State]
  Write-Host ("[{0}] {1}: {2}  {3}" -f $State, $Group, $Name, $Detail) -ForegroundColor $c
}
function Check([string]$Group, [string]$Name, [bool]$Ok, [string]$Detail = '') { Add-Result $Group $Name ($(if ($Ok) { 'PASS' } else { 'FAIL' })) $Detail }

function Invoke-Adb { & $script:Adb -s $script:Serial @args 2>$null }
function Invoke-Shell([string]$Cmd) { (& $script:Adb -s $script:Serial shell $Cmd 2>$null) -join "`n" }
function Invoke-RunAs([string]$Cmd) { (& $script:Adb -s $script:Serial shell "run-as $script:Pkg $Cmd" 2>$null) -join "`n" }
function Save-AppFile([string]$Path, [string]$To) {
  cmd /c "`"$script:Adb`" -s $script:Serial exec-out run-as $script:Pkg cat $Path > `"$To`"" 2>$null
}
function Set-AppFile([string]$From, [string]$Path) {
  $tmp = '/data/local/tmp/ww-test-' + [IO.Path]::GetFileName($Path)
  Invoke-Adb push $From $tmp | Out-Null
  Invoke-Shell "chmod 644 $tmp" | Out-Null
  Invoke-RunAs "cp $tmp $Path" | Out-Null
  Invoke-Shell "rm -f $tmp" | Out-Null
}
function Save-Screen([string]$To) { cmd /c "`"$script:Adb`" -s $script:Serial exec-out screencap -p > `"$To`"" 2>$null }

function Get-Ui {
  Invoke-Shell 'uiautomator dump /sdcard/ui.xml' | Out-Null
  $x = Invoke-Shell 'cat /sdcard/ui.xml'
  [regex]::Matches($x, '<node [^>]*?text="([^"]*)"[^>]*?content-desc="([^"]*)"[^>]*?bounds="\[(\d+),(\d+)\]\[(\d+),(\d+)\]"') | ForEach-Object {
    $g = $_.Groups
    [pscustomobject]@{ Text = [Net.WebUtility]::HtmlDecode($g[1].Value); Desc = [Net.WebUtility]::HtmlDecode($g[2].Value)
      X = [int](([int]$g[3].Value + [int]$g[5].Value) / 2); Y = [int](([int]$g[4].Value + [int]$g[6].Value) / 2) }
  }
}
function Get-UiText { (Get-Ui | ForEach-Object { $_.Text; $_.Desc } | Where-Object { $_ }) -join ' | ' }
function Find-Node([string]$Label, $Ui = $null) { if (-not $Ui) { $Ui = Get-Ui }; $Ui | Where-Object { $_.Text -eq $Label -or $_.Desc -eq $Label } | Select-Object -First 1 }
function Tap-Label([string]$Label) {
  $n = Find-Node $Label
  if (-not $n) { return $false }
  Invoke-Shell "input tap $($n.X) $($n.Y)" | Out-Null; $true
}
function Wait-Text([string]$Pattern, [int]$Secs = 10) {
  $end = (Get-Date).AddSeconds($Secs)
  while ((Get-Date) -lt $end) { $t = Get-UiText; if ($t -match $Pattern) { return $t }; Start-Sleep -Milliseconds 700 }
  $null
}
function Enter-Code([string]$Code) {
  $ui = Get-Ui
  foreach ($d in $Code.ToCharArray()) { $n = Find-Node "$d" $ui; if ($n) { Invoke-Shell "input tap $($n.X) $($n.Y)" | Out-Null; Start-Sleep -Milliseconds 400 } }
  $ok = Find-Node 'OK' $ui; if ($ok) { Invoke-Shell "input tap $($ok.X) $($ok.Y)" | Out-Null }
  Start-Sleep 3
}
function Touch-Finger([int]$Id) { Invoke-Adb emu finger touch $Id | Out-Null; Start-Sleep 1; Invoke-Adb emu finger remove | Out-Null; Start-Sleep 2 }

function Start-App([switch]$Fresh) {
  if ($Fresh) { Invoke-Shell "am force-stop $script:Pkg" | Out-Null }
  $c = ((Invoke-Shell "cmd package resolve-activity --brief -c android.intent.category.LAUNCHER $script:Pkg") -split "`n" | Where-Object { $_ -like "$script:Pkg/*" } | Select-Object -Last 1)
  if (-not $c) { $c = "$script:Pkg/.LogoA" }
  Invoke-Shell "am start -n $($c.Trim())" | Out-Null
  Start-Sleep $(if ($Fresh) { 7 } else { 3 })
}
function Leave-App { Invoke-Shell 'input keyevent KEYCODE_HOME' | Out-Null; Start-Sleep 2 }
function Close-SampleSplash { if (Find-Node 'Got it') { [void](Tap-Label 'Got it'); Start-Sleep 1 } }
function Test-Locked { (Get-UiText) -match 'Unlock Wallet Watch|Enter your code|Touch the fingerprint sensor' }

function Invoke-Page([string]$Expr, [int]$Port = 9333) {
  $procId = (Invoke-Shell "pidof $script:Pkg").Trim()
  if (-not $procId) { return @{ error = 'app not running' } }
  Invoke-Adb forward "tcp:$Port" "localabstract:webview_devtools_remote_$procId" | Out-Null
  try { $l = Invoke-RestMethod "http://127.0.0.1:$Port/json" -TimeoutSec 5 } catch { return @{ error = 'no devtools' } }
  $page = @($l) | ForEach-Object { $_ } | Where-Object { $_.type -eq 'page' } | Select-Object -First 1
  if (-not $page) { return @{ error = 'no page' } }
  $ws = New-Object Net.WebSockets.ClientWebSocket; $ct = [Threading.CancellationToken]::None
  try {
    if (-not $ws.ConnectAsync([Uri]$page.webSocketDebuggerUrl, $ct).Wait(8000)) { return @{ error = 'connect timeout'; url = $page.url } }
    $m = @{ id = 1; method = 'Runtime.evaluate'; params = @{ expression = "(async()=>{$Expr})()"; awaitPromise = $true; returnByValue = $true } } | ConvertTo-Json -Depth 5 -Compress
    $b = [Text.Encoding]::UTF8.GetBytes($m); [void]$ws.SendAsync([ArraySegment[byte]]$b, 'Text', $true, $ct).Wait(5000)
    $buf = New-Object byte[] 4194304; $sb = New-Object Text.StringBuilder
    do { $t = $ws.ReceiveAsync([ArraySegment[byte]]$buf, $ct); if (-not $t.Wait(15000)) { return @{ error = 'reply timeout'; url = $page.url } }; $r = $t.Result; [void]$sb.Append([Text.Encoding]::UTF8.GetString($buf, 0, $r.Count)) } while (-not $r.EndOfMessage)
    $o = $sb.ToString() | ConvertFrom-Json
    if ($o.result.exceptionDetails) { return @{ error = $o.result.exceptionDetails.exception.description } }
    @{ value = $o.result.result.value }
  } finally { $ws.Dispose(); Invoke-Adb forward --remove "tcp:$Port" | Out-Null }
}

function Get-MaxBrightness([string]$Png, [int]$Top = 0, [int]$Bottom = 0) {
  Add-Type -AssemblyName System.Drawing
  $b = [Drawing.Bitmap]::FromFile($Png); $m = 0
  try { for ($x = 0; $x -lt $b.Width; $x += 13) { for ($y = $Top; $y -lt $b.Height - $Bottom; $y += 13) { $c = $b.GetPixel($x, $y); $v = [Math]::Max($c.R, [Math]::Max($c.G, $c.B)); if ($v -gt $m) { $m = $v } } } } finally { $b.Dispose() }
  $m
}
