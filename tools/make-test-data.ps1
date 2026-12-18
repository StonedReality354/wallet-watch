param(
    [string]$Start = '2026-09-01',
    [int]$Months = 3,
    [string]$Out = (Join-Path $PSScriptRoot '..\sample-data\dummy-3-months.csv'),
    [int]$Seed = 20261217
)

$rng = [System.Random]::new($Seed)
$inv = [System.Globalization.CultureInfo]::InvariantCulture
$rows = [System.Collections.Generic.List[object]]::new()

function Add-Tx([datetime]$d, [string]$desc, [double]$amt) {
    $rows.Add([pscustomobject]@{ D = $d; Desc = $desc; Amt = [math]::Round($amt, 2) })
}
function Get-Amount([double]$lo, [double]$hi) { $lo + $rng.NextDouble() * ($hi - $lo) }
function Get-Pick([string[]]$items) { $items[$rng.Next($items.Length)] }

$first = [datetime]::ParseExact($Start, 'yyyy-MM-dd', $inv)
$last = $first.AddMonths($Months).AddDays(-1)

for ($m = 0; $m -lt $Months; $m++) {
    $ms = $first.AddMonths($m)
    $dim = [datetime]::DaysInMonth($ms.Year, $ms.Month)
    $day = { param($n) $ms.AddDays([math]::Min($n, $dim) - 1) }

    Add-Tx (& $day 25) 'PAYROLL EMPLOYER SALARY' 3250.00
    Add-Tx (& $day 1) 'Rent - letting agent' -1150.00
    Add-Tx (& $day 3) 'Electricity bill' (-(Get-Amount 68 96))
    Add-Tx (& $day 6) 'Mobile phone plan' -24.00
    Add-Tx (& $day 9) 'Broadband internet' -35.00
    Add-Tx (& $day 12) 'Home insurance' -41.50
    Add-Tx (& $day 4) 'Video streaming subscription' -10.99
    Add-Tx (& $day 14) 'Music streaming' -9.99
    Add-Tx (& $day 2) 'Gym membership' -32.00
    Add-Tx (& $day 26) 'Transfer to savings' -200.00
    Add-Tx (& $day 27) 'Index fund investment' -150.00
    Add-Tx (& $day 15) 'Car loan repayment' -185.00
    Add-Tx (& $day 20) 'Credit card payment' (-(Get-Amount 180 320))
    Add-Tx (& $day 28) 'Savings account interest' (Get-Amount 3 6)

    for ($d = 1; $d -le $dim; $d++) {
        $date = $ms.AddDays($d - 1)
        $dow = [int]$date.DayOfWeek
        if ($dow -eq 6) { Add-Tx $date 'POS 4471 LOCAL GROCER' (-(Get-Amount 48 115)) }
        if ($dow -eq 3 -and $rng.NextDouble() -lt 0.5) { Add-Tx $date 'CARD 4471 SUPERMARKET' (-(Get-Amount 9 32)) }
        if ($dow -ge 1 -and $dow -le 5 -and $rng.NextDouble() -lt 0.45) { Add-Tx $date 'CARD 4471 COFFEE SHOP' (-(Get-Amount 3.2 6.8)) }
        if ($dow -eq 1) { Add-Tx $date ('CITY METRO TOP-UP ' + $rng.Next(1000, 9999)) -20.00 }
        if ($rng.NextDouble() -lt 0.06) { Add-Tx $date 'Fuel station' (-(Get-Amount 45 72)) }
        if ($dow -ge 5 -and $rng.NextDouble() -lt 0.3) { Add-Tx $date (Get-Pick @('Italian restaurant', 'Pizza takeaway', 'Noodle bar')) (-(Get-Amount 14 58)) }
        if ($rng.NextDouble() -lt 0.04) { Add-Tx $date 'Taxi ride' (-(Get-Amount 9 26)) }
        if ($dow -eq 6 -and $rng.NextDouble() -lt 0.35) { Add-Tx $date (Get-Pick @('Cinema tickets', 'Pub quiz night', 'Arcade game night')) (-(Get-Amount 12 45)) }
        if ($rng.NextDouble() -lt 0.07) { Add-Tx $date (Get-Pick @('Home goods store', 'Clothing store', 'Hardware shop', 'Book shop')) (-(Get-Amount 11 95)) }
        if ($rng.NextDouble() -lt 0.03) { Add-Tx $date 'Pharmacy' (-(Get-Amount 6 24)) }
        if ($rng.NextDouble() -lt 0.02) { Add-Tx $date 'ATM cash withdrawal' -60.00 }
    }
}

Add-Tx $first.AddDays(17) 'Freelance invoice - design client' 640.00
Add-Tx $first.AddMonths(2).AddDays(9) 'Freelance invoice - design client' 480.00
Add-Tx $first.AddMonths(1).AddDays(21) 'Dental check-up' -65.00
Add-Tx $first.AddMonths(1).AddDays(23) 'Refund - Home goods store' 24.99

$sorted = $rows | Where-Object { $_.D -ge $first -and $_.D -le $last } | Sort-Object D, Desc
$q = { param($s) if ($s -match '[",]') { '"' + ($s -replace '"', '""') + '"' } else { $s } }
$lines = @('Date,Description,Amount') + ($sorted | ForEach-Object { '{0},{1},{2}' -f $_.D.ToString('yyyy-MM-dd', $inv), (& $q $_.Desc.Trim()), $_.Amt.ToString('0.00', $inv) })
[System.IO.File]::WriteAllLines([System.IO.Path]::GetFullPath($Out), $lines, [System.Text.UTF8Encoding]::new($false))
"Wrote $($sorted.Count) transactions ($($first.ToString('yyyy-MM-dd')) to $($last.ToString('yyyy-MM-dd'))) to $([System.IO.Path]::GetFullPath($Out))"
