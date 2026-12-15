---
epoch: 1797341341182
mode: agent
backendId: opencode
sessionId: "ses_d86395525ffeqsSYpYVLofLLQI"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Escribir * sin cursiva"
usage: '{"usedTokens":15685,"contextWindow":200000,"updatedAt":1797341366361}'
---

**user**: como pongo * sin que se ponga en cursiva
<!-- copilot-message {"notes":["Català/T4/Tema 4- L'oració composta. Ordre de pronoms febles. Combinació de pronoms CD i CI.md"]} -->
[Timestamp: 2026/12/15 14:29:01]

**ai**: En Obsidian (Markdown), tienes tres formas de escribir un `*` literal:

**1. Escaparlo con contrabarra (la más habitual)**
```
A\*PA        →  A*PA
\*Frase incorrecta\*  →  *Frase incorrecta*
```
Escribe `\*` y Obsidian lo muestra como `*` sin aplicar cursiva. Funciona también dentro de tablas y callouts.

**2. Ponerlo en código en línea**
```
`*`          →  * (en monoespacio)
```
Útil si solo es un carácter suelto, aunque se verá con tipografía de código.

**3. Entidad HTML**
```
&#42;        →  *
```

Un detalle: la cursiva necesita **dos** asteriscos (apertura y cierre), así que un `*` suelto en medio de una palabra (`a*b`) normalmente ya queda literal. El problema aparece si pones dos, o si el `*` va al principio de línea seguido de espacio (Obsidian lo interpreta como viñeta). Para marcar frases agramaticales en tu apunte de catalán, por ejemplo, usa `\*La oració és incorrecta` —así no se convierte en lista.

Si lo que te molesta es que Obsidian te **añade automáticamente** el segundo asterisco al escribir el primero, desactiva en **Ajustes → Editor → «Auto pair Markdown syntax»**. Después puedes seguir poniendo cursiva/negrita con `Ctrl/Cmd + I` y `Ctrl/Cmd + B`.
<!-- copilot-message {"tools":["read (read): Català/T4/Tema 4- L'oració composta. Ordre de pronoms febles. Combinació de pronoms CD i CI.md","websearch (other)"]} -->
[Timestamp: 2026/12/15 14:29:01]