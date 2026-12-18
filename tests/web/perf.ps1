# Measures how fast the dashboard loads in headless Edge, with the CPU slowed to roughly a phone's speed.
# Reports the median of several loads: script, layout and style time, page nodes, first paint, when the dashboard's largest part
# is painted, and when the whole page has been read.
# With -Profile it instead loads the page once with the CPU profiler on and lists the functions that took the most time.
param([string]$Page = (Join-Path (Split-Path (Split-Path $PSScriptRoot)) 'dist\index.html'), [int]$Runs = 5, [int]$Cpu = 4, [int]$Port = 9581, [switch]$Profile)
$edge = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
$prof = Join-Path $env:TEMP "ww-tests\edge-perf-$PID"; Remove-Item -Recurse -Force $prof -ErrorAction SilentlyContinue
$pr = Start-Process -FilePath $edge -PassThru -WindowStyle Hidden -ArgumentList @('--headless=new', '--disable-gpu', '--no-first-run', '--disable-sync', '--disable-background-networking', '--disable-component-update', '--disable-extensions', "--user-data-dir=$prof", "--remote-debugging-port=$Port", '--window-size=412,900', 'about:blank')
try {
  $url = $null
  for ($i = 0; $i -lt 40 -and -not $url; $i++) { Start-Sleep -Milliseconds 500; try { $l = Invoke-RestMethod "http://127.0.0.1:$Port/json" -TimeoutSec 3; $url = (@($l) | ForEach-Object { $_ } | Where-Object { $_.type -eq 'page' } | Select-Object -First 1).webSocketDebuggerUrl } catch {} }
  if (-not $url) { throw 'Edge did not start' }
  $ws = New-Object Net.WebSockets.ClientWebSocket; $ct = [Threading.CancellationToken]::None; [void]$ws.ConnectAsync([Uri]$url, $ct).Wait(8000)
  $script:id = 0
  function Send-Cdp($method, $params = @{}) {
    $script:id++; $want = $script:id
    $b = [Text.Encoding]::UTF8.GetBytes((@{ id = $want; method = $method; params = $params } | ConvertTo-Json -Depth 6 -Compress))
    [void]$ws.SendAsync([ArraySegment[byte]]$b, 'Text', $true, $ct).Wait(5000)
    while ($true) {
      $buf = New-Object byte[] 1048576; $sb = New-Object Text.StringBuilder
      do { $t = $ws.ReceiveAsync([ArraySegment[byte]]$buf, $ct); if (-not $t.Wait(60000)) { throw "no answer to $method" }; $r = $t.Result; [void]$sb.Append([Text.Encoding]::UTF8.GetString($buf, 0, $r.Count)) } while (-not $r.EndOfMessage)
      $m = $sb.ToString() | ConvertFrom-Json; if ($m.id -eq $want) { return $m.result }
    }
  }
  [void](Send-Cdp 'Performance.enable'); [void](Send-Cdp 'Page.enable')
  [void](Send-Cdp 'Page.addScriptToEvaluateOnNewDocument' @{ source = "window.__lcp=0;new PerformanceObserver(l=>{for(const e of l.getEntries())window.__lcp=e.startTime}).observe({type:'largest-contentful-paint',buffered:true})" })
  [void](Send-Cdp 'Emulation.setCPUThrottlingRate' @{ rate = $Cpu })
  $file = 'file:///' + ((Resolve-Path $Page).Path -replace '\\', '/')
  if ($Profile) {
    [void](Send-Cdp 'Profiler.enable'); [void](Send-Cdp 'Profiler.setSamplingInterval' @{ interval = 100 }); [void](Send-Cdp 'Profiler.start')
    [void](Send-Cdp 'Page.navigate' @{ url = $file }); Start-Sleep -Seconds 4
    $p = (Send-Cdp 'Profiler.stop').profile
    $dt = @{}; for ($i = 0; $i -lt $p.samples.Count; $i++) { $dt[$p.samples[$i]] += $p.timeDeltas[$i] / 1000 }
    $self = @{}; foreach ($n in $p.nodes) { $f = $n.callFrame; $k = "$($f.functionName) (line $($f.lineNumber + 1))"; $self[$k] += $dt[$n.id] }
    $self.GetEnumerator() | Sort-Object Value -Descending | Select-Object -First 30 | ForEach-Object { '{0,8:N1} ms  {1}' -f $_.Value, $_.Key }
    $ws.Dispose(); return
  }
  $rows = @()
  for ($n = 0; $n -lt $Runs; $n++) {
    [void](Send-Cdp 'Page.navigate' @{ url = 'about:blank' }); Start-Sleep -Milliseconds 500
    [void](Send-Cdp 'Runtime.evaluate' @{ expression = 'localStorage.clear()' })
    $before = @{}; (Send-Cdp 'Performance.getMetrics').metrics | ForEach-Object { $before[$_.name] = $_.value }
    [void](Send-Cdp 'Page.navigate' @{ url = $file })
    $ready = $null
    for ($i = 0; $i -lt 120 -and -not $ready; $i++) {
      Start-Sleep -Milliseconds 250
      $ready = (Send-Cdp 'Runtime.evaluate' @{ expression = "document.readyState==='complete'&&document.querySelector('#txbody tr, #txlist .tx, .txrow')?JSON.stringify({dcl:performance.getEntriesByType('navigation')[0].domContentLoadedEventEnd,load:performance.getEntriesByType('navigation')[0].loadEventEnd,fcp:(performance.getEntriesByName('first-contentful-paint')[0]||{}).startTime||0,lcp:window.__lcp||0}):''"; returnByValue = $true }).result.value
    }
    if (-not $ready) { throw 'the dashboard did not finish loading' }
    Start-Sleep -Milliseconds 300
    $after = @{}; (Send-Cdp 'Performance.getMetrics').metrics | ForEach-Object { $after[$_.name] = $_.value }
    $j = $ready | ConvertFrom-Json
    $rows += [pscustomobject]@{
      ScriptMs = [math]::Round(1000 * ($after.ScriptDuration - $before.ScriptDuration)); LayoutMs = [math]::Round(1000 * ($after.LayoutDuration - $before.LayoutDuration))
      StyleMs = [math]::Round(1000 * ($after.RecalcStyleDuration - $before.RecalcStyleDuration)); Nodes = $after.Nodes
      FirstPaintMs = [math]::Round($j.fcp); DashboardPaintMs = [math]::Round($j.lcp); ContentLoadedMs = [math]::Round($j.dcl); LoadedMs = [math]::Round($j.load)
    }
  }
  $med = { param($k) $v = @($rows | ForEach-Object { $_.$k } | Sort-Object); $v[[math]::Floor($v.Count / 2)] }
  [pscustomobject]@{ Page = (Split-Path $Page -Leaf); Runs = $Runs; CpuSlowdown = "${Cpu}x"; ScriptMs = & $med ScriptMs; LayoutMs = & $med LayoutMs; StyleMs = & $med StyleMs; Nodes = & $med Nodes; FirstPaintMs = & $med FirstPaintMs; DashboardPaintMs = & $med DashboardPaintMs; ContentLoadedMs = & $med ContentLoadedMs; LoadedMs = & $med LoadedMs }
  $ws.Dispose()
} finally { Stop-Process -Id $pr.Id -Force -ErrorAction SilentlyContinue; Start-Sleep -Milliseconds 300; Remove-Item -Recurse -Force $prof -ErrorAction SilentlyContinue }
