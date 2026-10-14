$ErrorActionPreference = 'Stop'
$src = Join-Path (Get-Location) "outputs\ocr-words.txt"

$sections = @{}
$cur = $null
foreach ($line in (Get-Content -LiteralPath $src -Encoding UTF8)) {
  if ($line -match '^##### (.+) #####$') { $cur = $Matches[1]; $sections[$cur] = @(); continue }
  if ($line -notmatch '^\d+\|\d+\|\d+\|') { continue }
  $p = $line.Split('|')
  $sections[$cur] += [pscustomobject]@{ Y = [int]$p[0]; X = [int]$p[1]; H = [int]$p[2]; T = $p[3] }
}

foreach ($name in $sections.Keys) {
  $words = $sections[$name] | Sort-Object Y, X
  $rows = @()
  $cur2 = @(); $anchor = $null
  foreach ($w in $words) {
    if ($null -eq $anchor) { $anchor = $w.Y; $cur2 = @($w); continue }
    if ([math]::Abs($w.Y - $anchor) -le 9) { $cur2 += $w }
    else { $rows += ,@($cur2); $anchor = $w.Y; $cur2 = @($w) }
  }
  if ($cur2.Count -gt 0) { $rows += ,@($cur2) }

  $out = @()
  foreach ($r in $rows) {
    $r = $r | Sort-Object X
    $prevEnd = $null
    $sb = New-Object System.Text.StringBuilder
    foreach ($w in $r) {
      if ($null -ne $prevEnd -and ($w.X - $prevEnd) -gt 55) { [void]$sb.Append('  ||  ') }
      elseif ($null -ne $prevEnd) { [void]$sb.Append(' ') }
      [void]$sb.Append($w.T)
      $prevEnd = $w.X + [int]($w.T.Length * 6)
    }
    $minY = ($r | Measure-Object -Property Y -Minimum).Minimum
    $out += ("y={0}  {1}" -f $minY, $sb.ToString())
  }

  $safe = ($name -replace '[^A-Za-z0-9]+', '-')
  $dst = Join-Path (Get-Location) ("outputs\rows-$safe.txt")
  $out | Out-File -FilePath $dst -Encoding utf8
  Write-Output "$name -> $dst ($($out.Count) rows)"
}
