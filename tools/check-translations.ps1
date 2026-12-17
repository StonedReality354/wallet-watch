param([string]$File)
$L = [IO.File]::ReadAllLines($File, [Text.Encoding]::UTF8)
$start1 = [Array]::IndexOf($L, 'const TR=['); $start2 = [Array]::IndexOf($L, 'const TR2=[')
function Get-Table($from, $n) {
  $keys = @{}; $bad = New-Object System.Collections.ArrayList
  for ($i = $from + 1; $L[$i] -ne '];'; $i++) {
    $s = $L[$i].Trim().TrimEnd(',')
    if ($s -notmatch '^\[') { continue }
    $r = [object[]](ConvertFrom-Json $s)
    if ($r.Count -ne $n) { [void]$bad.Add("line $($i+1): $($r.Count) columns") }
    $ph = (([regex]::Matches($r[0], '\{\w+\}') | ForEach-Object Value | Sort-Object) -join ',')
    for ($c = 1; $c -lt $r.Count; $c++) {
      if (-not $r[$c]) { [void]$bad.Add("line $($i+1) col ${c}: empty"); continue }
      $p2 = (([regex]::Matches($r[$c], '\{\w+\}') | ForEach-Object Value | Sort-Object) -join ',')
      if ($p2 -ne $ph) { [void]$bad.Add("line $($i+1) col ${c}: placeholders [$p2] vs [$ph]") }
    }
    if ($keys.ContainsKey($r[0])) { [void]$bad.Add("line $($i+1): duplicate '$($r[0])'") }
    $keys[$r[0]] = 1
  }
  return @{ keys = $keys; bad = $bad }
}
$a = Get-Table $start1 8; $b = Get-Table $start2 3
"TR rows: $($a.keys.Count), problems: $($a.bad.Count)"; $a.bad
"TR2 rows: $($b.keys.Count), problems: $($b.bad.Count)"; $b.bad
"only in TR: "; $a.keys.Keys | Where-Object { -not $b.keys.ContainsKey($_) }
"only in TR2: "; $b.keys.Keys | Where-Object { -not $a.keys.ContainsKey($_) }
$code = ($L[0..($start1-1)] + $L[($start2+1)..($L.Count-1)]) -join "`n"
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
