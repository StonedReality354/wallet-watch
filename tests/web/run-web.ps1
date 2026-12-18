param([string]$Page = (Join-Path (Split-Path (Split-Path $PSScriptRoot)) 'dist\index.html'), [string[]]$Only = @())
$root = Split-Path (Split-Path $PSScriptRoot)
$files = @{}; Get-ChildItem "$root\sample-data" -File | ForEach-Object { $files[$_.Name] = [Convert]::ToBase64String([IO.File]::ReadAllBytes($_.FullName)) }
$prelude = 'const FILES=' + ($files | ConvertTo-Json -Compress) + ';'
$out = @()
foreach ($p in Get-ChildItem "$PSScriptRoot\probes\*.js" | Where-Object { $_.Name -notlike '_*' }) {
  if ($Only.Count -and $Only -notcontains $p.BaseName) { continue }
  Write-Host "  browser: $($p.BaseName)..." -ForegroundColor DarkGray
  $pre = if ($p.BaseName -eq 'samples') { $prelude } else { '' }
  $raw = & (Join-Path $PSScriptRoot 'edge.ps1') -Probe $p.FullName -Page $Page -Prelude $pre -Secs 280
  try { $o = $raw | ConvertFrom-Json } catch { $out += [pscustomobject]@{ Group = $p.BaseName; Test = 'probe ran'; Result = 'FAIL'; Detail = "$raw".Substring(0, [Math]::Min(300, "$raw".Length)) }; continue }
  foreach ($c in $o.checks) { $out += [pscustomobject]@{ Group = $c.group; Test = $c.name; Result = $(if ($c.ok) { 'PASS' } else { 'FAIL' }); Detail = $c.detail } }
  foreach ($c in $o.info) { $out += [pscustomobject]@{ Group = $c.group; Test = $c.name; Result = 'INFO'; Detail = $c.detail } }
  if ($o.err.Count) { $out += [pscustomobject]@{ Group = $p.BaseName; Test = 'no page errors'; Result = 'FAIL'; Detail = ($o.err -join ' | ') } }
}
$out
if ($Only.Count -and $Only -notcontains 'layout') { return }
foreach ($w in 412, 1280) {
  Write-Host "  browser: layout audit at $w px..." -ForegroundColor DarkGray
  $raw = & (Join-Path $PSScriptRoot 'layout-audit.ps1') -Widths $w -Html $Page
  $g = "Layout audit ($w px)"
  try { if (-not "$raw".Trim().StartsWith('{')) { throw "no result" }; $a = "$raw" | ConvertFrom-Json } catch { [pscustomobject]@{ Group = $g; Test = 'audit finished'; Result = 'FAIL'; Detail = "$raw" }; continue }
  $log = $a.log -join "`n"
  [pscustomobject]@{ Group = $g; Test = 'no script errors'; Result = $(if (-not $a.errors.Count) { 'PASS' } else { 'FAIL' }); Detail = ($a.errors -join ' | ') }
  [pscustomobject]@{ Group = $g; Test = '12 CSVs give 538 rows'; Result = $(if ($log -match '12 CSVs: 538 rows') { 'PASS' } else { 'FAIL' }); Detail = ($a.log | Where-Object { $_ -like '12 CSVs*' }) }
  [pscustomobject]@{ Group = $g; Test = 'same PDFs found as already imported'; Result = $(if ($log -match '12 PDFs: nothing new to import') { 'PASS' } else { 'FAIL' }); Detail = ($a.log | Where-Object { $_ -like '12 PDFs*' }) -join ' / ' }
  [pscustomobject]@{ Group = $g; Test = 'dashboard totals'; Result = $(if ($log -match 'after import: \$39,081') { 'PASS' } else { 'FAIL' }); Detail = ($a.log | Where-Object { $_ -like 'after import*' }) }
  [pscustomobject]@{ Group = $g; Test = 'all five export formats make a file'; Result = $(if ($log -match 'export files: png,pdf,csv,xlsx,ods(\n|$)') { 'PASS' } else { 'FAIL' }); Detail = ($a.log | Where-Object { $_ -like 'export*' }) -join ' / ' }
  [pscustomobject]@{ Group = $g; Test = 'no panel overflows'; Result = $(if ($log -match 'panels overflowing: none') { 'PASS' } else { 'FAIL' }); Detail = ($a.log | Where-Object { $_ -like 'panels*' }) }
}
$t = @(& powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $root 'tools\check-translations.ps1') -File (Join-Path $root 'index.html'))
$bad = @($t | Where-Object { ($_ -match 'problems: (\d+)' -and $Matches[1] -ne '0') -or ($_ -match '^only in .*: \S') })
$u = [Array]::IndexOf($t, 'used but not in TR:'); $st = [Array]::IndexOf($t, 'static attributes not in TR:')
if ($u -ge 0 -and $st -gt $u + 1) { $bad += $t[($u + 1)..($st - 1)] }
if ($st -ge 0) { $bad += @($t | Select-Object -Skip ($st + 1) | Where-Object { $_ -and $_ -notlike 'Date,Description,Amount*' }) }
[pscustomobject]@{ Group = 'Translations'; Test = 'every text is in all four translation tables'; Result = $(if ($u -ge 0 -and -not $bad.Count) { 'PASS' } else { 'FAIL' }); Detail = $(if ($bad.Count) { $bad -join ' | ' } else { ($t | Where-Object { $_ -match 'rows:' }) -join '; ' }) }