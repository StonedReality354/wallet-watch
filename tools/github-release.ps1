# Keeps a copy of the signed release APK for the current version and, with -Publish, makes a GitHub release for it.
#   .\tools\github-release.ps1            check the APK's version and signature, copy it into releases\ (run after each build)
#   .\tools\github-release.ps1 -Publish   also tag the pushed commit and upload the APK as a GitHub release
# Only an APK signed with the release key in ~/.wallet-watch-signing is accepted.
# The release notes are the CHANGELOG.md entries since the last release.
param([switch]$Publish)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$ver = @{}
foreach ($l in [IO.File]::ReadAllLines((Join-Path $root 'version.properties'))) { if ($l -match '^\s*(versionName|versionCode)\s*=\s*(\S+)\s*$') { $ver[$Matches[1]] = $Matches[2] } }
$name = $ver.versionName; $code = $ver.versionCode
if ($name -notmatch '^\d+\.\d+\.\d+$') { throw 'version.properties needs versionName=X.Y.Z' }

$tools = Get-ChildItem "$env:USERPROFILE\android-sdk\build-tools" -Directory | Sort-Object { [version]$_.Name } | Select-Object -Last 1
$built = Join-Path $root "android\app\build\outputs\apk\release\Wallet-Watch-v$name-release.apk"
$keep = Join-Path $root "releases\Wallet-Watch-v$name.apk"
if (Test-Path $built) {
  $pkg = (& (Join-Path $tools.FullName 'aapt2.exe') dump badging $built | Select-String '^package:').ToString()
  if ($pkg -notmatch "versionCode='$code'" -or $pkg -notmatch "versionName='$([regex]::Escape($name))'") { throw "the built APK isn't version $name (build $code): $pkg" }

  # the APK's signing certificate must be the release key's
  $sdir = Join-Path $env:USERPROFILE '.wallet-watch-signing'
  $sp = @{}; foreach ($l in [IO.File]::ReadAllLines((Join-Path $sdir 'signing.properties'))) { if ($l -match '^(\w+)=(.*)$') { $sp[$Matches[1]] = $Matches[2] } }
  $kt = Join-Path $env:JAVA_HOME 'bin\keytool.exe'
  $want = ((& $kt -list -v -keystore (Join-Path $sdir $sp.storeFile) -storetype PKCS12 -storepass $sp.storePassword -alias $sp.keyAlias | Select-String 'SHA256:').ToString() -replace '.*SHA256:\s*', '' -replace ':', '').Trim().ToLower()
  $sp = $null
  $out = & (Join-Path $tools.FullName 'apksigner.bat') verify --print-certs -v $built
  if ($LASTEXITCODE -ne 0) { throw "the APK's signature doesn't verify" }
  $got = (($out | Select-String 'Signer.*certificate SHA-256 digest:' | Select-Object -First 1).ToString() -replace '.*digest:\s*', '').Trim().ToLower()
  if ($got -ne $want) { throw 'the APK is not signed with the release key' }
  if (-not ($out | Select-String 'Verified using v2 scheme \(APK Signature Scheme v2\): true')) { throw 'the APK has no v2 signature' }

  New-Item -ItemType Directory -Force (Split-Path $keep) | Out-Null
  Copy-Item $built $keep -Force
  Write-Output "Kept $keep (signed with the release key)"
} elseif (-not (Test-Path $keep)) { throw "no signed release APK for ${name}: build it first" }
if (-not $Publish) { return }

Push-Location $root
try {
  $tag = "v$name"
  git fetch -q origin
  $head = git rev-parse HEAD
  if ((git rev-parse origin/main) -ne $head) { throw 'push the commit for this version before publishing it' }
  if (git status --porcelain -- index.html build-web.ps1 version.properties vendor android CHANGELOG.md LICENSE) { throw 'the app has uncommitted changes: commit and push them first' }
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
  [void]$notes.AppendLine('Install: download the APK on the phone and open it. Android asks to allow installs from that source the first time. It installs as an update over any earlier release from this page.').AppendLine()
  [void]$notes.AppendLine('Licence: Wallet Watch is licensed under the PolyForm Noncommercial License 1.0.0, for this version and every other. You may use, change and share it for personal use, research and other non-commercial purposes, but not sell it or make money from it in any other way. The full licence text is attached to this release as LICENSE.')
  $nf = Join-Path ([IO.Path]::GetTempPath()) "wallet-watch-notes-$name.md"
  [IO.File]::WriteAllText($nf, $notes.ToString(), [Text.UTF8Encoding]::new($false))

  gh release create $tag $keep (Join-Path $root 'LICENSE') --repo $repo --target $head --title "Wallet Watch $name (build $code)" --notes-file $nf
  Remove-Item $nf
} finally { Pop-Location }
