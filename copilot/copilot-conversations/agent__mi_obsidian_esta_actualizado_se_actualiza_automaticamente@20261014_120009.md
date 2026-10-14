---
epoch: 1791972009122
mode: agent
backendId: opencode
sessionId: "ses_ec625ddffffe9ct3IGCGj57ras"
agentLabel: "Obsidian: actualización automática y versión"
usage: '{"usedTokens":34446,"contextWindow":200000,"updatedAt":1791972111231}'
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