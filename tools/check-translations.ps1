param([string]$File)
$L = [IO.File]::ReadAllLines($File, [Text.Encoding]::UTF8)
# every translation table: const TR=[ ... ]; const TR2=[ ... ]; and so on, each with the English key first
$starts = @(for ($i = 0; $i -lt $L.Count; $i++) { if ($L[$i] -match '^const (TR\d*)=\[$') { [pscustomobject]@{ name = $Matches[1]; at = $i } } })
function Get-Table($from) {
  $keys = [hashtable]::new([StringComparer]::Ordinal); $bad = New-Object System.Collections.ArrayList; $n = 0
  for ($i = $from + 1; $L[$i] -ne '];'; $i++) {
    $s = $L[$i].Trim().TrimEnd(',')
    if ($s -notmatch '^\[') { continue }
    $r = [object[]](ConvertFrom-Json $s)
    if (-not $n) { $n = $r.Count }
    if ($r.Count -ne $n) { [void]$bad.Add("line $($i+1): $($r.Count) columns, not $n") }
    $ph = (([regex]::Matches($r[0], '\{\w+\}') | ForEach-Object Value | Sort-Object) -join ',')
    for ($c = 1; $c -lt $r.Count; $c++) {
      if (-not $r[$c]) { [void]$bad.Add("line $($i+1) col ${c}: empty"); continue }
      $p2 = (([regex]::Matches($r[$c], '\{\w+\}') | ForEach-Object Value | Sort-Object) -join ',')
      if ($p2 -ne $ph) { [void]$bad.Add("line $($i+1) col ${c}: placeholders [$p2] vs [$ph]") }
    }
    if ($keys.ContainsKey($r[0])) { [void]$bad.Add("line $($i+1): duplicate '$($r[0])'") }
    $keys[$r[0]] = 1
  }
  return @{ keys = $keys; bad = $bad; end = $i }
}
$tables = foreach ($s in $starts) { $t = Get-Table $s.at; $t.name = $s.name; $t.at = $s.at; $t }
$a = $tables[0]
foreach ($t in $tables) {
  "$($t.name) rows: $($t.keys.Count), problems: $($t.bad.Count)"; $t.bad
  if ($t -ne $a) {
    "only in TR, not $($t.name): "; $a.keys.Keys | Where-Object { -not $t.keys.ContainsKey($_) }
    "only in $($t.name): "; $t.keys.Keys | Where-Object { -not $a.keys.ContainsKey($_) }
  }
}
$keep = New-Object System.Collections.ArrayList; $skip = @{}
foreach ($t in $tables) { for ($i = $t.at; $i -le $t.end; $i++) { $skip[$i] = 1 } }
for ($i = 0; $i -lt $L.Count; $i++) { if (-not $skip.ContainsKey($i)) { [void]$keep.Add($L[$i]) } }
$code = $keep -join "`n"
$code = $code.Substring($code.IndexOf('<script>'))
$lit = "'((?:[^'\\]|\\.)+)'"
$used = @()
$used += [regex]::Matches($code, "(?<![\w.])t_?\($lit") | ForEach-Object { $_.Groups[1].Value }
$used += [regex]::Matches($code, "(?<![\w.])tn\([^,()]+(?:\([^()]*\))?[^,()]*,$lit,$lit") | ForEach-Object { $_.Groups[1].Value; $_.Groups[2].Value }
$used = $used | Sort-Object -Unique
"literal keys used: $($used.Count)"
"used but not in TR:"; $used | Where-Object { -not $a.keys.ContainsKey($_) }
$html = ($L[0..([Array]::IndexOf($L, '<script>'))]) -join "`n"
"static attributes not in TR:"
[regex]::Matches($html, '(?:aria-label|title|placeholder)="([^"$]+)"') | ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique | Where-Object { -not $a.keys.ContainsKey($_) -and $_ -match '[a-z]{3}' }
