---
epoch: 1791972009122
mode: agent
backendId: opencode
sessionId: "ses_ec625ddffffe9ct3IGCGj57ras"
agentLabel: "Obsidian: actualización automática y versión"
lastAccessedAt: 1791972878161
usage: '{"usedTokens":66368,"contextWindow":200000,"updatedAt":1791972966865}'
tags:
  - copilot-conversation
---

**user**: mi obsidian esta actualizado? se actualiza automaticamente?
[Timestamp: 2026/10/14 12:00:09]

**ai**: Sí, está actualizado. Lo verifiqué en tu instalación local (no por la app, porque la **interfaz de línea de comandos** de Obsidian está desactivada en Ajustes → General → Avanzado, así que leí los archivos de instalación y el log de Obsidian).

## Versión actual

| Qué | Versión | Fecha |
|---|---|---|
| App de Obsidian (asar) | **1.14.4** | descargada el 6 oct 2026 |
| Instalador (`Obsidian.exe`, shell Electron) | 1.13.4 | 30 jul 2026 |
| Última versión publicada | **1.14.4** | 5 oct 2026 |

El propio log de Obsidian (`%APPDATA%\obsidian\obsidian.log`) lo confirma hoy mismo:

```
2026-10-14 09:59:10  Latest version is 1.14.4
2026-10-14 09:59:10  App is up to date.
```

Y en `%APPDATA%\obsidian\` tienes `obsidian-1.14.4.asar`, que es el paquete que la app carga al arrancar. Comparado con los releases oficiales de `obsidianmd/obsidian-releases`, **1.14.4 es la última** (publicada el 5 de octubre de 2026), así que estás al día.

## ¿Se actualiza sola?

Sí, para la app: el log muestra chequeos automáticos contra GitHub (al iniciar y luego ~cada hora: 08:40 → 09:40, etc.), y el 6 de octubre la descargó y aplicó por su cuenta:

```
2026-10-06 12:10:15  Downloading update from .../obsidian-1.14.4.asar.gz
2026-10-06 12:10:18  Update complete.
```

El flujo normal es: la descarga en segundo plano y el cambio se aplica al **reiniciar Obsidian** (te aparece el aviso de "Reiniciar para actualizar"). El interruptor de *actualizaciones automáticas* está en **Ajustes → General**, junto a tu versión actual, la del instalador y el botón de "Buscar actualizaciones".

## El detalle del instalador

El **instalador** es lo único que *no* se actualiza automáticamente: el tuyo es 1.13.4 (julio) y el release 1.14.4 ya trae un instalador nuevo (`Obsidian-1.14.4.exe`). Esto no es un problema — Obsidian solo te pide actualizarlo de vez en cuando (por ejemplo si cambia la versión de Electron o si un plugin lo requiere). Si algún día lo necesitas, se descarga desde obsidian.md/download y se ejecuta con Obsidian cerrado; no toca tus notas ni tus ajustes.

*(Nota: Copilot Plus no está activo, así que la búsqueda web la hice con la herramienta estándar en lugar del buscador de Copilot.)*
[Timestamp: 2026/10/14 12:00:09]

**user**: cómo sabré cuándo necesitaré actualizar el instalador?
[Timestamp: 2026/10/14 12:08:46]

**ai**: Buena pregunta, porque este caso es más resbaladizo que el de la app: **el instalador no tiene auto-actualización ni un chequeo propio**, así que la respuesta es "te avisa la app, o lo averiguas tú". Hay cuatro señales:

## 1. El aviso en la app (esto es nuevo en la versión que ya tienes)

El changelog de **1.14.4** incluye justamente esto:

> Added an update notice in **Settings → General** when a newer installer is available.

Es decir: a partir de 1.14.4, Obsidian mismo detecta si tu instalador está atrasado y te lo dice en **Ajustes → General** (donde también aparecen "Versión actual: 1.14.4" y "Versión del instalador: 1.13.4"). Antes de eso, el dev de Obsidian decía: *"no es necesario actualizar el instalador cada vez; si consideramos que es necesario, mostramos un aviso en la app"* — pero ese aviso era inconsistente, por eso lo añadieron formalmente ahora.

## 2. El changelog (la señal más fiable, y la que aplica a ti ahora)

Cuando una versión nueva **necesita** instalador nuevo, lo dicen dos veces en el changelog: arriba, como advertencia destacada, y al final en *Developers*. En tu caso, la 1.14.4 dice literalmente:

> **Important: opening Markdown files requires the latest installer.** Download Obsidian from our website and reinstall the app.

> Developers → The installer has been updated to use Electron **v43.7.5**.

Traducción práctica: tu instalador (1.13.4) trae **Electron 43.1.1**, y la función nueva de *"abrir archivos Markdown individuales desde fuera del vault"* exige el instalador 1.14.4 con Electron 43.7.5. Así que **sí, ahora mismo eres un caso de "conviene actualizar el instalador"** — solo si quieres esa función, no es urgente ni rompe nada. El changelog (con RSS en obsidian.md/changelog.xml) es donde siempre se anuncia, y el aviso de actualización de la app enlaza ahí.

## 3. Un plugin o tema te lo dice

Si un plugin necesita Electron más nuevo, se **niega a activarse** y muestra un aviso con botón "Download Obsidian" (le pasa a ZotLit, por ejemplo). Es el caso más molesto, porque el síntoma aparece como "el plugin no funciona" y no como "actualiza el instalador". Los temas también pueden pedirlo.

## 4. Comprobación manual

Comparar tu "Versión del instalador" (1.13.4) con la versión del instalador publicado más reciente: cada release incluye el instalador con su versión en el nombre (`Obsidian-1.14.4.exe`). Si el changelog del release menciona Electron nuevo, hay instalador nuevo.

## El caso silencioso, y cómo cubrirlo

El detalle peligroso: un instalador viejo puede **retener funciones sin avisar** (nada en la interfaz conecta "no me aparece tal cosa" con "instalador viejo"). Si quieres cobertura automática, existe el plugin **App Update Notifier** (mnaoumov, está en el repositorio oficial de plugins de la comunidad): pone un indicador en la barra de estado con lo que está atrasado —vigila app, build insider e **instalador** por separado—, avisa con enlace al changelog y nunca instala nada por su cuenta.

## Cómo se actualiza cuando toque

1. Descarga el instalador en obsidian.md/download (Windows: `Obsidian-1.14.4.exe`).
2. Cierra todas las ventanas de Obsidian.
3. Ejecuta el instalador **encima** de la instalación actual, en la misma carpeta. No hay que desinstalar nada.
4. Al reabrir, tu "Versión del instalador" debe coincidir con la de la app.

No toca tus notas, plugins ni ajustes — solo reemplaza la app (`Obsidian.exe` y su Electron).
[Timestamp: 2026/10/14 12:08:46]

**user**: me lo puedes hacer tu?
[Timestamp: 2026/10/14 12:11:31]

**ai**: En parte sí, en parte no — te explico dónde está la frontera real, y ya estoy descargando el archivo.

**Lo que sí puedo hacer (y estoy haciendo ahora):** descargar el instalador oficial `Obsidian-1.14.4.exe` (326 MB) en tu carpeta de Descargas y verificar su **SHA256** contra el que publica Obsidian en GitHub, para que sepas que llegó íntegro y sin manipular. Va en curso.

**Lo que no puedo hacer, y no es por pereza:**

1. **El instalador exige que Obsidian esté cerrado.** Yo estoy corriendo *dentro* de Obsidian (este chat es el plugin Copilot). Si cierro la app para instalar, mato la sesión a media faena — mi propia ejecución se apaga y no puedo terminarla ni verificar el resultado. Es una regla dura de la sesión, no una preferencia mía.
2. Aunque lo lanzara sin cerrar la app, Windows no puede reemplazar `Obsidian.exe` mientras está en uso: el instalador fallaría o dejaría archivos a reemplazar al reiniciar, y peor, te quedarías con una instalación mezclada (Electron viejo + archivos nuevos), que es justo el escenario raro que queremos evitar.
3. Y aunque saliera bien, el cambio no surtiría efecto hasta reiniciar Obsidian. O sea: el último paso, el doble clic, siempre acaba en tus manos.

**Segundo paso, cuando la descarga termine:** te dejo la ruta exacta y, si quieres, abro el Explorador con el archivo ya seleccionado para que solo sean dos gestos: cerrar Obsidian → doble clic → listo (reinstala encima, sin desinstalar nada, y no toca notas, plugins ni ajustes).

Te aviso en cuanto baje y esté verificado el hash.
[Timestamp: 2026/10/14 12:11:31]

**user**: ya lo instalé, se sobreescribió por encima del antiguo o tengo 2 obsidians?
[Timestamp: 2026/10/14 12:14:58]

**ai**: **Sobrescrito. Tienes una sola instalación**, y además es exactamente el archivo que descargué. Verificado a fondo:

## Evidencias

| Comprobación | Resultado |
|---|---|
| Ejecutables de Obsidian en el sistema | **1** → `%LOCALAPPDATA%\Programs\Obsidian\Obsidian.exe`, ahora **v1.14.4** (antes 1.13.4) |
| Registro de desinstalación | **1 sola entrada** (HKCU, ID `bd400747-…`, versión 1.14.4) apuntando a esa carpeta |
| Accesos directos | 1 en Menú Inicio + 1 en Escritorio, **ambos al mismo ejecutable** |
| Búsqueda en AppData, Program Files, Program Files (x86), Escritorio, Descargas | ningún segundo `Obsidian.exe` |
| Proceso en ejecución | reiniciado hoy a las 12:14:27, lanzando desde esa misma ruta |

El detalle que lo confirma del todo: **todos** los archivos de la app llevan la fecha de compilación del instalador nuevo (`02/10/2026 18:00:34`), incluido `resources\obsidian.asar`, y `Obsidian.exe` pasó de 225,5 MB a 228 MB. No quedó nada del instalador viejo al lado; fue reemplazo, no convivencia.

## Por qué no puede duplicarse

El instalador de Windows de Obsidian es *por usuario* y siempre instala en `AppData\Local\Programs\Obsidian`, con un identificador fijo de desinstalación. Al ejecutarlo otra vez, el mismo registro apunta al mismo directorio y simplemente reemplaza binarios, atajos y el desinstalador. Es por diseño idempotente: reinstalar 50 veces sigue dejando una sola copia.

## Comprobación de integridad

El archivo que instalaste es el que bajé yo: `Downloads\Obsidian-1.14.4.exe`, 325,5 MB, y su SHA256 es

```
28662520368d5956df7798076b8370ac730164a8863dcd4f678ced53f63faa00
```

**idéntico** al que publica Obsidian en el release de GitHub. O sea: llegó íntegro, sin corrupción ni manipulación, y tu Electron ahora es 43.7.5 (el que pedía 1.14.4).

## Cómo confirmarlo tú en 10 segundos

- **Ajustes → General**: debe decir `Versión actual: 1.14.4` y `Versión del instalador: 1.14.4` (las dos iguales por fin), y el aviso de "instalador nuevo disponible" debe haber desaparecido.
- **Ctrl+P** → busca "Abrir archivo de fuera del vault…". Esa función exigía el instalador nuevo; si aparece, la actualización hizo su trabajo de verdad (el síntoma silencioso del que hablábamos ya no aplica).

Te queda el `.exe` de 325 MB en Descargas ocupando espacio. Si quieres, te lo borro (a la papelera, reversible) — dime y lo hago.
[Timestamp: 2026/10/14 12:14:58]