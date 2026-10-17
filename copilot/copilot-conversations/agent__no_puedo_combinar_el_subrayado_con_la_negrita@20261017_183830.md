---
epoch: 1792255110716
mode: agent
backendId: opencode
sessionId: "ses_eb54582c9ffevsuAOm9p1K0aV5"
tags:
  - copilot-conversation
agentLabel: "Combinar subrayado y negrita en Notion"
usage: '{"usedTokens":17000,"contextWindow":200000,"updatedAt":1792255741144}'
---

**user**: no puedo combinar el subrayado con la negrita?
[Timestamp: 2026/10/17 18:38:30]

**ai**: ¡Sí se puede! El truco está en **el orden**: el markdown (`**`) va **fuera** de las etiquetas HTML, y el subrayado (`<u>`) dentro.

✅ Funciona:

```markdown
**<u>modalidad</u>**
```

❌ No funciona:

```markdown
<u>**modalidad**</u>
```

Obsidian **no procesa markdown dentro de etiquetas HTML**, por eso la segunda forma se ve literal, con los asteriscos visibles.

En tu nota [[2. La tipología textual]] ya lo tienes bien hecho en la línea 3: `**Según la <u>modalidad</u>:**` — los `**` envuelven todo, así que en modo lectura se ve **negrita + subrayado** a la vez. Solo ten en cuenta que en vista de edición (Live Preview) mientras estás sobre esa línea verás el código fuente; al salir de la línea o en modo lectura se renderiza correctamente.

Si algún día quieres subrayado "puro" sin HTML, también se puede lograr con un snippet CSS que convierta el resaltado (`==texto==`) en subrayado, pero para tu caso `<u>` dentro de `**` es la solución más directa.
[Timestamp: 2026/10/17 18:38:30]

**user**: pero no funciona, no apacere en negrita, puedes hacerlo tu?
[Timestamp: 2026/10/17 18:46:41]

**ai**: Tienes razón, perdón — el problema es que el parser de Obsidian **no procesa `**` cuando hay etiquetas HTML en medio**. La solución es usar HTML también para la negrita:Listo, he editado la línea en [[2. La tipología textual]]. Ahora dice:

```html
<b>Según la <u>modalidad</u>:</b> narración, descripción...
```

**¿Por qué fallaba antes?** Obsidian deja de interpretar `**` como negrita en cuanto aparece una etiqueta HTML (`<u>`) en medio del texto. Al envolverlo todo en `<b>...</b>` en lugar de `**...**`, la negrita sí se aplica, y `<u>` funciona normalmente anidado dentro.

En modo lectura se verá **Según la <u>modalidad</u>:** con ambas cosas a la vez.

Si en algún momento quieres que el subrayado sea "markdown puro" (sin HTML), no hay sintaxis nativa para subrayado en Obsidian; lo más común es crear un snippet CSS que haga que `==resaltado==` se subraye en vez de resaltarse, pero para tu uso actual con `<b>` + `<u>` vas sobrado.
[Timestamp: 2026/10/17 18:46:41]

**user**: excluye el "Según la"
[Timestamp: 2026/10/17 18:48:33]

**ai**: Hecho. Ahora la línea queda:

```html
- Según la <font color="#ffffff"><b><u>modalidad</u>:</b></font> narración, descripción...
```

"Según la" queda como texto normal, y solo **<u>modalidad</u>:** conserva el color blanco, la negrita y el subrayado.
[Timestamp: 2026/10/17 18:48:33]