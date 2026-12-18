# Moves Wallet Watch to its next version and records the change in CHANGELOG.md.
#   patch  fixes and small adjustments (layout, wording, styling)
#   minor  new features or a change in how the app behaves
#   major  a redesign, or a change older versions can't read
# Each release gets a new version, covering every change since the one before, and the build number always goes up by one.
#   .\tools\bump-version.ps1 -Part minor -Change 'Refunds offset spending', 'New Refund type'
param(
  [Parameter(Mandatory)][ValidateSet('patch','minor','major')][string]$Part,
  [Parameter(Mandatory)][string[]]$Change
)
$root = Split-Path $PSScriptRoot
$file = Join-Path $root 'version.properties'
$ver = @{}
foreach ($l in [IO.File]::ReadAllLines($file)) { if ($l -match '^\s*(versionName|versionCode)\s*=\s*(\S+)\s*$') { $ver[$Matches[1]] = $Matches[2] } }
if ($ver.versionName -notmatch '^(\d+)\.(\d+)\.(\d+)$') { throw 'version.properties needs versionName=X.Y.Z' }
$maj = [int]$Matches[1]; $min = [int]$Matches[2]; $pat = [int]$Matches[3]
switch ($Part) { 'major' { $maj++; $min = 0; $pat = 0 } 'minor' { $min++; $pat = 0 } 'patch' { $pat++ } }
$name = "$maj.$min.$pat"; $code = [int]$ver.versionCode + 1
$utf8 = [Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllText($file, "versionName=$name`nversionCode=$code`n", $utf8)

$log = Join-Path $root 'CHANGELOG.md'
$head = "# Changelog`n`nEach version of Wallet Watch and what changed in it, newest first.`n"
$old = if (Test-Path $log) { [IO.File]::ReadAllText($log, [Text.Encoding]::UTF8) } else { $head }
$entry = "## $name (build $code) - $(Get-Date -Format 'yyyy-MM-dd')`n`n" + (($Change | ForEach-Object { "- $_" }) -join "`n") + "`n"
$i = $old.IndexOf("`n## ")
$new = if ($i -ge 0) { $old.Substring(0, $i + 1) + $entry + "`n" + $old.Substring($i + 1) } else { $old.TrimEnd() + "`n`n" + $entry }
[IO.File]::WriteAllText($log, $new, $utf8)
Write-Output "Version $name (build $code)"
