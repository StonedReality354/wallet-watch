# Puts the questions and answers into the FAQ page of index.html (the #faqbody block), one block per language:
# FAQ.md is UK English, faq\<language code>.md holds each translation, and US English is FAQ.md with the page's US_SP spellings.
# Each block is kept as inert text and the app builds only the chosen language when the FAQ is opened, so the page loads faster.
# Each "## " heading becomes a collapsible section showing its question count, each "### " a collapsible question;
# lists, tables and **bold** are kept. Run it after editing any of the files, then build as usual.
param([string]$Page = (Join-Path $PSScriptRoot '..\index.html'))
$root = Join-Path $PSScriptRoot '..'
$langs = 'en', 'en-US', 'es', 'fr', 'de', 'it', 'pt', 'nl', 'sv', 'ar', 'hi', 'zh', 'bn', 'ru', 'ur', 'id', 'ja', 'mr', 'te', 'tr', 'ta', 'vi', 'ko', 'fa', 'sw', 'fil', 'ms', 'th', 'gu', 'pa', 'pl', 'uk', 'ro', 'el', 'hu', 'cs', 'he', 'da', 'fi', 'nb'
function Format-Inline([string]$s) {
  $s = $s.Replace('&', '&amp;').Replace('<', '&lt;').Replace('>', '&gt;')
  [regex]::Replace($s, '\*\*(.+?)\*\*', '<strong>$1</strong>')
}
function Close-Para {
  if ($script:para.Count) {
    if ($script:para.Count -eq 1 -and $script:para[0] -match '^\*\*([^*]+)\*\*$') { [void]$script:sb.Append('<h3 class="faqsub">' + (Format-Inline $Matches[1]) + '</h3>') }
    else { [void]$script:sb.Append('<p>' + (Format-Inline ($script:para -join ' ')) + '</p>') }
    $script:para = @()
  }
}
function Close-List {
  if ($script:list) {
    $tag = $script:list.tag; $h = "<$tag>"
    foreach ($it in $script:list.items) {
      $h += '<li>' + (Format-Inline $it.text)
      if ($it.sub.Count) { $h += '<ul>' + (($it.sub | ForEach-Object { '<li>' + (Format-Inline $_) + '</li>' }) -join '') + '</ul>' }
      $h += '</li>'
    }
    [void]$script:sb.Append($h + "</$tag>"); $script:list = $null
  }
}
function Close-Table {
  if ($script:table.Count) {
    $rows = @($script:table | Where-Object { $_ -notmatch '^\|[-| ]+\|$' } | ForEach-Object { ,(($_.Trim().Trim('|')) -split '\s*\|\s*' | ForEach-Object { $_.Trim() }) })
    $h = '<div class="faqtbl"><table><thead><tr>' + (($rows[0] | ForEach-Object { '<th>' + (Format-Inline $_) + '</th>' }) -join '') + '</tr></thead><tbody>'
    foreach ($r in @($rows | Select-Object -Skip 1)) { $h += '<tr>' + (($r | ForEach-Object { '<td>' + (Format-Inline $_) + '</td>' }) -join '') + '</tr>' }
    [void]$script:sb.Append($h + '</tbody></table></div>'); $script:table = @()
  }
}
function Close-Blocks { Close-Para; Close-List; Close-Table }
function Close-Q { Close-Blocks; if ($script:inQ) { [void]$script:sb.Append("</div></details>`n"); $script:inQ = $false } }
function Close-Sec {
  Close-Q
  if ($script:inSec) {
    [void]$script:sb.Replace('{{count}}', "$($script:qCount)", $script:secAt, $script:sb.Length - $script:secAt)
    [void]$script:sb.Append("</div></details></section>`n"); $script:inSec = $false
  }
}
$all = New-Object Text.StringBuilder
$report = @(); $counts = [ordered]@{}
if ([IO.File]::ReadAllText($Page, [Text.Encoding]::UTF8) -notmatch 'const US_SP=\{([^}]+)\}') { throw 'US_SP was not found in the page.' }
$usSp = @{}; foreach ($m in [regex]::Matches($Matches[1], "(\w+):'(\w+)'")) { $usSp[$m.Groups[1].Value] = $m.Groups[2].Value }
function ConvertTo-UsEnglish([string]$s) {
  [regex]::Replace($s, '[A-Za-z]+', { param($m) $w = $m.Value; $u = $usSp[$w.ToLowerInvariant()]; if (-not $u) { $w } elseif ($w[0] -cne [char]::ToLowerInvariant($w[0])) { [string][char]::ToUpperInvariant($u[0]) + $u.Substring(1) } else { $u } })
}
foreach ($lang in $langs) {
  $file = if ($lang -in 'en', 'en-US') { Join-Path $root 'FAQ.md' } else { Join-Path $root "faq\$lang.md" }
  if (-not (Test-Path $file)) { Write-Warning "No FAQ for '$lang' ($file); that language will show the English one."; continue }
  $lines = [IO.File]::ReadAllLines($file, [Text.Encoding]::UTF8)
  if ($lang -eq 'en-US') { $lines = @($lines | ForEach-Object { ConvertTo-UsEnglish $_ }) }
  $sb = New-Object Text.StringBuilder
  $inSec = $false; $secAt = 0; $qCount = 0; $inQ = $false; $para = @(); $list = $null; $table = @()
  foreach ($l in $lines) {
    if ($l -match '^# ' -or $l -match '^---\s*$') { continue }
    if ($l -match '^## (.+)$') { Close-Sec; $secAt = $sb.Length; $qCount = 0; [void]$sb.Append('<section class="panel faqsec"><details class="faqgrp"><summary><h2>' + (Format-Inline $Matches[1]) + '</h2><span class="faqn" data-n="{{count}}"></span></summary><div class="faqqs">' + "`n"); $inSec = $true; continue }
    if ($l -match '^### (.+)$') { $qCount++; Close-Q; [void]$sb.Append('<details class="faq"><summary>' + (Format-Inline $Matches[1]) + '</summary><div class="faqa">'); $inQ = $true; continue }
    if ($l -match '^\s*$') { Close-Blocks; continue }
    if ($l -match '^\|') { Close-Para; Close-List; $table += $l; continue }
    if ($l -match '^  +- (.+)$' -and $list) { $list.items[-1].sub += $Matches[1]; continue }
    if ($l -match '^- (.+)$') { Close-Para; if (-not $list -or $list.tag -ne 'ul') { Close-List; $list = @{ tag = 'ul'; items = @() } }; $list.items += @{ text = $Matches[1]; sub = @() }; continue }
    if ($l -match '^\d+\. (.+)$') { Close-Para; if (-not $list -or $list.tag -ne 'ol') { Close-List; $list = @{ tag = 'ol'; items = @() } }; $list.items += @{ text = $Matches[1]; sub = @() }; continue }
    Close-List; Close-Table; if ($l -match '^\*\*' -or ($para.Count -eq 1 -and $para[0] -match '^\*\*[^*]+\*\*$')) { Close-Para }; $para += $l.Trim()
  }
  Close-Sec
  $dir = if ($lang -in 'ar', 'ur', 'fa', 'he') { 'rtl' } else { 'ltr' }
  if ($sb.ToString() -match '(?i)</script|<!--') { throw "The $lang FAQ has text that can't sit inside a script element." }
  [void]$all.Append("<script type=""text/x-faq"" id=""faq-$lang""><div class=""faqlang"" data-lang=""$lang"" lang=""$lang"" dir=""$dir"">`n" + $sb.ToString() + "</div></script>`n")
  $counts[$lang] = "$(([regex]::Matches($sb.ToString(), '<details class="faq"')).Count)/$(([regex]::Matches($sb.ToString(), '<section')).Count)"; $report += "$lang $($counts[$lang])"
}
$html = [IO.File]::ReadAllText($Page, [Text.Encoding]::UTF8)
$open = '<div id="faqbody">' + "`n"; $close = "  </div>`n</div>`n<div id=""tip"""
$a = $html.IndexOf($open); $b = $html.IndexOf($close)
if ($a -lt 0 -or $b -lt $a) { throw 'The FAQ block was not found in the page.' }
$a += $open.Length
[IO.File]::WriteAllText($Page, $html.Substring(0, $a) + $all.ToString() + $html.Substring($b), [Text.UTF8Encoding]::new($false))
"FAQ questions/sections: " + ($report -join ', ')
foreach ($k in $counts.Keys) { if ($counts[$k] -ne $counts['en']) { Write-Warning "The $k FAQ has $($counts[$k]) questions/sections but the English one has $($counts['en']): they should match." } }
