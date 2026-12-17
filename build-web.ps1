# Builds dist/index.html: the dashboard (index.html) with Mozilla pdf.js (vendor/pdfjs) embedded as inert text,
# which the page starts only when a PDF statement is opened. Publish / package dist/index.html, not index.html.
$root = $PSScriptRoot
$html = [IO.File]::ReadAllText((Join-Path $root 'index.html'), [Text.Encoding]::UTF8)
$main = [IO.File]::ReadAllText((Join-Path $root 'vendor\pdfjs\pdf.min.mjs'), [Text.Encoding]::UTF8)
$work = [IO.File]::ReadAllText((Join-Path $root 'vendor\pdfjs\pdf.worker.min.mjs'), [Text.Encoding]::UTF8)
foreach ($js in $main, $work) { if ($js -match '(?i)</script|<!--') { throw 'pdf.js contains text that cannot sit inside a script element' } }
if (-not $html.Contains('<!--PDFJS-->')) { throw 'index.html has no <!--PDFJS--> marker' }
$lic = '<!-- pdf.js 6.5.438 (c) Mozilla and contributors, Apache License 2.0: https://github.com/mozilla/pdf.js/blob/master/LICENSE -->'
$block = "$lic`n<script type=`"text/x-pdfjs`" id=`"pdfjs-worker`">$work</script>`n<script type=`"text/x-pdfjs`" id=`"pdfjs-main`">$main</script>"
$out = $html.Replace('<!--PDFJS-->', $block)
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
$out = $out.Replace('<!--FLAGS-->', "$flic`n<script type=`"application/json`" id=`"flagdata`">$fjson</script>")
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
