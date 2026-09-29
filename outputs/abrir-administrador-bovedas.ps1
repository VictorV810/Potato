# Abre Obsidian directamente en el administrador de bovedas.
#
# Obsidian reabre siempre la boveda que tiene marcada con "open": true en
# %APPDATA%\obsidian\obsidian.json. Como no existe un ajuste nativo para
# desactivar eso, este script borra la marca y luego lanza Obsidian: si ninguna
# boveda queda marcada como abierta, la app arranca en el administrador.
#
# Cierra Obsidian antes de usarlo; si esta abierto, reescribira el archivo al
# salir y volvera a marcar la boveda.

$config = Join-Path $env:APPDATA 'obsidian\obsidian.json'

if (Test-Path -LiteralPath $config) {
    $configData = Get-Content -LiteralPath $config -Raw | ConvertFrom-Json

    foreach ($vaultId in @($configData.vaults.PSObject.Properties.Name)) {
        $configData.vaults.$vaultId.PSObject.Properties.Remove('open')
    }

    [IO.File]::WriteAllText($config, ($configData | ConvertTo-Json -Depth 5 -Compress))
}

$exe = Join-Path $env:LOCALAPPDATA 'Programs\Obsidian\Obsidian.exe'

if (Test-Path -LiteralPath $exe) {
    Start-Process -FilePath $exe
} else {
    Start-Process -FilePath 'obsidian://open'
}
