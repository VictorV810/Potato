---
epoch: 1790243824036
mode: agent
backendId: opencode
sessionId: "ses_f2d2770e2ffeP2xC2EnjO37Uca"
agentLabel: "Comic Sans desaparece al usar negrita"
usage: '{"usedTokens":27640,"contextWindow":200000,"updatedAt":1790244091312}'
tags:
  - copilot-conversation
---

**user**: porque se  me quita la fuente de comic sans cuando escribo en negrita?
[Timestamp: 2026/09/24 11:57:04]

**ai**: Buena pregunta. Déjame mirar la configuración de tu vault para ver cómo está aplicada la fuente.

Ya veo el problema. Déjame confirmar dónde está la regla exacta del tema:

Encontrado. El responsable es el tema **Blue Topaz**, no tu configuración.

## Por qué pasa

Tu fuente está bien puesta: en `Ajustes → Apariencia → Fuente de texto` tienes `Comic Sans MS`, y el tema la respeta para el texto normal. El problema es que **Blue Topaz define su propia fuente para la negrita** y la aplica con `!important`, que se salta cualquier otra configuración:

```css
/* theme.css, línea 5426 */
--font-family-strong: Bookerly, 'Inter', "Segoe UI", "LXGW WenKai Screen", ...;
```

Y luego la fuerza sobre todo texto en negrita:

```css
/* líneas 13857-13862 */
span.cm-strong, :not(font)>strong {
  font-family: var(--font-family-strong) !important;
}
```

Nota que el `!important` es clave: aunque tu fuente de texto sea Comic Sans, la negrita del tema gana por prioridad CSS. Fíjate también que la lista del tema no incluye Comic Sans, así que cae a "Inter"/"Segoe UI".

## Cómo arreglarlo

**Opción 1 (recomendada) — Desde Style Settings** (ya lo tienes instalado):
1. `Ajustes → Style Settings → Blue Topaz` → apartado de fuentes.
2. Busca **"Bold text"** (Fuente de texto en negrita).
3. Cambia el valor a: `Comic Sans MS`
4. Listo, sin tocar código.

**Opción 2 — Snippet CSS**: crear un archivo en `.obsidian/snippets/` con:

```css
span.cm-strong,
:not(font)>strong,
.markdown-rendered strong {
  font-family: var(--font-text) !important;
}
```

y activarlo en `Ajustes → Apariencia → Snippets de CSS`.

¿Quieres que te lo deje arreglado por la opción 2 (un snippet ya creado y activado), o prefieres hacerlo tú desde Style Settings?
[Timestamp: 2026/09/24 11:57:04]

**user**: hazlo tú por mi porfavor, ahora estoy medio ocupado
[Timestamp: 2026/09/24 12:00:17]

**ai**: Voy a hacerlo. Primero reviso en qué bloque define el tema la variable de la negrita, para que el snippet la pise con seguridad:Es el bloque `body { ... }` del tema (línea 5377). Como los snippets se cargan después del tema, basta con que mi snippet redeclare la variable `--font-family-strong` para que la negrita use tu fuente de texto (Comic Sans). Creo el snippet y lo activo:Hecho. Te he dejado:

1. **Snippet creado**: `.obsidian/snippets/font-bold-comic-sans.css` — redeclara la variable de negrita de Blue Topaz para que use tu fuente de texto (`Comic Sans MS`).
2. **Activado** en `Ajustes → Apariencia → Snippets de CSS`.

Como he tocado la configuración con Obsidian abierto, puede que no se aplique al instante: si al escribir en negrita sigue sin verse Comic Sans, entra a *Ajustes → Apariencia → Snippets de CSS* y desactiva/reactiva el snippet `font-bold-comic-sans` (o reinicia Obsidian). A partir de ahí la negrita usará tu fuente de texto, y si algún día cambias la fuente en ajustes, la negrita la seguirá automáticamente.
[Timestamp: 2026/09/24 12:00:17]