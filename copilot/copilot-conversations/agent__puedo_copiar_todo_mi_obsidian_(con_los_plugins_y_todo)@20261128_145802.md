---
epoch: 1795874282228
mode: agent
backendId: opencode
sessionId: "ses_ddd8db344ffeSxzTMcTYgY7z2Z"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Trasladar Obsidian con plugins"
usage: '{"usedTokens":52255,"contextWindow":200000,"updatedAt":1795874920668}'
---

**user**: puedo copiar todo mi obsidian (con los plugins y todo) y pasarlo a otro dispositivo?
<!-- copilot-message {"notes":["Història d'Espanya/1.- La Restauració Borbònica (1875-1931).md"]} -->
[Timestamp: 2026/11/28 14:58:02]

**ai**: Sí, se puede. Obsidian guarda **todo el vault** —notas, adjuntos, plugins, temas, ajustes y atajos— en una sola carpeta; lo que no se copia es la **aplicación** en sí, que tendrás que instalar en el otro dispositivo.

En tu vault, por ejemplo, está todo en la carpeta oculta `.obsidian` (plugins como Dataview, Excalidraw, Copilot, Obsidian Git…, temas, snippets y `workspace.json`). No he encontrado ninguna nota tuya que hable de esto, así que me baso en la documentación oficial.

**Para hacer una copia puntual:**

1. Cierra Obsidian para que termine de escribir los archivos.
2. Copia la carpeta entera del vault, asegurándote de incluir la subcarpeta oculta `.obsidian` (en macOS/Linux es fácil que se quede fuera). Si quieres conservar el historial de Git, incluye también `.git`.
3. Pásala por USB, zip, OneDrive, etc.
4. Instala Obsidian en el otro dispositivo y elige **Abrir carpeta como vault** (en móvil, importa la carpeta/zip desde la app de archivos).

**Puntos a revisar después de copiar:**

- En tu configuración hay rutas de Windows: `.obsidian/plugins/copilot/data.json` apunta a `C:\Users\Qingyi Lin\.obsidian-copilot\opencode\...exe`. En otro sistema (macOS, Linux o móvil) habrá que reinstalar/reconfigurar esa parte; el binario de OpenCode no es portable entre sistemas operativos.
- **Obsidian Git**: llevará el script `obsidian_askpass.sh` y la configuración, pero las credenciales/remoto conviene volver a configurarlos. **Templater** con scripts de terminal también puede depender de software instalado en el dispositivo.
- En móvil algunos plugins de escritorio no funcionarán o tendrán opciones limitadas; si usas un perfil de configuración alternativo (`.obsidian-mobile`), copia también esa carpeta.

**Si lo que quieres es seguir sincronizando:** usa [Obsidian Sync](https://help.obsidian.md/sync-notes) y activa en **Ajustes → Sync → Vault configuration sync** todas las opciones, en especial las listas de plugins comunitarios (no vienen activadas por defecto). Ten en cuenta que Sync no sincroniza los ajustes propios de Sync de cada dispositivo ni la carpeta `.git`. Con OneDrive/Dropbox/iCloud también funciona, pero conviene no tener Obsidian abierto escribiendo en dos dispositivos a la vez para evitar conflictos.
<!-- copilot-message {"tools":["obsidian-copilot_miyo_search (other)","websearch (other)","glob (search)","webfetch (fetch)","grep (search): .obsidian"]} -->
[Timestamp: 2026/11/28 14:58:02]

**user**: osea deberia instalar obsidian y pasar solo la carpeta de mi vault?
[Timestamp: 2026/11/28 15:00:20]

**ai**: Sí, exactamente: **instalas Obsidian en el otro dispositivo y pasas solo la carpeta de tu vault** (`Ralsei Vault ^^`). No hay que copiar la instalación del programa ni la configuración global de Obsidian.

La única condición importante es que la carpeta se copie **completa**, incluida la subcarpeta oculta `.obsidian` que hay dentro: ahí están los plugins, sus ajustes, el tema, los snippets y los atajos. Si la copias sin esa carpeta, te llegarán las notas pero sin plugins ni personalización.

Resumen en tres pasos:

1. Instalar Obsidian en el dispositivo nuevo.
2. Copiar la carpeta `Ralsei Vault ^^` entera (con `.obsidian` dentro; y `.git` si quieres el historial). Mejor con Obsidian cerrado.
3. En Obsidian: **Abrir carpeta como vault** y seleccionar esa carpeta.

Lo único que probablemente tendrás que retocar después es lo que depende de este ordenador: la ruta de Windows en `.obsidian/plugins/copilot/data.json` y las credenciales de Obsidian Git. Y en móvil, algunos plugins pueden no estar disponibles.
[Timestamp: 2026/11/28 15:00:20]

**user**: y git tiene la vault en la nube?
[Timestamp: 2026/11/28 15:06:16]

**ai**: Sí. Tu vault tiene configurado un remoto de Git en GitHub: `https://github.com/VictorV810/Potato.git`, rama `main`. No es Obsidian Sync, es el plugin **Obsidian Git** el que lo sube.

Lo que he visto en tu configuración:

- **Auto commit-and-sync cada 15 min**, con push activado (`autoSaveInterval: 15`, `disablePush: false`) y **pull cada 15 min**. O sea que, con Obsidian abierto, los cambios se commitean y se suben a GitHub solos.
- Ahora mismo **no hay commits pendientes de subir** (`origin/main` está al día).
- Sí se sube la configuración: de 226 archivos versionados, 63 están dentro de `.obsidian` (plugins, temas, ajustes, workspace). No tienes `.gitignore`, así que prácticamente todo se versiona; conviene revisar que no haya tokens o claves en los `data.json`.
- **Hay cambios sin commitear en este momento**: `workspace.json`, la nota [[Història d'Espanya/1.- La Restauració Borbònica (1875-1931)]], un `.svg` borrado y una conversación nueva de Copilot. Se subirán en el próximo ciclo de 15 min; si cierras Obsidian antes, puedes forzar el comando **Vault backup** de Obsidian Git.
- Al intentar abrir el repo sin autenticarme, GitHub devuelve 404: parece privado (o ya no existe con ese nombre). Confírmalo en GitHub, porque si fuera público, tus apuntes estarían expuestos.

Para el otro dispositivo, entonces, tienes dos opciones: **clonar el repo** (`git clone https://github.com/VictorV810/Potato.git`) —necesitarás Git y授权 en GitHub, y luego reconfigurar la ruta de Copilot/OpenCode y las credenciales de Git— o simplemente **copiar la carpeta**, que es más directo e incluye lo que aún no se haya subido.
<!-- copilot-message {"tools":["read (read): .git/config","read (read): .obsidian/plugins/obsidian-git/data.json","read (read): .gitignore","git status -sb; git log -1 --format=\"%h %ad %s\" --date=short; git rev-list --count origin/main..HEAD 2\u003e$null; git ls-files .obsidian | Measure-Object | Select-Object -ExpandProperty Count; git ls-files | Measure-Object | Select-Object -ExpandProperty Count (execute)","websearch (other)","webfetch (fetch)"]} -->
[Timestamp: 2026/11/28 15:06:16]

**user**: quiero decir, puedo pillar el vault desde github y ponerlo en mi otro dispositivo?
[Timestamp: 2026/11/28 15:08:18]

**ai**: Sí, se puede. Puedes **clonar el repo de GitHub en el otro dispositivo y abrir esa carpeta como vault** en Obsidian. El repo contiene las notas, los adjuntos y la carpeta `.obsidian` con los plugins y ajustes.

**En un ordenador:**

1. Instala Git y Obsidian en el dispositivo nuevo.
2. Clona el repo:
   ```bash
   git clone https://github.com/VictorV810/Potato.git "Ralsei Vault ^^"
   ```
   Si el repo es privado (parece que lo es), te pedirá iniciar sesión en GitHub o un token de acceso.
3. En Obsidian: **Abrir carpeta como vault** → selecciona la carpeta clonada.

Como la carpeta ya trae `.git` y `.obsidian`, Obsidian Git quedará instalado y con el auto pull/push cada 15 min. Pero ojo con tres cosas:

- **Haz antes un *Vault backup*** en el dispositivo actual: ahora mismo hay cambios aún no subidos (la nota de historia, `workspace.json`, un `.svg` borrado y una conversación de Copilot). GitHub solo tiene lo que ya fue commiteado.
- **Autor de los commits**: el repo no guarda `user.name`/`user.email` propios; cada dispositivo usa su configuración global de Git. Configúrala en el nuevo (`git config user.name "..."`, `git config user.email "..."`) o en Ajustes → Obsidian Git → Identity.
- **Rutas de Windows**: la configuración de Copilot/OpenCode apunta a `C:\Users\Qingyi Lin\.obsidian-copilot\...`; habrá que reinstalar/reconfigurar eso en el otro dispositivo. Las credenciales de Git también se introducen de nuevo en cada dispositivo.

**Si no quieres instalar Git**, otra opción es entrar en GitHub → *Code* → **Download ZIP**, descomprimir y abrir la carpeta como vault. Funciona para leer/editar las notas y conserva los plugins (`.obsidian` está versionado), pero pierdes el historial y el push automático.

En móvil no se clona directamente desde Obsidian: hay que traer la carpeta con una app de Git (p. ej. Working Copy en iOS) o descomprimir el ZIP y después abrirla como vault.
<!-- copilot-message {"tools":["git ls-remote origin HEAD (execute)"]} -->
[Timestamp: 2026/11/28 15:08:18]