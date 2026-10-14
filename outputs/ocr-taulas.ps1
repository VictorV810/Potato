$ErrorActionPreference = 'Stop'

$outFile = Join-Path (Get-Location) "outputs\ocr-result.txt"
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
  try { $netTask.Wait(-1) | Out-Null }
  catch {
    $msgs = @()
    $ex = $netTask.Exception
    while ($ex -ne $null) { $msgs += $ex.Message; $ex = $ex.InnerException }
    throw ("faulted: " + ($msgs -join ' <- '))
  }
  return $netTask.Result
}

$log = @()

$engine = [Windows.Media.Ocr.OcrEngine]::TryCreateFromUserProfileLanguages()
$log += "Engine: $($engine.RecognizerLanguage.LanguageTag) | MaxDim: $($engine.MaxImageDimension) | Files: $($imgs.Count)"

foreach ($img in $imgs) {
  $log += ""
  $log += "===== $([System.IO.Path]::GetFileName($img)) ====="
  try {
    $file = Await ([Windows.Storage.StorageFile]::GetFileFromPathAsync($img)) ([Windows.Storage.StorageFile])
    $stream = Await ($file.OpenAsync([Windows.Storage.FileAccessMode]::Read)) ([Windows.Storage.Streams.IRandomAccessStream])
    $decoder = Await ([Windows.Graphics.Imaging.BitmapDecoder]::CreateAsync($stream)) ([Windows.Graphics.Imaging.BitmapDecoder])
    $log += "  image: $($decoder.PixelWidth)x$($decoder.PixelHeight)"
    $bitmap = Await ($decoder.GetSoftwareBitmapAsync()) ([Windows.Graphics.Imaging.SoftwareBitmap])
    $result = Await ($engine.RecognizeAsync($bitmap)) ([Windows.Media.Ocr.OcrResult])
    $log += "--- TEXT ---"
    $log += $result.Text
    $log += "--- END ---"
    $stream.Dispose()
  } catch {
    $log += "  FAILED at: $($_.Exception.Message)"
  }
}

$log | Out-File -FilePath $outFile -Encoding utf8
Write-Output "Done"
