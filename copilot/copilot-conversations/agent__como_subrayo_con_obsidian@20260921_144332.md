---
epoch: 1789994612581
mode: agent
backendId: opencode
sessionId: "ses_f3c020742ffe572dtmt09aM8Oy"
agentLabel: "Cómo subrayar en Obsidian"
usage: '{"usedTokens":9919,"contextWindow":200000,"updatedAt":1789994641149}'
tags:
  - copilot-conversation
---

**user**: como subrayo con obsidian
[Timestamp: 2026/09/21 14:43:32]

**ai**: 

En Obsidian puedes "subrayar" o resaltar texto de varias formas, según lo que quieras:

## Resaltar (marcar con color, tipo subrayador)

Usa doble signo igual (`==`) alrededor del texto:

```
==texto a resaltar==
```

Se ve así: **==texto a resaltar==** (amarillo por defecto). El atajo de teclado por defecto es **Ctrl/Cmd + Shift + H**.

## Subrayar (línea debajo del texto, como subrayado clásico)

Markdown puro no tiene subrayado, pero Obsidian acepta HTML, así que puedes usar:

```
<u>texto subrayado</u>
```

Funciona en la vista de lectura. También puedes combinar:

```
==resaltado==, <u>subrayado</u>, **negrita**, *cursiva*
```

## Alternativas

- **CSS snippet**: si quieres un subrayado nativo, crea un archivo `.css` en `Ajustes → Apariencia → CSS snippets` con algo como:

```css
u { text-decoration: underline; }
```

Pero como `<u>` ya funciona por defecto, normalmente no hace falta.

- **Combinar todo** en tu nota, por ejemplo en [[Plató]]:

```
El món intel·ligible conté les ==idees== (eternes, perfectes i immutables).
```

Un truco: puedes seleccionar el texto y usar las opciones del menú de edición (o los atajos) para aplicar el formato sin escribir los símbolos a mano.
[Timestamp: 2026/09/21 14:43:32]