param([string]$Probe, [string]$Page, [int]$Secs = 240, [int]$Width = 1280, [int]$Port = 9561, [string]$Prelude = '')
$work = Join-Path $env:TEMP "ww-tests"; New-Item -ItemType Directory -Force $work | Out-Null
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"; $u = New-Object Text.UTF8Encoding($false)
$tag = [IO.Path]::GetFileNameWithoutExtension($Probe) + "-$PID"
$html = [IO.File]::ReadAllText($Page, [Text.Encoding]::UTF8)
$lib = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'probes\_lib.js'), [Text.Encoding]::UTF8)
$body = $Prelude + "`n" + $lib + "`n" + [IO.File]::ReadAllText($Probe, [Text.Encoding]::UTF8)
$k = $html.IndexOf("`n}`n</script>"); $html = $html.Substring(0, $k) + "`n" + $body + "`nwindow.__probe=probe;" + $html.Substring($k)
$j = $html.LastIndexOf('</body>')
$boot = "<script>const __o={err:[],checks:[],info:[]},sleep=ms=>new Promise(r=>setTimeout(r,ms)),q=s=>document.querySelector(s);addEventListener('error',e=>__o.err.push(e.message));addEventListener('load',async()=>{await sleep(1500);try{await window.__probe()}catch(e){__o.err.push('probe: '+e.stack)}__o.done=1});</script></body>"
$file = Join-Path $work "$tag.html"; [IO.File]::WriteAllText($file, $html.Substring(0, $j) + $boot + $html.Substring($j + 7), $u)
$prof = Join-Path $work "edge-$tag"; Remove-Item -Recurse -Force $prof -ErrorAction SilentlyContinue
$pr = Start-Process -FilePath $edge -PassThru -WindowStyle Hidden -ArgumentList @('--headless=new', '--disable-gpu', '--no-first-run', '--disable-sync', '--disable-background-networking', '--disable-component-update', '--disable-extensions', '--disable-default-apps', '--no-default-browser-check', '--enable-precise-memory-info', "--user-data-dir=$prof", "--remote-debugging-port=$Port", "--window-size=$Width,1200", ("file:///" + ($file -replace '\\', '/')))
try {
  $url = $null
  for ($i = 0; $i -lt 40 -and -not $url; $i++) { Start-Sleep -Milliseconds 500; try { $l = Invoke-RestMethod "http://127.0.0.1:$Port/json" -TimeoutSec 3; $url = (@($l) | ForEach-Object { $_ } | Where-Object { $_.type -eq 'page' } | Select-Object -First 1).webSocketDebuggerUrl } catch {} }
  if (-not $url) { return '{"err":["Edge did not start"],"checks":[]}' }
  $ws = New-Object Net.WebSockets.ClientWebSocket; $ct = [Threading.CancellationToken]::None; [void]$ws.ConnectAsync([Uri]$url, $ct).Wait(8000)
  $script:id = 0
  function Get-Value($e) {
    $script:id++; $m = @{ id = $script:id; method = 'Runtime.evaluate'; params = @{ expression = $e; returnByValue = $true } } | ConvertTo-Json -Depth 5 -Compress
    $b = [Text.Encoding]::UTF8.GetBytes($m); [void]$ws.SendAsync([ArraySegment[byte]]$b, 'Text', $true, $ct).Wait(5000)
    $buf = New-Object byte[] 4194304; $sb = New-Object Text.StringBuilder
    do { $t = $ws.ReceiveAsync([ArraySegment[byte]]$buf, $ct); if (-not $t.Wait(30000)) { return $null }; $r = $t.Result; [void]$sb.Append([Text.Encoding]::UTF8.GetString($buf, 0, $r.Count)) } while (-not $r.EndOfMessage)
    ($sb.ToString() | ConvertFrom-Json).result.result.value
  }
  $end = (Get-Date).AddSeconds($Secs); $out = $null
  while ((Get-Date) -lt $end) { Start-Sleep 2; $v = Get-Value "typeof __o!=='undefined'&&__o.done?JSON.stringify(__o):''"; if ($v) { $out = $v; break } }
  if (-not $out) { $p = Get-Value "typeof __o!=='undefined'?(__o.err.push('timed out after $Secs s'),JSON.stringify(__o)):''"; $out = if ($p) { $p } else { '{"err":["timed out, page not responding"],"checks":[]}' } }
  $ws.Dispose(); $out
} finally {
  Stop-Process -Id $pr.Id -Force -ErrorAction SilentlyContinue
  Get-CimInstance Win32_Process -Filter "Name='msedge.exe'" | Where-Object { $_.CommandLine -match [regex]::Escape("edge-$tag") } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }
  Start-Sleep 1; Remove-Item -Recurse -Force $prof, $file -ErrorAction SilentlyContinue
}
