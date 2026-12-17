# Builds the page (../dist/index.html) and copies it into the app's assets, hardened for offline use:
# the web font links are removed (the app has no internet access and uses the phone's font), and a
# Content Security Policy blocks every network request and any outside script.
& (Join-Path $PSScriptRoot '..\build-web.ps1') | Out-Null
$src  = Join-Path $PSScriptRoot '..\dist\index.html'
$dest = Join-Path $PSScriptRoot 'app\src\main\assets\index.html'
$html = [IO.File]::ReadAllText((Resolve-Path $src), [Text.Encoding]::UTF8)

$fonts = '<link[^>]*fonts\.(googleapis|gstatic)\.com[^>]*>\r?\n?'
$html = [Regex]::Replace($html, $fonts, '')
if ([Regex]::IsMatch($html, $fonts)) { throw 'web font links were not removed' }
$csp  = "<meta http-equiv=`"Content-Security-Policy`" content=`"default-src 'none'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; img-src data:; connect-src 'none'; font-src 'none'; form-action 'none'; base-uri 'none'`">"
if (-not $html.Contains('<meta charset="utf-8">')) { throw 'no <meta charset="utf-8"> to put the security policy after' }
$html = $html.Replace('<meta charset="utf-8">', "<meta charset=`"utf-8`">`n$csp")
$html = $html.Replace('Your data stays in this browser.', 'Your data is encrypted and stays on this phone.')

New-Item -ItemType Directory -Force (Split-Path $dest) | Out-Null
[IO.File]::WriteAllText($dest, $html, [Text.UTF8Encoding]::new($false))
Write-Output "Copied the page to $dest"
