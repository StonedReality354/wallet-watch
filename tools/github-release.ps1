# Keeps a copy of the built APK for the current version and, with -Publish, makes a GitHub release for it.
#   .\tools\github-release.ps1            copy the APK into releases\ (run after each build)
#   .\tools\github-release.ps1 -Publish   also tag the pushed commit and upload the APK as a GitHub release
# The release notes are the CHANGELOG.md entries since the last release.
param([switch]$Publish)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$ver = @{}
foreach ($l in [IO.File]::ReadAllLines((Join-Path $root 'version.properties'))) { if ($l -match '^\s*(versionName|versionCode)\s*=\s*(\S+)\s*$') { $ver[$Matches[1]] = $Matches[2] } }
$name = $ver.versionName; $code = $ver.versionCode
if ($name -notmatch '^\d+\.\d+\.\d+$') { throw 'version.properties needs versionName=X.Y.Z' }

$built = Join-Path $root "android\app\build\outputs\apk\debug\Wallet-Watch-v$name-debug.apk"
$keep = Join-Path $root "releases\Wallet-Watch-v$name-debug.apk"
if (Test-Path $built) {
  $aapt = Get-ChildItem "$env:USERPROFILE\android-sdk\build-tools" -Recurse -Filter aapt2.exe | Select-Object -First 1
  if ($aapt) {
    $pkg = (& $aapt.FullName dump badging $built | Select-String '^package:').ToString()
    if ($pkg -notmatch "versionCode='$code'" -or $pkg -notmatch "versionName='$([regex]::Escape($name))'") { throw "the built APK isn't version $name (build $code): $pkg" }
  }
  New-Item -ItemType Directory -Force (Split-Path $keep) | Out-Null
  Copy-Item $built $keep -Force
  Write-Output "Kept $keep"
} elseif (-not (Test-Path $keep)) { throw "no APK for ${name}: build it first" }
if (-not $Publish) { return }

Push-Location $root
try {
  $tag = "v$name"
  git fetch -q origin
  $head = git rev-parse HEAD
  if ((git rev-parse origin/main) -ne $head) { throw 'push the commit for this version before publishing it' }
  if (git status --porcelain -- index.html build-web.ps1 version.properties vendor android) { throw 'the app has uncommitted changes: commit and push them first' }
  $repo = gh repo view --json nameWithOwner --jq .nameWithOwner
  $tags = @(gh release list --limit 100 --json tagName --jq '.[].tagName')
  if ($tags -contains $tag) { throw "release $tag already exists" }

  $prev = $tags | Where-Object { $_ -match '^v\d+\.\d+\.\d+$' } |
    Sort-Object { [version]$_.Substring(1) } | Select-Object -Last 1
  $log = [IO.File]::ReadAllText((Join-Path $root 'CHANGELOG.md'), [Text.Encoding]::UTF8)
  $notes = [Text.StringBuilder]::new()
  foreach ($m in [regex]::Matches($log, '(?ms)^## (\d+\.\d+\.\d+) .*?(?=^## |\z)')) {
    $v = [version]$m.Groups[1].Value
    if ($v -gt [version]$name) { continue }
    if ($prev -and $v -le [version]$prev.Substring(1)) { break }
    [void]$notes.AppendLine($m.Value.TrimEnd()).AppendLine()
  }
  [void]$notes.AppendLine('Install: download the APK on the phone and open it. It is signed with a development (debug) key, so Android asks to allow installs from this source, and it updates earlier versions built the same way.')
  $nf = Join-Path ([IO.Path]::GetTempPath()) "wallet-watch-notes-$name.md"
  [IO.File]::WriteAllText($nf, $notes.ToString(), [Text.UTF8Encoding]::new($false))

  gh release create $tag $keep --repo $repo --target $head --title "Wallet Watch $name (build $code)" --notes-file $nf
  Remove-Item $nf
} finally { Pop-Location }
