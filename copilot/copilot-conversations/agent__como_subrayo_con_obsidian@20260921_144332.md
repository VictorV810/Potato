---
epoch: 1789994612000
mode: agent
backendId: opencode
sessionId: "ses_f3c020742ffe572dtmt09aM8Oy"
agentLabel: "Cómo subrayar en Obsidian"
lastAccessedAt: 1790176588113
usage: '{"usedTokens":17052,"contextWindow":200000,"updatedAt":1790080145289}'
tags:
  - copilot-conversation
---

**user**: como subrayo con obsidian
[Timestamp: 2026/09/21 14:43:32]

**ai**: En Obsidian puedes "subrayar" o resaltar texto de varias formas, según lo que quieras:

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

- **Combinar todo** en tu nota, por ejemplo en [[3. Plató]]:

```
El món intel·ligible conté les ==idees== (eternes, perfectes i immutables).
```

Un truco: puedes seleccionar el texto y usar las opciones del menú de edición (o los atajos) para aplicar el formato sin escribir los símbolos a mano.
[Timestamp: 2026/09/21 14:43:32]

**user**: hay plugins? no solo quiero subrayar, sino poner negritas facilmente (al poner "*" me sale automaticamente para poner en cursiva, pero no en negrita que es "**a**"
[Timestamp: 2026/09/22 14:28:05]

**ai**: Sí, hay plugins para esto, pero primero una aclaración: **no necesitas plugins para las funciones básicas** — lo que pasa es que estás usando la forma "incómoda".

## Sin plugins (núcleo de Obsidian)

- **Selecciona el texto y pulsa Ctrl+B** (negrita) o **Ctrl+I** (cursiva). Obsidian envuelve la selección automáticamente con `**...**` o `*...*`. Esto funciona siempre, con y sin selección (si no hay selección, crea los marcadores y deja el cursor dentro).
- Revisa que tengas activado **Ajustes → Editor → "Auto pair Markdown syntax"**. Con eso, al escribir `**` también debería auto-parearse igual que `*`. Si no lo hace, es un comportamiento conocido de la versión actual.
- También puedes cambiar el atajo en **Ajustes → Atajos** (busca "Toggle bold" / "Negrita").

## Plugins recomendados

| Plugin | Para qué sirve |
| --- | --- |
| **Editing Toolbar** (de Cuman) | Barra de herramientas tipo Word arriba del editor: botones de **Negrita**, *Cursiva*, <u>Subrayado</u>, `==Resaltado==`, colores, etc. Justo lo que pides: un clic y ya. |
| **Easy Typing** (de Yaozhuwa) | Lo más parecido a lo que describes: su motor de reglas te permite escribir `*` o `**` sobre texto seleccionado y convertirlo en cursiva/negrita, auto-parear símbolos, saltar fuera de los pares con Tab, etc. |
| **Format Hotkeys** | Mejora los atajos Ctrl+B / Ctrl+I: funcionan a través de líneas de listas y dejan el cursor dentro del marcado recién creado si no hay selección. |

## Cómo instalarlos

1. **Ajustes → Plugins de la comunidad → Activar plugins de la comunidad** (si no lo has hecho).
2. **Examinar (Browse)** → busca "Editing Toolbar" o "Easy Typing".
3. **Instalar → Activar**. En el caso de **Editing Toolbar**, aparecerá la barra arriba del editor; puedes personalizarla en sus ajustes.

Mi recomendación para tu caso: con **Ctrl+B** + **Editing Toolbar** tienes cubierto el 95% sin fricción. **Easy Typing** añade regalos extra (auto-espaciado, salto con Tab), pero puede requerir un ratito de ajuste en la configuración.

¿Quieres que te explique cómo configurar alguna de las reglas de Easy Typing, o prefieres que te cuente cómo personalizar la barra del Editing Toolbar?
[Timestamp: 2026/09/22 14:28:05]