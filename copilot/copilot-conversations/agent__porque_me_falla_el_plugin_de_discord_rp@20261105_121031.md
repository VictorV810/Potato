---
epoch: 1793877031346
mode: agent
backendId: opencode
sessionId: "ses_e5498f17bffel7nZ0F89EJR0NG"
tags:
  - copilot-conversation
topic: "Discord RP: per què falla el plugin"
usage: '{"usedTokens":51914,"contextWindow":200000,"updatedAt":1793877199986}'
---

**user**: porque me falla el plugin de discord rp?
[Timestamp: 2026/11/05 12:10:31]

**ai**: He revisado la configuración del vault. El problema no es un error del plugin, es que **está instalado pero desactivado**.

## Lo que hay en tu vault

| Cosa | Estado |
|---|---|
| Carpeta `.obsidian/plugins/obsidian-discordrpc/` | ✅ Existe (`main.js`, `manifest.json`, `data.json`) |
| Versión | `1.5.1` (la última del autor original, de 2022) |
| Ajustes guardados | ✅ `connectOnStart: true`, nombre personalizado "estudiandooooooooooooo", mostrar nombre de archivo |
| Listado en `.obsidian/community-plugins.json` | ❌ **No aparece** |

Ese último punto es la clave: `community-plugins.json` es la lista de plugins *habilitados*. Como `obsidian-discordrpc` no está ahí, Obsidian nunca lo carga, así que no hay presencia en Discord por mucho que la config esté guardada.

## Solución (30 segundos)

1. `Ajustes → Plugins de la comunidad`.
2. Busca **Discord Rich Presence** y activa el interruptor.
3. Reinicia Obsidian (o usa el comando `Reconnect to Discord` desde la paleta).
4. Asegúrate de que **Discord de escritorio esté abierto** (la versión web no expone el IPC).

## Si al activarlo sigue sin funcionar

El plugin original de Luke Leppan está **abandonado desde 2022** y Discord ha cambiado cosas del protocolo RPC desde entonces; es la causa habitual de que "conecte" pero no muestre nada. Desde 2026 hay un fork mantenido:

- **Obsidian-Presence** (Jannik) — versión 1.4.1 de agosto 2026, requiere Obsidian ≥ 1.4.0, solo escritorio, con botón de reconexión, estado de conexión en vivo y soporte de `.canvas`. Es el reemplazo recomendado.

Otras comprobaciones rápidas si ya lo tenías activado antes:

- Discord → `Ajustes → Privacidad de actividad` → **compartir actividad detectada** activado.
- Discord y Obsidian con el **mismo nivel de permisos** en Windows (si Discord corre como administrador y Obsidian no, el named pipe no conecta).
- Si Obsidian es la versión de Microsoft Store (sandbox), no puede acceder al pipe IPC de Discord → usa el instalador normal.
- Cierra otras apps con Rich Presence (VS Code, Spotify) que puedan estar ocupando la conexión.

Nota: la nota que adjuntaste ([[Català/T3/Tipus de Verbs]]) no tiene relación con esto, y en el resto del vault no hay notas sobre el plugin. ¿Quieres que te añada el plugin a la lista de habilitados directamente en `community-plugins.json`, o prefieres hacerlo desde la interfaz?
[Timestamp: 2026/11/05 12:10:31]

**user**: no me deja activarlo, que es otra cosa
[Timestamp: 2026/11/05 12:11:30]

**ai**: Revisé el historial de git del vault y ahí está la prueba de lo que pasa realmente. No es que el interruptor esté bloqueado: **Obsidian lo carga, falla, y lo expulsa de la lista otra vez**.

## La prueba

`HEAD` (último backup) tiene el plugin habilitado:

```json
"obsidian-git",
"obsidian-discordrpc",   ← estaba aquí
"obsidian-style-settings",
```

Y el archivo actual en disco ya no lo tiene. Diff:

```
-  "obsidian-discordrpc",
```

Ese patrón es la firma de Obsidian: al activar un plugin lo añade a `community-plugins.json`, ejecuta su `onload()`, y si algo lanza una excepción muestra *"Failed to load plugin obsidian-discordrpc"*, lo desactiva y reescribe el archivo sin él. Por eso al volver a mirar sigue apagado y parece que "no te deja".

## El bug concreto en el código

En `main.js` (versión 1.5.1, compilada en 2022) el `onload` hace esto justo después de conectar con Discord:

```js
activeLeaf_1 = this.app.workspace.activeLeaf;
files.forEach(function (file) {
    if (file.basename === activeLeaf_1.getDisplayText()) {   // ← sin comprobar null
```

Si en ese momento no hay una hoja activa (arranque sin nota abierta, workspace aún montándose, o los cambios de `activeLeaf` en Obsidian moderno), `activeLeaf` es `null` → `TypeError: Cannot read properties of null (reading 'getDisplayText')` → `onload` rechaza → Obsidian lo desactiva.

A eso se suma que el build usa la librería `discord-rpc` de 2022 y el protocolo IPC de Discord ha cambiado desde entonces.

**Confirmación en 5 segundos:** `Ctrl+Shift+I` → pestaña Console → intenta activarlo. Vas a ver `Plugin failure: obsidian-discordrpc` con el stack trace exacto.

## Qué hacer

**Recomendado:** el plugin original está abandonado desde 2022. Instala el fork mantenido, que sí está en la lista de la comunidad y maneja estos casos:

1. `Ajustes → Plugins de la comunidad → Examinar`.
2. Busca **Discord RPC** (autor Jannik, v1.4.1, agosto 2026).
3. Instalar → Activar. Estado de conexión en vivo y botón de reconexión incluidos.

**Plan B:** puedo parchear tu `main.js` local con el guard de `activeLeaf` (`if (activeLeaf_1 && ...)`) y también el `onunload`, para que el 1.5.1 deje de reventar. Es un parche de una línea y no toca tu `data.json`, pero sigue siendo código de 2022 sin mantenimiento.

¿Quieres que aplique el parche al `main.js` antiguo, o prefieres que te deje los pasos para instalar el fork mantenido?
[Timestamp: 2026/11/05 12:11:30]