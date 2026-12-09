---
epoch: 1796768305059
mode: agent
backendId: opencode
sessionId: "ses_da84e215fffeVtRMji4ln5iCdQ"
model: '{"baseModelId":"opencode/big-pickle","effort":null}'
tags:
  - copilot-conversation
topic: "Espacios en blanco al exportar PDF"
usage: '{"usedTokens":33183,"contextWindow":200000,"updatedAt":1796768600468}'
---

**user**: cómo puedo hacer espacios en blanco para que al exportar en pdf quede bonito (ya que el index tiene que ocupar una página)
<!-- copilot-message {"notes":["Pneumàtica Tecno/Pneumàtica - Qingyi Lin.md"]} -->
[Timestamp: 2026/12/08 23:18:25]

**ai**: Ya te lo dejé puesto en la nota, pero te explico el porqué y las alternativas.

## El problema de las líneas en blanco

En Obsidian, darle Enter varias veces no crea espacio: el render colapsa los saltos y en el PDF no queda nada (te pasó ya el otro día con Pagewise). Para que el índice ocupe una página entera hay que usar un **salto de página real**, no espacio vacío.

## Lo que puse en [[Pneumàtica - Qingyi Lin]]

Justo después del punto 6 del índice:

```html
<div style="break-after: page; page-break-after: always;"></div>
```

Es HTML con estilo en línea, así que funciona sin snippet ni configuración. En pantalla no se ve nada (es un div vacío: el salto solo existe al imprimir), pero al exportar, todo lo que viene después empieza en una página nueva, y el índice queda solo en la página 1.

## Cómo comprobarlo

Exportá con **Better Export PDF** (no con el export nativo, para que no interfiera el espaciado que mete Pagewise en la vista de lectura). Ahí movés el control de páginas y tenés que ver:

- página 1 → título + índice
- página 2 → "1. Obrir i tancar la porta amb 4 botons"

Si por lo que sea no corta, avisame tu versión del plugin y lo paso a la variante con snippet CSS (`.break-page` + activar "custom CSS" en el plugin).

## Para que el índice se vea bonito

- **Márgenes:** los tenés en 10 mm, muy pegados al borde. Para un dossier, 18–20 mm se ve mucho mejor.
- **Título:** ahora "Índex" es un `###` (igual que los títulos de sección). Si querés que destaque en su página, ponelo como `# Índex`.
- **Aire entre entradas:** unas líneas en blanco entre los 6 puntos sí funcionan aquí, porque cada línea separada por un salto simple se convierte en un párrafo nuevo; quedan con más respiro sin romper nada.
- **Cortes entre apartados:** si querés cada circuito en su propia hoja, el mismo `div` sirve: lo pegás antes de cada `###`.

¿Querés que además convierta los 6 puntos del índice en enlaces a sus apartados (`[[#1. Obrir i tancar...]]`), para que en el PDF se pueda hacer clic?
<!-- copilot-message {"tools":["read (read): Pneumàtica Tecno/Pneumàtica - Qingyi Lin.md","Get-ChildItem -Force \".obsidian\" | Select-Object Name; Write-Output \"---snippets---\"; if (Test-Path \".obsidian\\snippets\") { Get-ChildItem \".obsidian\\snippets\" | Select-Object Name } else { \"no snippets folder\" }; Write-Output \"---appearance---\"; if (Test-Path \".obsidian\\appearance.json\") { Get-Content \".obsidian\\appearance.json\" -Raw } (execute)","grep (search)","read (read): copilot/copilot-conversations/agent__como_hago_que_se_vean_las_paginas_en_este_documento,@20261203_170156.md","$js = Get-Content \".obsidian\\plugins\\better-export-pdf\\main.js\" -Raw Write-Output \"size: $($js.Length)\" Write-Output \"=== break matches ===\" [regex]::Matches($js, '[^\"''`]{0,60}(page-break|pageBreak|break-before|break-after|break-inside)[^\"''`]{0,60}') | ForEach-Object { $_.Value } | Sort-Object -Unique | Select-Object -First 30 Write-Output \"=== data.json ===\" if (Test-Path \".obsidian\\plugins\\better-export-pdf\\data.json\") { Get-Content \".obsidian\\plugins\\better-export-pdf\\data.json\" -Raw } else { \"no data.json\" } (execute)","edit (edit): Pneumàtica Tecno/Pneumàtica - Qingyi Lin.md"]} -->
[Timestamp: 2026/12/08 23:18:25]

**user**: puedes hacer que en cada apartado haya saltos de pagina? que ho hayan 2 apartados juntos
<!-- copilot-message {"notes":["Pneumàtica Tecno/Pneumàtica - Qingyi Lin.md"]} -->
[Timestamp: 2026/12/08 23:22:34]

**ai**: Hecho. Ahora hay un salto antes de cada apartado, así que ninguno comparte página:

- Índex → página 1
- 1. Obrir i tancar amb 4 botons → página 2
- 2. ... amb 2 botons → página 3
- 3. Sistema d'emergència → página 4
- 4. Circuit A+ B+ B- A- → página 5
- 5. Circuit A+ B+ C+ B- C- A- → página 6
- 6. Circuit A+ B+ A- B- → página 7

Cada corte está puesto así, justo encima del título del apartado:

```html
<!-- salt de pàgina -->
<div style="break-after: page; page-break-after: always;"></div>
```

Lo dejé en el archivo, no tienes que tocar nada más.

## Dos cosas a tener en cuenta

- **Los números de página son orientativos.** Si un apartado ocupa más de una hoja (el 4, el 5 y el 6 llevan varios diagramas y probablemente sí), el siguiente empieza igualmente en hoja nueva, pero las páginas se desplazan. No se generan hojas en blanco de más: un salto al principio de una página se ignora.
- **Los apartados cortos van a quedar con mucho aire debajo.** Es el precio de que cada uno empiece en hoja propia. Si el 2 o el 3 te quedan muy vacíos, dímelo y te los dejo compartiendo página, o te añado un poco de contenido/espaciado para que no se vea tan desierto.

## Cómo lo compruebas

Exporta con **Better Export PDF** y mira la vista previa de páginas: deberías ver cada título al inicio de una hoja. Si algún corte no se respeta (depende de la versión del plugin), avísame y lo cambio a la variante con snippet CSS.

Si te molesta tener seis bloques de HTML en el texto, la alternativa limpia es un snippet que haga que **todos** los `###` empiecen en página nueva:

```css
@media print { h3 { break-before: page; } }
```

Pero eso afectaría a cualquier nota que exportes, y en Better Export PDF habría que activar la opción de CSS personalizado. Con los divs el efecto queda solo en este documento, que es lo que tienes ahora.
<!-- copilot-message {"tools":["read (read): Pneumàtica Tecno/Pneumàtica - Qingyi Lin.md","edit (edit): Pneumàtica Tecno/Pneumàtica - Qingyi Lin.md","grep (search): Pneumàtica Tecno/Pneumàtica - Qingyi Lin.md"]} -->
[Timestamp: 2026/12/08 23:22:34]