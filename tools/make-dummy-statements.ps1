param(
    [string]$Start = '2025-10-01',
    [int]$Months = 12,
    [string]$OutDir = (Join-Path $PSScriptRoot '..\dummy-data'),
    [double]$OpeningBalance = 2450.00,
    [int]$Seed = 20251001
)

$rng = [System.Random]::new($Seed)
$inv = [System.Globalization.CultureInfo]::InvariantCulture
$latin1 = [System.Text.Encoding]::GetEncoding(28591)
$OutDir = [System.IO.Path]::GetFullPath($OutDir)
New-Item -ItemType Directory -Force -Path $OutDir | Out-Null

function Get-Amount([double]$lo, [double]$hi) { [math]::Round($lo + $rng.NextDouble() * ($hi - $lo), 2) }
function Get-Pick([string[]]$items) { $items[$rng.Next($items.Length)] }

function New-MonthRows([datetime]$ms) {
    $rows = [System.Collections.Generic.List[object]]::new()
    $add = { param([datetime]$d, [string]$desc, [double]$amt) $rows.Add([pscustomobject]@{ D = $d; Desc = $desc; Amt = [math]::Round($amt, 2) }) }
    $dim = [datetime]::DaysInMonth($ms.Year, $ms.Month)
    $day = { param($n) $ms.AddDays([math]::Min($n, $dim) - 1) }
    $mo = $ms.Month
    $winter = $mo -in 11, 12, 1, 2

    $pay = if ($ms -ge [datetime]'2026-04-01') { 3400.00 } else { 3250.00 }
    & $add (& $day 25) 'PAYROLL ORCHARD LABS SALARY' $pay
    if ($mo -eq 12) { & $add (& $day 19) 'PAYROLL ORCHARD LABS BONUS' 750.00 }
    & $add (& $day 1) 'Rent - Fernside Lettings' -1150.00
    & $add (& $day 3) 'Riverside Energy electricity bill' (-$(if ($winter) { Get-Amount 112 148 } else { Get-Amount 62 90 }))
    & $add (& $day 6) 'Brightwave Mobile phone plan' -24.00
    & $add (& $day 9) 'Lumen Broadband internet' -35.00
    & $add (& $day 12) 'Harbor Home insurance' -41.50
    & $add (& $day 4) 'Streamly subscription' (-$(if ($ms -ge [datetime]'2026-02-01') { 12.99 } else { 10.99 }))
    & $add (& $day 14) 'Tuneworks streaming' -9.99
    & $add (& $day 2) 'Pulse Fitness gym membership' -32.00
    & $add (& $day 26) 'Transfer to savings' -200.00
    & $add (& $day 27) 'Index fund investment' -150.00
    & $add (& $day 15) 'Car loan repayment' -185.00
    & $add (& $day 20) 'Credit card payment' (-(Get-Amount 180 320))
    & $add (& $day 28) 'Savings account interest' (Get-Amount 3 6)

    for ($d = 1; $d -le $dim; $d++) {
        $date = $ms.AddDays($d - 1)
        $dow = [int]$date.DayOfWeek
        if ($dow -eq 6) { & $add $date 'POS 4471 GREENLEAF GROCERS' (-(Get-Amount 48 115)) }
        if ($dow -eq 3 -and $rng.NextDouble() -lt 0.5) { & $add $date 'CARD 4471 CORNER MARKET SUPERMARKET' (-(Get-Amount 9 32)) }
        if ($dow -ge 1 -and $dow -le 5 -and $rng.NextDouble() -lt 0.45) { & $add $date 'CARD 4471 SUNNY BEAN CAFE' (-(Get-Amount 3.2 6.8)) }
        if ($dow -eq 1) { & $add $date ('CITY METRO TOP-UP ' + $rng.Next(1000, 9999)) -20.00 }
        if ($rng.NextDouble() -lt 0.06) { & $add $date 'Northside Fuel station' (-(Get-Amount 45 72)) }
        if ($dow -ge 5 -and $rng.NextDouble() -lt 0.3) { & $add $date (Get-Pick @('Basil & Fork restaurant', 'Night Owl Pizza', 'Little Lantern noodle bar')) (-(Get-Amount 14 58)) }
        if ($rng.NextDouble() -lt 0.04) { & $add $date 'Quickride taxi' (-(Get-Amount 9 26)) }
        if ($dow -eq 6 -and $rng.NextDouble() -lt 0.35) { & $add $date (Get-Pick @('Starlight Cinema tickets', 'Copper Kettle pub quiz', 'Pixel Arcade game night')) (-(Get-Amount 12 45)) }
        if ($rng.NextDouble() -lt ($(if ($mo -eq 12) { 0.2 } else { 0.07 }))) { & $add $date (Get-Pick @('Maple Home Store', 'Threadline clothing', 'Ironbark hardware shop', 'Paperleaf book shop')) (-(Get-Amount 11 95)) }
        if ($rng.NextDouble() -lt 0.03) { & $add $date 'Wellway Pharmacy' (-(Get-Amount 6 24)) }
        if ($rng.NextDouble() -lt 0.02) { & $add $date 'ATM cash withdrawal' -60.00 }
    }

    if ($mo % 2 -eq 0) { & $add (& $day (8 + $rng.Next(12))) 'Freelance invoice - Bluefin Studio' (Get-Pick @('420.00', '480.00', '560.00', '640.00')) }
    if ($mo -in 1, 5, 9) { & $add (& $day (10 + $rng.Next(10))) 'Brightsmile Dental check-up' -65.00 }
    if ($mo -in 1, 4, 8) { & $add (& $day (16 + $rng.Next(8))) 'Refund - Threadline clothing' (Get-Pick @('19.99', '24.99', '34.50')) }
    if ($mo -eq 12) { & $add (& $day 21) 'Evergreen Toys holiday gifts' -186.40 }
    if ($mo -eq 7) { & $add (& $day 5) 'Sunfield Travel holiday booking' -1240.00 }
    if ($mo -eq 3) { & $add (& $day 18) 'Annual car service - Northside Garage' -289.00 }
    $rows | Sort-Object D, Desc
}

function Format-Money([double]$v) { $v.ToString('#,##0.00', $inv) }

$wReg = @{ '0' = 556; '1' = 556; '2' = 556; '3' = 556; '4' = 556; '5' = 556; '6' = 556; '7' = 556; '8' = 556; '9' = 556; ',' = 278; '.' = 278; '-' = 333 }
$wBold = @{ 'P' = 667; 'a' = 556; 'i' = 278; 'd' = 611; ' ' = 278; 'o' = 611; 'u' = 611; 't' = 333; 'n' = 611; 'B' = 722; 'l' = 278; 'c' = 556; 'e' = 556 }
function Get-TextWidth([string]$s, [hashtable]$w, [double]$size) { $t = 0; foreach ($ch in $s.ToCharArray()) { $t += $w[[string]$ch] }; $t * $size / 1000 }
function ConvertTo-PdfString([string]$s) { '(' + ($s -replace '\\', '\\' -replace '\(', '\(' -replace '\)', '\)') + ')' }

function Write-StatementPdf([string]$path, [datetime]$ms, [object[]]$rows, [double]$opening) {
    $me = $ms.AddMonths(1).AddDays(-1)
    $period = '{0} to {1}' -f $ms.ToString('d MMM yyyy', $inv), $me.ToString('d MMM yyyy', $inv)
    $cDate = 40; $cDesc = 108; $rOut = 410; $rIn = 480; $rBal = 555
    $size = 9; $step = 13; $top = 668; $bottom = 84
    $perPage = [math]::Floor(($top - $bottom) / $step) + 1

    $lines = [System.Collections.Generic.List[object]]::new()
    $lines.Add(@{ K = 'sum'; Label = 'Opening balance'; Bal = $opening })
    $bal = $opening; $out = 0.0; $in = 0.0
    foreach ($r in $rows) {
        $bal = [math]::Round($bal + $r.Amt, 2)
        if ($r.Amt -lt 0) { $out += -$r.Amt } else { $in += $r.Amt }
        $lines.Add(@{ K = 'tx'; D = $r.D; Desc = $r.Desc; Amt = $r.Amt; Bal = $bal })
    }
    $lines.Add(@{ K = 'sum'; Label = 'Closing balance'; Bal = $bal })

    $pages = [System.Collections.Generic.List[string]]::new()
    $pageCount = [math]::Ceiling($lines.Count / $perPage)
    for ($p = 0; $p -lt $pageCount; $p++) {
        $sb = [System.Text.StringBuilder]::new()
        $txt = { param($font, $fs, $x, $y, $s) [void]$sb.AppendFormat($inv, "BT /{0} {1} Tf 1 0 0 1 {2:0.##} {3:0.##} Tm {4} Tj ET`n", $font, $fs, $x, $y, (ConvertTo-PdfString $s)) }
        $right = { param($font, $fs, $xr, $y, $s, $w) & $txt $font $fs ($xr - (Get-TextWidth $s $w $fs)) $y $s }
        & $txt 'F2' 16 $cDate 790 'Sample Bank'
        & $txt 'F1' 9 $cDate 774 'Everyday Account statement - fictional data for testing, not a real account'
        & $txt 'F1' 9 $cDate 750 ('Statement period: ' + $period)
        & $txt 'F1' 9 $cDate 737 'Account ending 4471    Currency: USD'
        if ($p -eq 0) {
            & $txt 'F1' 9 330 750 ('Total out: ' + (Format-Money $out))
            & $txt 'F1' 9 330 737 ('Total in: ' + (Format-Money $in))
        }
        [void]$sb.Append("0.6 w 40 700 m 555 700 l S`n")
        & $txt 'F2' 9 $cDate 688 'Date'
        & $txt 'F2' 9 $cDesc 688 'Description'
        & $right 'F2' 9 $rOut 688 'Paid out' $wBold
        & $right 'F2' 9 $rIn 688 'Paid in' $wBold
        & $right 'F2' 9 $rBal 688 'Balance' $wBold
        [void]$sb.Append("0.4 w 40 680 m 555 680 l S`n")
        $y = $top
        foreach ($l in ($lines | Select-Object -Skip ($p * $perPage) -First $perPage)) {
            if ($l.K -eq 'sum') {
                & $txt 'F2' $size $cDesc $y $l.Label
            } else {
                & $txt 'F1' $size $cDate $y $l.D.ToString('dd MMM yyyy', $inv)
                & $txt 'F1' $size $cDesc $y $l.Desc
                $a = Format-Money ([math]::Abs($l.Amt))
                if ($l.Amt -lt 0) { & $right 'F1' $size $rOut $y $a $wReg } else { & $right 'F1' $size $rIn $y $a $wReg }
            }
            & $right 'F1' $size $rBal $y (Format-Money $l.Bal) $wReg
            $y -= $step
        }
        & $txt 'F1' 8 $cDate 40 ('Page {0} of {1}' -f ($p + 1), $pageCount)
        $pages.Add($sb.ToString())
    }

    $objs = [System.Collections.Generic.List[string]]::new()
    $objs.Add('<< /Type /Catalog /Pages 2 0 R >>')
    $kids = (0..($pages.Count - 1) | ForEach-Object { '{0} 0 R' -f (5 + 2 * $_) }) -join ' '
    $objs.Add("<< /Type /Pages /Kids [$kids] /Count $($pages.Count) >>")
    $objs.Add('<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica /Encoding /WinAnsiEncoding >>')
    $objs.Add('<< /Type /Font /Subtype /Type1 /BaseFont /Helvetica-Bold /Encoding /WinAnsiEncoding >>')
    for ($i = 0; $i -lt $pages.Count; $i++) {
        $objs.Add(('<< /Type /Page /Parent 2 0 R /MediaBox [0 0 595 842] /Resources << /Font << /F1 3 0 R /F2 4 0 R >> >> /Contents {0} 0 R >>' -f (6 + 2 * $i)))
        $c = $pages[$i]
        $objs.Add(("<< /Length {0} >>`nstream`n{1}endstream" -f $latin1.GetByteCount($c), $c))
    }
    $sb = [System.Text.StringBuilder]::new()
    [void]$sb.Append("%PDF-1.4`n")
    $offsets = @()
    for ($i = 0; $i -lt $objs.Count; $i++) {
        $offsets += $latin1.GetByteCount($sb.ToString())
        [void]$sb.Append(("{0} 0 obj`n{1}`nendobj`n" -f ($i + 1), $objs[$i]))
    }
    $xref = $latin1.GetByteCount($sb.ToString())
    [void]$sb.Append("xref`n0 $($objs.Count + 1)`n0000000000 65535 f `n")
    foreach ($o in $offsets) { [void]$sb.Append(("{0:0000000000} 00000 n `n" -f $o)) }
    [void]$sb.Append("trailer`n<< /Size $($objs.Count + 1) /Root 1 0 R >>`nstartxref`n$xref`n%%EOF`n")
    [System.IO.File]::WriteAllBytes($path, $latin1.GetBytes($sb.ToString()))
    $bal
}

function Get-OfxType([string]$desc, [double]$amt) {
    if ($desc -match '^PAYROLL') { 'DIRECTDEP' } elseif ($desc -match 'interest') { 'INT' } elseif ($desc -match '^Transfer') { 'XFER' }
    elseif ($desc -match '^ATM') { 'ATM' } elseif ($desc -match '^POS') { 'POS' } elseif ($amt -gt 0) { 'CREDIT' } else { 'DEBIT' }
}

function Write-StatementOfx([string]$path, [datetime]$ms, [object[]]$rows, [double]$closing) {
    $esc = { param($s) $s -replace '&', '&amp;' -replace '<', '&lt;' -replace '>', '&gt;' }
    $end = $ms.AddMonths(1).AddDays(-1)
    $o = [System.Collections.Generic.List[string]]::new()
    $o.AddRange([string[]]@('OFXHEADER:100', 'DATA:OFXSGML', 'VERSION:102', 'SECURITY:NONE', 'ENCODING:USASCII', 'CHARSET:1252', 'COMPRESSION:NONE', 'OLDFILEUID:NONE', 'NEWFILEUID:NONE', ''))
    $o.AddRange([string[]]@('<OFX>', '<SIGNONMSGSRSV1><SONRS><STATUS><CODE>0<SEVERITY>INFO</STATUS>', ('<DTSERVER>' + $end.ToString('yyyyMMdd', $inv) + '120000<LANGUAGE>ENG</SONRS></SIGNONMSGSRSV1>')))
    $o.AddRange([string[]]@('<BANKMSGSRSV1><STMTTRNRS><TRNUID>1<STATUS><CODE>0<SEVERITY>INFO</STATUS>', '<STMTRS><CURDEF>USD', '<BANKACCTFROM><BANKID>000000000<ACCTID>00001234<ACCTTYPE>CHECKING</BANKACCTFROM>'))
    $o.Add('<BANKTRANLIST><DTSTART>' + $ms.ToString('yyyyMMdd', $inv) + '<DTEND>' + $end.ToString('yyyyMMdd', $inv))
    $i = 0
    foreach ($r in $rows) {
        $i++
        $nm = if ($r.Desc.Length -gt 32) { $r.Desc.Substring(0, 32) } else { $r.Desc }
        $o.Add('<STMTTRN><TRNTYPE>' + (Get-OfxType $r.Desc $r.Amt) + '<DTPOSTED>' + $r.D.ToString('yyyyMMdd', $inv) + '<TRNAMT>' + $r.Amt.ToString('0.00', $inv) + '<FITID>' + $r.D.ToString('yyyyMMdd', $inv) + $i.ToString('000', $inv))
        $o.Add('<NAME>' + (& $esc $nm) + $(if ($nm -ne $r.Desc) { '<MEMO>' + (& $esc $r.Desc) } else { '' }) + '</STMTTRN>')
    }
    $o.Add('</BANKTRANLIST><LEDGERBAL><BALAMT>' + $closing.ToString('0.00', $inv) + '<DTASOF>' + $end.ToString('yyyyMMdd', $inv) + '</LEDGERBAL></STMTRS></STMTTRNRS></BANKMSGSRSV1></OFX>')
    [System.IO.File]::WriteAllText($path, ($o -join "`r`n") + "`r`n", [System.Text.Encoding]::GetEncoding(1252))
}

function Write-StatementQif([string]$path, [object[]]$rows) {
    $o = [System.Collections.Generic.List[string]]::new()
    $o.Add('!Type:Bank')
    foreach ($r in $rows) { $o.AddRange([string[]]@(('D' + $r.D.ToString('MM/dd/yyyy', $inv)), ('T' + $r.Amt.ToString('#,##0.00', $inv)), ('P' + $r.Desc), '^')) }
    [System.IO.File]::WriteAllText($path, ($o -join "`r`n") + "`r`n", [System.Text.UTF8Encoding]::new($false))
}

Add-Type -AssemblyName System.IO.Compression
function Write-Zip([string]$path, [System.Collections.Specialized.OrderedDictionary]$files) {
    $fs = [System.IO.File]::Create($path)
    try {
        $zip = New-Object System.IO.Compression.ZipArchive($fs, [System.IO.Compression.ZipArchiveMode]::Create)
        foreach ($k in $files.Keys) {
            $e = $zip.CreateEntry($k, [System.IO.Compression.CompressionLevel]::Optimal)
            $e.LastWriteTime = [DateTimeOffset]::new(2026, 1, 1, 0, 0, 0, [TimeSpan]::Zero)
            $w = New-Object System.IO.StreamWriter($e.Open(), [System.Text.UTF8Encoding]::new($false))
            $w.Write($files[$k]); $w.Dispose()
        }
        $zip.Dispose()
    } finally { $fs.Dispose() }
}

function Write-StatementXlsx([string]$path, [datetime]$ms, [object[]]$rows, [double]$opening) {
    $strs = [System.Collections.Generic.List[string]]::new(); $idx = @{}
    $si = { param($s) if (-not $idx.ContainsKey($s)) { $idx[$s] = $strs.Count; $strs.Add($s) }; $idx[$s] }
    $sb = [System.Text.StringBuilder]::new()
    $text = { param($ref, $s) [void]$sb.Append('<c r="' + $ref + '" t="s"><v>' + (& $si $s) + '</v></c>') }
    $numc = { param($ref, $v, $style) [void]$sb.Append('<c r="' + $ref + '" s="' + $style + '"><v>' + $v.ToString('0.##', $inv) + '</v></c>') }
    $end = $ms.AddMonths(1).AddDays(-1)
    [void]$sb.Append('<row r="1">'); & $text 'A1' 'Everyday account'; [void]$sb.Append('</row>')
    [void]$sb.Append('<row r="2">'); & $text 'A2' ('Statement ' + $ms.ToString('d MMMM yyyy', $inv) + ' to ' + $end.ToString('d MMMM yyyy', $inv)); [void]$sb.Append('</row>')
    [void]$sb.Append('<row r="4">'); $c = 0; foreach ($h in 'Date', 'Description', 'Money out', 'Money in', 'Balance') { & $text ([string][char](65 + $c) + '4') $h; $c++ }; [void]$sb.Append('</row>')
    $n = 5; $bal = $opening
    foreach ($r in $rows) {
        $bal = [math]::Round($bal + $r.Amt, 2)
        [void]$sb.Append('<row r="' + $n + '">')
        & $numc "A$n" ([double]($r.D - [datetime]'1899-12-30').Days) 1
        & $text "B$n" $r.Desc
        if ($r.Amt -lt 0) { & $numc "C$n" (-$r.Amt) 2 } else { & $numc "D$n" $r.Amt 2 }
        & $numc "E$n" $bal 2
        [void]$sb.Append('</row>'); $n++
    }
    $ns = 'xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"'
    $files = [ordered]@{
        '[Content_Types].xml' = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/><Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/><Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/><Override PartName="/xl/sharedStrings.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sharedStrings+xml"/></Types>'
        '_rels/.rels' = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/></Relationships>'
        'xl/workbook.xml' = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><workbook ' + $ns + ' xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships"><sheets><sheet name="Transactions" sheetId="1" r:id="rId1"/></sheets></workbook>'
        'xl/_rels/workbook.xml.rels' = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/><Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/><Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/sharedStrings" Target="sharedStrings.xml"/></Relationships>'
        'xl/styles.xml' = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><styleSheet ' + $ns + '><numFmts count="1"><numFmt numFmtId="164" formatCode="dd/mm/yyyy"/></numFmts><fonts count="1"><font><sz val="11"/><name val="Calibri"/></font></fonts><fills count="2"><fill><patternFill patternType="none"/></fill><fill><patternFill patternType="gray125"/></fill></fills><borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders><cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs><cellXfs count="3"><xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/><xf numFmtId="164" fontId="0" fillId="0" borderId="0" xfId="0" applyNumberFormat="1"/><xf numFmtId="2" fontId="0" fillId="0" borderId="0" xfId="0" applyNumberFormat="1"/></cellXfs></styleSheet>'
        'xl/worksheets/sheet1.xml' = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><worksheet ' + $ns + '><cols><col min="1" max="1" width="12" customWidth="1"/><col min="2" max="2" width="40" customWidth="1"/><col min="3" max="5" width="12" customWidth="1"/></cols><sheetData>' + $sb.ToString() + '</sheetData></worksheet>'
        'xl/sharedStrings.xml' = '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><sst ' + $ns + ' count="' + $strs.Count + '" uniqueCount="' + $strs.Count + '">' + (($strs | ForEach-Object { '<si><t>' + [System.Security.SecurityElement]::Escape($_) + '</t></si>' }) -join '') + '</sst>'
    }
    Write-Zip $path $files
}

$q = { param($s) if ($s -match '[",]') { '"' + ($s -replace '"', '""') + '"' } else { $s } }
$first = [datetime]::ParseExact($Start, 'yyyy-MM-dd', $inv)
$balance = $OpeningBalance
for ($m = 0; $m -lt $Months; $m++) {
    $ms = $first.AddMonths($m)
    $rows = @(New-MonthRows $ms)
    $name = 'statement-' + $ms.ToString('yyyy-MM', $inv)
    $csv = @('Date,Description,Amount') + ($rows | ForEach-Object { '{0},{1},{2}' -f $_.D.ToString('yyyy-MM-dd', $inv), (& $q $_.Desc), $_.Amt.ToString('0.00', $inv) })
    [System.IO.File]::WriteAllLines((Join-Path $OutDir "$name.csv"), $csv, [System.Text.UTF8Encoding]::new($false))
    $closing = Write-StatementPdf (Join-Path $OutDir "$name.pdf") $ms $rows $balance
    Write-StatementOfx (Join-Path $OutDir "$name.ofx") $ms $rows $closing
    Write-StatementQif (Join-Path $OutDir "$name.qif") $rows
    Write-StatementXlsx (Join-Path $OutDir "$name.xlsx") $ms $rows $balance
    $spent = ($rows | Where-Object { $_.Amt -lt 0 } | Measure-Object Amt -Sum).Sum
    '{0}: {1} transactions, out {2}, opening {3}, closing {4}' -f $name, $rows.Count, (Format-Money (-$spent)), (Format-Money $balance), (Format-Money $closing)
    $balance = $closing
}
