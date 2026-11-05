---
epoch: 1793893541609
mode: agent
backendId: opencode
sessionId: "ses_e539d1292ffeghlRQ2YqlruR82"
tags:
  - copilot-conversation
topic: "Evitar apertura automática de HOME al iniciar"
usage: '{"usedTokens":10179,"contextWindow":200000,"updatedAt":1793893574943}'
---

**user**: puedes hacer que no se me abra home nada mas abrir la aplicación?
[Timestamp: 2026/11/05 16:45:41]

**ai**: Sí. Lo que te abría HOME.md nada más entrar no era Obsidian, sino el plugin **Homepage**, que tenía marcada la opción *Open on startup* apuntando a `HOME.md`.

Ya lo desactivé en `.obsidian/plugins/homepage/data.json`:

```json
"value": "HOME.md",
"kind": "File",
"openOnStartup": false,   ← antes true
"openMode": "Replace all open notes",
```

**Importante:** si Obsidian está abierto ahora mismo, puede sobrescribir ese archivo al cerrarse. Haz `Ctrl+P` → *Reload app without saving* (o cierra y abre Obsidian) para que lea la nueva configuración.

Dos detalles más:

1. El plugin sigue activo y puedes seguir abriendo HOME.md manualmente con su comando (*Homepage: Open homepage*), solo ya no se dispara sola al arrancar.
2. Aun así, HOME.md es la **última pestaña activa** que quedó guardada en `.obsidian/workspace.json`, así que Obsidian la restaurará como parte de tu sesión anterior hasta que cierres esa pestaña y dejes otra nota abierta antes de salir. Si quieres que al arrancar no haya ninguna nota, deja una nota distinta (o el panel de archivos) como pestaña activa.

Si prefieres desactivar el plugin del todo, dímelo y lo quito de `community-plugins.json`.
[Timestamp: 2026/11/05 16:45:41]