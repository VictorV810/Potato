$ErrorActionPreference = 'Stop'

$target = Join-Path (Get-Location) "Catal\T1\Resum T1.md"
if (-not (Test-Path -LiteralPath $target)) {
  $target = (Get-ChildItem -Recurse -LiteralPath (Get-Location) -Filter "Resum T1.md" | Select-Object -First 1).FullName
}

$lines = [System.IO.File]::ReadAllLines($target, [System.Text.Encoding]::UTF8)
$out = New-Object System.Collections.Generic.List[string]

$i = 0
while ($i -lt $lines.Count) {
  $line = $lines[$i]
  if ($line.TrimStart().StartsWith('|')) {
    # collect the whole table block
    $block = New-Object System.Collections.Generic.List[string]
    while ($i -lt $lines.Count -and $lines[$i].TrimStart().StartsWith('|')) {
      $block.Add($lines[$i]); $i++
    }

    # parse cells
    $rows = @()
    foreach ($b in $block) {
      $t = $b.Trim()
      $t = $t.Substring(1)
      if ($t.EndsWith('|')) { $t = $t.Substring(0, $t.Length - 1) }
      $cells = $t.Split('|') | ForEach-Object { $_.Trim() }
      $rows += ,@($cells)
    }

    $cols = ($rows | ForEach-Object { $_.Count } | Measure-Object -Maximum).Maximum

    # column widths (ignore separator rows)
    $w = @()
    for ($c = 0; $c -lt $cols; $c++) {
      $max = 3
      foreach ($r in $rows) {
        if ($c -ge $r.Count) { continue }
        $cell = $r[$c]
        if ($cell -match '^:?-{1,}:?$') { continue }
        if ($cell.Length -gt $max) { $max = $cell.Length }
      }
      $w += $max
    }

    foreach ($r in $rows) {
      $parts = @()
      for ($c = 0; $c -lt $cols; $c++) {
        $cell = if ($c -lt $r.Count) { $r[$c] } else { '' }
        if ($cell -match '^(:?)-{1,}(:?)$') {
          $left = $Matches[1]; $right = $Matches[2]
          $dashCount = $w[$c] - $left.Length - $right.Length
          if ($dashCount -lt 1) { $dashCount = 1 }
          $cell = $left + ('-' * $dashCount) + $right
        } else {
          $cell = $cell.PadRight($w[$c])
        }
        $parts += $cell
      }
      $out.Add('| ' + ($parts -join ' | ') + ' |')
    }
  } else {
    $out.Add($line); $i++
  }
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllLines($target, $out, $utf8NoBom)
Write-Output "Formatted: $target"
