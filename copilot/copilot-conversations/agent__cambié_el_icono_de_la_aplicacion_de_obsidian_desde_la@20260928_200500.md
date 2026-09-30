---
epoch: 1790618700000
mode: agent
backendId: opencode
sessionId: "ses_f16cfd9abffe4QPwiAbJfORlxs"
agentLabel: "Icono personalizado de Obsidian en barra de tareas"
lastAccessedAt: 1790674916386
usage: '{"usedTokens":50733,"contextWindow":200000,"updatedAt":1790763895187}'
tags:
  - copilot-conversation
---

**user**: cambié el icono de la aplicacion de obsidian desde la configuracion por una imagen, pero cuando anclo obsidian en la barra de tareas se quita, es normal?
se puede encontrar maneras de hacerlo permanente?
[Timestamp: 2026/09/28 20:05:00]

**ai**: Sí, esto es un comportamiento bastante común en Windows cuando cambias el icono personalizado desde la configuración de Obsidian. No es un error, sino un tema relacionado con el caché de iconos de Windows y cómo funcionan los accesos directos anclados a la barra de tareas.

## ¿Por qué pasa esto?

Cuando cambias el icono desde `Configuración > Apariencia > Icono personalizado de la aplicación`, Obsidian solo cambia el icono de la ventana y, en algunos casos, el que muestra mientras está abierto. Sin embargo, el icono anclado a la barra de tareas está vinculado al acceso directo (`.lnk`) que Windows está usando, y además Windows guarda los iconos en su caché. Por eso, al anclarlo de nuevo puede volver a aparecer el icono antiguo o "desaparecer" visualmente.

## ¿Cómo hacerlo permanente?

Para que el icono se mantenga en la barra de tareas, lo más fiable es cambiarlo directamente en el acceso directo que vas a anclar, usando un archivo `.ico`.

### 1. Convertir tu imagen a `.ico`

Windows lee mucho mejor los archivos `.ico` para iconos de accesos directos. Puedes convertir tu imagen usando herramientas online gratuitas como:

- [convertico.com](https://convertico.com/es)
- [icoconverter.com](https://icoconverter.com/es)
- [cloudconvert.com](https://cloudconvert.com/es/png-to-ico)

Guarda ese `.ico` en una ubicación permanente (dentro de tu vault o en otra carpeta que no muevas).

### 2. Crear o modificar un acceso directo con tu icono

1. Busca `Obsidian.exe` en tu instalación (o usa tu acceso directo de escritorio).
2. Haz clic derecho sobre él > `Crear acceso directo` (si no lo tienes en escritorio).
3. Haz clic derecho en ese nuevo acceso directo > `Propiedades`.
4. Ve a la pestaña `Acceso directo` > `Cambiar icono...`.
5. Pulsa `Examinar...` y selecciona tu archivo `.ico`.
6. Aplica los cambios.

### 3. Anclarlo correctamente a la barra de tareas

1. Desancla el icono actual de Obsidian de la barra de tareas (clic derecho > `Desanclar de la barra de tareas`).
2. Cierra Obsidian por completo.
3. Abre Obsidian usando **ese acceso directo modificado** (el que tiene tu icono).
4. Mientras está abierto, haz clic derecho en su icono en la barra de tareas > `Anclar a la barra de tareas`.

Esto debería hacer que se mantenga con tu icono personalizado.

### 4. Limpiar el caché de iconos (si persiste)

Si aún ves el icono antiguo, el caché de Windows puede estar interfiriendo. Puedes limpiarlo de la siguiente forma:

1. Cierra todas las ventanas.
2. Abre el `Símbolo del sistema` o `PowerShell` como administrador.
3. Ejecuta el siguiente comando:

```cmd
ie4uinit.exe -ClearIconCache
taskkill /IM explorer.exe /F
start explorer.exe
```

Esto reiniciará el Explorador de Windows y limpiará el caché de iconos.

---

## Notas importantes

- Este método es permanente y suele sobrevivir a actualizaciones de Obsidian, ya que estás modificando el acceso directo, no el ejecutable.
- Evita mover el archivo `.ico` después de aplicarlo, ya que el acceso directo perderá su referencia.
- Cambiar el icono desde los ajustes de Obsidian no es necesario si usas este método; puedes dejarlo o quitarlo, esto no interferirá.

¿Tienes alguna duda con algún paso en específico? Puedo guiarte a través de él sin problema!
[Timestamp: 2026/09/28 20:05:00]

**user**: puedo hacer que al abrir obsidian en vez de abrirme una boveda, me abra el administrador de bovedas?
[Timestamp: 2026/09/29 11:35:19]

**ai**: 
[Timestamp: 2026/09/29 11:35:19]

**user**: puedo hacer que al abrir obsidian en vez de abrirme una boveda, me abra el administrador de bovedas?
[Timestamp: 2026/09/29 11:42:15]

**ai**: Sí se puede, pero **no hay ningún ajuste nativo** para ello: Obsidian siempre reabre la bóveda marcada como abierta. Lo confirmé mirando el código de tu instalación (Obsidian 1.13.7), en el proceso principal:

```js
let _e = () => {
  for (let o in L) L[o].open && me(o);          // abre las bóvedas con "open": true
  Object.keys(Y).length === 0 && ye()            // si no abrió ninguna → administrador de bóvedas
};
```

Es decir: **si ninguna bóveda tiene `open: true`, arranca directo en el administrador.** Ese estado se guarda en `%APPDATA%\obsidian\obsidian.json`, y el tuyo ahora mismo es:

```json
"139736a256f2e480": { "path": "…\\Ralsei Vault ^^", "ts": 1790674479665, "open": true }
```

## Opción 1 — a mano (una vez)

1. **Cierra Obsidian del todo** (importante: si está abierto, al salir reescribe el archivo y vuelve a poner `open: true`).
2. Abre `%APPDATA%\obsidian\obsidian.json` (la ruta: `C:\Users\Qingyi Lin\AppData\Roaming\obsidian\obsidian.json`).
3. Borra `,"open":true` (incluida la coma) y guarda.
4. Abre Obsidian → te aparece el administrador de bóvedas.

## Opción 2 — permanente, con un lanzador

Como el archivo se reescribe solo, el truco es un `.bat` que limpia la marca y arranca Obsidian:

```bat
@echo off
powershell -NoProfile -Command "$p='$env:APPDATA\obsidian\obsidian.json'; $j=Get-Content -LiteralPath $p -Raw|ConvertFrom-Json; foreach($k in @($j.vaults.PSObject.Properties.Name)){$j.vaults.$k.PSObject.Properties.Remove('open')}; [IO.File]::WriteAllText($p,($j|ConvertTo-Json -Depth 5 -Compress))"
start "" "%LOCALAPPDATA%\Programs\Obsidian\Obsidian.exe"
```

Crea el archivo, clic derecho → **Enviar a > Escritorio (crear acceso directo)**, y en las propiedades del acceso directo cambia el icono por tu `icon.ico` (el que te dejó Obsidian en `C:\Users\Qingyi Lin\AppData\Roaming\obsidian\icon.ico`, 370 KB) y así también te queda el icono en la barra de tareas sin pelearte con la caché de Windows.

## Atajo dentro de Obsidian

Para no cerrar nada, el comando `Gestionar bóvedas` (`Ctrl+Alt+N` por defecto) abre el administrador al instante. Y en modo ventana, `Ctrl+Shift+N` también lo lanza. Puedes reasignarlo en *Ajustes > Atajos de teclado* si quieres.

¿Quieres que te cree el `.bat` en el vault y el acceso directo en el escritorio?
[Timestamp: 2026/09/29 11:42:15]

**user**: si
[Timestamp: 2026/09/29 11:43:18]

**ai**: Listo. Creé las dos cosas y verifiqué el acceso directo.

## Archivos

**Script:** `outputs/abrir-administrador-bovedas.ps1` (en el vault)

```powershell
$config = Join-Path $env:APPDATA 'obsidian\obsidian.json'
$configData = Get-Content -LiteralPath $config -Raw | ConvertFrom-Json
foreach ($vaultId in @($configData.vaults.PSObject.Properties.Name)) {
    $configData.vaults.$vaultId.PSObject.Properties.Remove('open')
}
[IO.File]::WriteAllText($config, ($configData | ConvertTo-Json -Depth 5 -Compress))
Start-Process "$env:LOCALAPPDATA\Programs\Obsidian\Obsidian.exe"
```

**Acceso directo:** `C:\Users\Qingyi Lin\Desktop\Obsidian (administrador de bovedas).lnk`

| Propiedad | Valor |
|---|---|
| Target | `powershell.exe` con `-WindowStyle Hidden` (sin destello de consola) |
| Icono | `%APPDATA%\obsidian\icon.ico` (tu icono personalizado) |
| Descripción | Abre Obsidian en el administrador de bóvedas |

## Verificación

Probé la transformación del JSON sobre una **copia** del archivo, sin tocar el real. El resultado quita `"open":true` y sigue siendo JSON válido:

```json
{"vaults":{"808b16067c6e1cf4":{"path":"…\\Obsidian Sandbox","ts":1790618493581},"139736a256f2e480":{"path":"…\\Ralsei Vault ^^","ts":1790674479665}},"language":"es","icon":"icon.ico"}
```

**No toqué tu `obsidian.json` real** porque Obsidian está corriendo ahora mismo y lo reescribiría al salir.

## Para usarlo

1. Cierra Obsidian del todo.
2. Haz doble clic en el acceso directo del escritorio → debería abrirte el administrador de bóvedas.
3. Ábrelo desde ahí, ancla a la barra de tareas con el botón derecho y comprueba que conserva el icono.

## Dos avisos

- **El script apunta a una ruta absoluta dentro del vault.** Si mueves o renuevas la carpeta `Ralsei Vault ^^`, el acceso directo se rompe. Si prefieres dejarlo fuera del vault, muévelo y dime y te actualizo la ruta.
- El `.ps1` vive dentro del vault, así que aparecerá en el explorador de archivos de Obsidian (no como nota, porque no es `.md`) y se versionará en git. Si molesta, lo saco a `Documentos` o a `AppData`.
[Timestamp: 2026/09/29 11:43:18]

**user**: Sí, consigo cambiar el icono, pero al anclarlo en la barra de tareas se me vuelve a la imagen original de obsidian
[Timestamp: 2026/09/30 11:38:50]

**ai**: Voy a diagnosticar el icono real y el estado de anclado en Windows.Encontré la causa exacta. Déjame revisar los verbos disponibles y montar el arreglo.Diagnóstico completo. **El problema no es tu `.ico` — es de dónde anclar.**

## Tu icono está perfecto

`%APPDATA%\obsidian\icon.ico` tiene las 6 medidas correctas y todas en BMP/DIB de 32 bits:

```
16x16  32x32  48x48  64x64  128x128  256x256   → 370.070 bytes
```

Es un `.ico` impecable. Windows no puede descartarlo por formato.

## La causa real

El botón anclado es una **copia de un acceso directo**, y su icono sale del campo `IconLocation` de esa copia. Al anclar desde la app en ejecución (o desde el acceso directo del menú Inicio), Windows genera el `.lnk` usando el icono del **ejecutable** y descarta el `setIcon()` que hace Obsidian en caliente. En el código del proceso principal de tu 1.13.7:

```js
le && !W && ue(() => v.setIcon(le))   // solo afecta a la ventana viva
```

Por eso con Obsidian abierto ves tu icono, y al anclarlo y cerrarlo vuelve el logo original.

**Lo confirmé en tu equipo.** Volqué los dos accesos directos:

| Acceso directo | `IconLocation` (antes) |
|---|---|
| Menú Inicio → `Obsidian.lnk` | `…\Programs\Obsidian\Obsidian.exe,0` ← el logo original |
| `TaskBar\Obsidian.lnk` (anclados) | **no existía** |

Y el dato que lo demuestra: en tu carpeta de anclados, `Discord.lnk` usa `app.ico` y `Microsoft Edge.lnk` usa `Edge Profile.ico` — iconos personalizados que **sí** se conservan, porque se anclaron desde accesos directos con `IconLocation` propio. Ese es exactamente el mecanismo que te falta a Obsidian.

## Lo que ya hice

1. Creé `C:\Users\Qingyi Lin\Desktop\Obsidian.lnk` → `Obsidian.exe` con `IconLocation = %APPDATA%\obsidian\icon.ico,0`
2. Arreglé también el del menú Inicio, que apuntaba al `.exe`

## El paso que falta (no se puede automatizar)

Desancla cualquier botón de Obsidian que tengas en la barra, y luego **arrastra el nuevo `Obsidian.lnk` del escritorio hasta la barra de tareas**. No botón derecho → anclar, sino arrastrar: así Windows copia el `.lnk` con su icono.

Comprobé los verbos del menú contextual por COM y **no aparece "Anclar a la barra de tareas"** en tu Explorer ahora mismo, así que el arrastre es la vía fiable.

## Si aun así sale el logo viejo

Entonces sí es la caché. Se arregla reiniciando Explorer (cierra las ventanas abiertas durante unos segundos):

```powershell
Stop-Process -Name explorer -Force
Start-Process explorer.exe
```

¿Quieres que lo ejecute yo? Te aviso antes: reinicia la barra y el explorador de archivos, así que las ventanas abiertas se recargarán.
[Timestamp: 2026/09/30 11:38:50]

**user**: ok ya funciona gracias, puedes revocar el cambio que te hice hacer sobre lo de abrir el administrador de bovedas en vez de una boveda?
[Timestamp: 2026/09/30 11:46:25]

**ai**: Hecho, revertido.

## Qué eliminé

| Elemento | Estado |
|---|---|
| `outputs\abrir-administrador-bovedas.ps1` | Eliminado |
| `outputs\` (carpeta) | Eliminada, había quedado vacía |
| Acceso directo `Obsidian (administrador de bovedas).lnk` | Ya no existía, lo habías borrado tú |

## Lo que dejé intacto

Tu `obsidian.json` sigue normal, con la marca de bóveda abierta:

```json
"139736a256f2e480": { "path": "…\\Ralsei Vault ^^", "ts": 1790760978004, "open": true }
```

Nunca llegué a modificarlo: cuando probé la transformación del JSON trabajé sobre **una copia en `%TEMP%`**, precisamente porque tenías Obsidian abierto y lo habría reescrito al salir. Así que no había nada que revertir ahí.

Los accesos directos de `Obsidian.lnk` (escritorio y menú Inicio) con tu icono personalized **se quedan**, ya que son los que arreglaron lo de la barra de tareas. Si quieres quitar alguno también, dime.
[Timestamp: 2026/09/30 11:46:25]

**user**: Puedes cambiarle el nombre de la aplicacion anclado al inicio a "CAT"?
[Timestamp: 2026/09/30 12:24:05]

**ai**: Hecho. Renombré el anclado a **CAT**.

## Cambio aplicado

```
%APPDATA%\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar\
   Obsidian.lnk  →  CAT.lnk
```

| Campo | Valor |
|---|---|
| Target | `…\Programs\Obsidian\Obsidian.exe` |
| Icon | `…\AppData\Roaming\obsidian\icon.ico,0` ← tu icono, intacto |
| Description | `CAT` |

Puse el nombre en **los dos sitios** a propósito, porque Windows puede tomar la etiqueta de cualquiera de los dos: el nombre del archivo y el campo de descripción. Así cubre ambos caminos.

## Para que se vea

La barra de tareas ya tiene cargada la lista de anclados en memoria, así que probablemente **necesitas reiniciar Explorer**:

```powershell
Stop-Process -Name explorer -Force
Start-Process explorer.exe
```

Te aviso: se recargan la barra y el explorador de archivos. ¿Lo ejecuto yo, o prefieres ponerlo?

## Si el nombre no cambia

Windows a veces ignora ambos campos y usa la identidad de la aplicación. En ese caso el método determinista es escribir la propiedad `System.AppUserModel.ID` del `.lnk` con interop de `IShellLink` + `IPropertyStore` en C#, que es lo que usan las utilidades que renombran anclados. Se puede hacer, pero es bastante más código; dímelo y lo hago.

Y un aviso menor: al renombrar el archivo, Windows puede tratar el anclado como una entrada nueva y **moverla al final** de la barra. Si pasa, es solo cuestión de arrastrarla al sitio que quieras.
[Timestamp: 2026/09/30 12:24:05]