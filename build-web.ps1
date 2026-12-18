# Builds dist/index.html: the dashboard (index.html) with Mozilla pdf.js (vendor/pdfjs) embedded as inert compressed text,
# which the page starts only when a PDF statement is opened. Publish / package dist/index.html, not index.html.
$root = $PSScriptRoot
$html = [IO.File]::ReadAllText((Join-Path $root 'index.html'), [Text.Encoding]::UTF8)
$main = [IO.File]::ReadAllText((Join-Path $root 'vendor\pdfjs\pdf.min.mjs'), [Text.Encoding]::UTF8)
$work = [IO.File]::ReadAllText((Join-Path $root 'vendor\pdfjs\pdf.worker.min.mjs'), [Text.Encoding]::UTF8)
foreach ($js in $main, $work) { if ($js -match '(?i)</script|<!--') { throw 'pdf.js contains text that cannot sit inside a script element' } }
if (-not $html.Contains('<!--PDFJS-->')) { throw 'index.html has no <!--PDFJS--> marker' }
$lic = '<!-- pdf.js 6.5.438 (c) Mozilla and contributors, Apache License 2.0: https://github.com/mozilla/pdf.js/blob/master/LICENSE -->'
# Inert text (pdf.js and each language's FAQ) is stored gzip-compressed as base64 and marked data-gz: the page then has
# about a third as much to read when it opens, and unpacks a block only when it is used.
function Get-Gzip([string]$text) {
  $b = [Text.Encoding]::UTF8.GetBytes($text); $ms = [IO.MemoryStream]::new()
  $g = [IO.Compression.GZipStream]::new($ms, [IO.Compression.CompressionLevel]::Optimal); $g.Write($b, 0, $b.Length); $g.Dispose()
  [Convert]::ToBase64String($ms.ToArray())
}
$block = "$lic`n<script type=`"text/x-pdfjs`" id=`"pdfjs-worker`" data-gz=`"1`">$(Get-Gzip $work)</script>`n<script type=`"text/x-pdfjs`" id=`"pdfjs-main`" data-gz=`"1`">$(Get-Gzip $main)</script>"
$out = $html.Replace('<!--PDFJS-->', $block)
$faqRe = [regex]'<script type="text/x-faq" id="(faq-[\w-]+)">([\s\S]*?)</script>'
if ($faqRe.Matches($out).Count -lt 1) { throw 'index.html has no FAQ blocks: run tools/faq-to-html.ps1' }
$out = $faqRe.Replace($out, { param($m) "<script type=`"text/x-faq`" id=`"$($m.Groups[1].Value)`" data-gz=`"1`">$(Get-Gzip $m.Groups[2].Value)</script>" })
# The translation tables become JSON text (not script), so the page reads none of them when it opens and only the
# one a language needs when it is chosen; each is checked to be plain JSON first.
$trRe = [regex]'(?m)^const (TR\d?)=\[\n([\s\S]*?)\n\];\n'
$trs = $trRe.Matches($out)
if ($trs.Count -ne 4) { throw "expected 4 translation tables, found $($trs.Count)" }
$trJson = ''
foreach ($m in $trs) {
  $rows = ($m.Groups[2].Value -split "`n" | Where-Object { $_ -notmatch '^\s*//' }) -join "`n"
  $json = "[`n$rows`n]"
  if ($json -match '(?i)</script|<!--') { throw "$($m.Groups[1].Value) has text that can't sit inside a script element" }
  try { $p = $json | ConvertFrom-Json } catch { throw "$($m.Groups[1].Value) is not plain JSON: $_" }
  $trJson += "<script type=`"application/json`" id=`"tr-$($m.Groups[1].Value)`">$json</script>`n"
}
$out = $trRe.Replace($out, '')
$lazy = 'const trTab=n=>({TR,TR2,TR3,TR4})[n];'
if (-not $out.Contains($lazy)) { throw 'index.html has no trTab line' }
$out = $out.Replace($lazy, "const TRJ={},trTab=n=>TRJ[n]||(TRJ[n]=JSON.parse(document.getElementById('tr-'+n).textContent));")
# Language flags from flag-icons (MIT, vendor/flag-icons), embedded as data: images. They are shown only with <img>,
# which never runs anything inside an SVG; each is still checked for scripts and outside links before it goes in.
if (-not $out.Contains('<!--FLAGS-->')) { throw 'index.html has no <!--FLAGS--> marker' }
$flags = [ordered]@{}
foreach ($c in (Get-ChildItem (Join-Path $root 'vendor\flag-icons') -Filter *.svg | ForEach-Object BaseName)) {
  $svg = [IO.File]::ReadAllText((Join-Path $root "vendor\flag-icons\$c.svg"), [Text.Encoding]::UTF8)
  if ($svg -match '(?i)<script|\son\w+\s*=|javascript:|foreignObject|href\s*=\s*"(?!#)|url\((?!#)') { throw "flag $c.svg has content that is not allowed" }
  $flags[$c] = 'data:image/svg+xml;base64,' + [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($svg))
}
$fjson = ($flags | ConvertTo-Json -Compress)
$flic = '<!-- flag-icons 7.9.0 (c) Panayiotis Lipiridis and contributors, MIT License: https://github.com/lipis/flag-icons/blob/main/LICENSE -->'
$out = $out.Replace('<!--FLAGS-->', "$flic`n<script type=`"application/json`" id=`"flagdata`">$fjson</script>`n$trJson")
# The version comes from version.properties, the same file the Android build reads, so the page and the APK always agree.
$ver = @{}
foreach ($l in [IO.File]::ReadAllLines((Join-Path $root 'version.properties'))) { if ($l -match '^\s*(versionName|versionCode)\s*=\s*(\S+)\s*$') { $ver[$Matches[1]] = $Matches[2] } }
if ($ver.versionName -notmatch '^\d+\.\d+\.\d+$' -or $ver.versionCode -notmatch '^\d+$') { throw 'version.properties needs versionName=X.Y.Z and versionCode=N' }
$vmeta = '<meta name="app-version" content="">'
if (-not $out.Contains($vmeta)) { throw 'index.html has no empty app-version meta tag' }
$out = $out.Replace($vmeta, "<meta name=`"app-version`" content=`"$($ver.versionName)+$($ver.versionCode)`">")
New-Item -ItemType Directory -Force (Join-Path $root 'dist') | Out-Null
[IO.File]::WriteAllText((Join-Path $root 'dist\index.html'), $out, [Text.UTF8Encoding]::new($false))
Write-Output ("Built dist/index.html ({0:N0} KB)" -f ((Get-Item (Join-Path $root 'dist\index.html')).Length / 1KB))
