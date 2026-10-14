$ErrorActionPreference = 'Stop'

$outFile = Join-Path (Get-Location) "outputs\ocr-words.txt"
$t1dir = (Resolve-Path ".\Catal*\T1").Path
$imgs = @(Get-ChildItem -LiteralPath $t1dir -Filter "*.png" | Select-Object -ExpandProperty FullName)

Add-Type -AssemblyName System.Runtime.WindowsRuntime
$null = [Windows.Media.Ocr.OcrEngine,Windows.Foundation,ContentType=WindowsRuntime]
$null = [Windows.Graphics.Imaging.BitmapDecoder,Windows.Graphics,ContentType=WindowsRuntime]
$null = [Windows.Storage.StorageFile,Windows.Storage,ContentType=WindowsRuntime]
$null = [Windows.Storage.Streams.IRandomAccessStream,Windows.Storage.Streams,ContentType=WindowsRuntime]

$asTaskGeneric = ([System.WindowsRuntimeSystemExtensions].GetMethods() |
  Where-Object { $_.Name -eq 'AsTask' -and $_.IsGenericMethod -and
                 $_.GetParameters().Count -eq 1 -and
                 $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' })[0]

function Await($WinRtTask, $ResultType) {
  $asTask = $asTaskGeneric.MakeGenericMethod($ResultType)
  $netTask = $asTask.Invoke($null, @($WinRtTask))
  $netTask.Wait(-1) | Out-Null
  return $netTask.Result
}

$log = @()
$engine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromUserProfileLanguages()

foreach ($img in $imgs) {
  $log += ""
  $log += "##### $([System.IO.Path]::GetFileName($img)) #####"
  try {
    $file = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($img)) ([Windows.Storage.StorageFile])
    $stream = Await ($file.OpenAsync([Windows.Storage.FileAccessMode]::Read)) ([Windows.Storage.Streams.IRandomAccessStream])
    $decoder = Await ([Windows.Graphics.Imaging.BitmapDecoder]::CreateAsync($stream)) ([Windows.Graphics.Imaging.BitmapDecoder])
    $bitmap = Await ($decoder.GetSoftwareBitmapAsync()) ([Windows.Graphics.Imaging.SoftwareBitmap])
    $result = Await ($engine.RecognizeAsync($bitmap)) ([Windows.Media.Ocr.OcrResult])
    $log += "SIZE $($decoder.PixelWidth) $($decoder.PixelHeight)"
    foreach ($line in $result.Lines) {
      foreach ($w in $line.Words) {
        $r = $w.BoundingRect
        $log += ("{0}|{1}|{2}|{3}" -f [int][math]::Round($r.Y), [int][math]::Round($r.X), [int][math]::Round($r.Height), $w.Text)
      }
    }
    $stream.Dispose()
  } catch {
    $log += "FAILED: $($_.Exception.Message)"
  }
}

$log | Out-File -FilePath $outFile -Encoding utf8
Write-Output "Done: $((Get-Content -LiteralPath $outFile).Count) lines"
