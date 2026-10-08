---
epoch: 1791474258897
mode: agent
backendId: opencode
sessionId: "ses_ee3d1839affe9VqIQo9CAxSX5p"
agentLabel: "Estructura de contenidos 1er trimestre Castellano"
usage: '{"usedTokens":30479,"contextWindow":200000,"updatedAt":1791475396928}'
tags:
  - copilot-conversation
---

**user**: Puedes hacer la siguiente estructura en la carpeta de Castellano? Los subapartados no los hagas porfavor (x.x.)

CONTENIDOS 1R TRIMESTRE

VARIEDAD DISCURSIVA
1. El texto: definición y sus propiedades [p. 43]
1.1. Adecuación (registros y actos)
1.2. Coherencia (reglas)
1.3. Cohesión (procedimientos)
1.4. Corrección (ortografía y otros aspectos)
2. La tipología textual: clasificación y análisis [p.46]
2.1. Según la modalidad
2.1.1.Texto narrativo: definición, elementos (narrador, argumento, personajes, espacio, tiempo, estructura y
formas de expresión (estilos: directo, indirecto e indirecto libre)) [p.95]
2.1.2.Texto descriptivo: definición, tipos, rasgos [p.98]
2.1.3.Texto expositivo [p.125]
2.1.4.Texto argumentativo [p. 126]
2.1.5.Texto instructivo [p.128]
2.1.6.Texto predictivo [p.129]
2.1.7.Texto conversacional: clasificación y lengua oral vs lengua escrita [p.69]
2.2. Según el ámbito de uso
2.2.1.Ámbito literario: texto literario (definición, géneros, rasgos y otros aspectos) [p.234]
2.2.2.Ámbito académico:
2.2.2.1. Texto humanístico (definición, manifestaciones, estructura, rasgos y el ensayo (definición,
estructura y rasgos lingüísticos)) [p. 152 y p.155]
2.2.2.2. Textos científico y técnico (definición, estructura, tipos y rasgos lingüísticos) [p.180]
2.2.3.Ámbito social:
2.2.3.1. Texto periodístico (medios de comunicación, definición, géneros y rasgos lingüísticos) [p.258]
2.2.3.2. Texto publicitario (definición, anuncio (partes) y recursos [p.261]
2.2.4.Ámbito jurídico y administrativo: textos jurídico y administrativo [p.206] (NO PAU)
2.2.5.CONOCIMIENTO LINGÜÍSTICO
1. Los niveles de la lengua: fónico, morfológico, léxico-semántico y sintáctico [p.22]
2. La estructura y formación de las palabras [p.27]
2.1. Constituyentes de las palabras (morfemas: raíz y afijos (clases)) [p.27]
2.2. Procesos de formación de palabras: derivación, composición, parasíntesis y otros (siglas, acrónimos y
acortamientos) [p.28]
2.3. Familia léxica [p.28]
3. Orígenes del léxico castellano [p.51]
3.1. Palabras patrimoniales, cultismos y dobletes [p.51]
3.2. Préstamos (tipos y modos de incorporación) y neologismos [p.52]
NORMA LINGÜÍSTICA
Repaso de: acentuación, puntuación, ortografía, vulgarismos, gentilicios, riqueza y precisión léxica, uso del plural,
verbos, concordancia, interferencias, conectores, locuciones, preposiciones...
LITERATURA
1. Creación literaria
1.1. Temas, tópicos y recursos literarios
3.3. Géneros literarios
3.4. Métrica (NO PAU)
[Timestamp: 2026/10/08 17:44:18]

**ai**: Voy a revisar la nota adjunta y la estructura de la carpeta Castellano.Voy a cargar primero la guía de Markdown de Obsidian y revisar la carpeta.Creo la estructura: una carpeta por sección principal, una nota por apartado (sin subapartados) y un índice.¡Listo! He creado la estructura en la carpeta **Castellano** (dejé intacta tu nota `Sin título.md`, que estaba vacía):

```
Castellano/
├── Contenidos 1R trimestre.md   ← índice con enlaces a todo
├── Variedad discursiva/
│   ├── 1. El texto.md                      (p. 43)
│   └── 2. La tipología textual.md          (p. 46)
├── Conocimiento lingüístico/
│   ├── 1. Los niveles de la lengua.md      (p. 22)
│   ├── 2. La estructura y formación de las palabras.md  (p. 27)
│   └── 3. Orígenes del léxico castellano.md (p. 51)
├── Norma lingüística/
│   └── 1. Repaso de norma lingüística.md
└── Literatura/
    └── 1. Creación literaria.md
```

Detalles:

- **Sin subapartados**, como pediste: no he creado notas para 1.1, 2.1.1, 2.2.2.1, etc. (adecuación/coherencia/cohesión, textos narrativo/descriptivo/…, ámbitos, familias léxicas, temas y tópicos...). Si más adelante quieres alguno, se añade en un momento.
- Las **páginas** las guardé como propiedad `paginas` en cada nota y también en el índice, para que luego puedas ordenar o filtrar con Bases.
- Traté **CONOCIMIENTO LINGÜÍSTICO** como sección principal (venía numerada como 2.2.5, pero va en mayúsculas como las demás y su numeración vuelve a empezar en 1).
- ⚠️ **Duda en Literatura**: "Géneros literarios" (3.3) y "Métrica" (3.4) venían con numeración doble, así que los he dejado fuera por si cuentan como subapartados... pero por el tema y el *(NO PAU)* de Métrica me da la sensación de que son apartados principales con la numeración descuadrada. **¿Los añado como notas?**
- El índice **Contenidos 1R trimestre.md** replica tu esquema (secciones + apartados) con enlaces `[[...]]`; si prefieres otra cosa en esa nota (o usar tu `Sin título.md` en su lugar), lo cambio.
[Timestamp: 2026/10/08 17:44:18]

**user**: borra las propiedades, no me gustan y de paso te pregunto para qué sirven
[Timestamp: 2026/10/08 18:02:09]

**ai**: Hecho, ya les he borrado el bloque `---` con `paginas:` de las 5 notas que lo tenían (El texto, La tipología textual, Los niveles de la lengua, La estructura y formación de las palabras, Orígenes del léxico castellano). Ahora cada nota empieza directamente por el título.

**¿Para qué sirven las propiedades?** Son los metadatos que van al principio de la nota entre dos `---` (lo que en Obsidian se llama *frontmatter* o campo de propiedades). Ejemplo:

```yaml
---
paginas: 43
tags: examen
fecha: 2026-10-08
---
```

Para qué las pensaba usar yo y en qué te podrían servir a ti:

- **Consultar y ordenar**: permiten tratar las notas como una tabla. Con el plugin Bases (o Dataview) podrías, por ejemplo, ver todas las asignaturas ordenadas por página, o listar "todas las notas con `tags: examen`".
- **Filtrar búsquedos**: en el buscador de Obsidian puedes filtrar por propiedad (`path:`, `paginas:`...).
- **Plantillas**: al crear una nota nueva desde una plantilla se rellenan solas.
- **Datos estructurados**: fechas, estados ("pendiente/estudiado"), puntuaciones... cosas que no son texto corrido.

En tu caso concreto, la propiedad `paginas` guardaba la referencia de la página del libro de texto para que no se perdiera al borrar el texto plano; como no te gustan, esas referencias siguen estando igual en el índice **Contenidos 1R trimestre.md** (como texto normal "— p. 43"). Si también quieres que quite esas páginas de ahí, dímelo y las borro.
[Timestamp: 2026/10/08 18:02:09]