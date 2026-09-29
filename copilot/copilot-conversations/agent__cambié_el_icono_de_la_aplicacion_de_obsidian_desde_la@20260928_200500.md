---
epoch: 1790618700000
mode: agent
backendId: opencode
sessionId: "ses_f16cfd9abffe4QPwiAbJfORlxs"
agentLabel: "Icono personalizado de Obsidian en barra de tareas"
lastAccessedAt: 1790618977471
usage: '{"usedTokens":7959,"contextWindow":200000,"updatedAt":1790618738246}'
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