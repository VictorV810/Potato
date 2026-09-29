---
epoch: 1790178159842
mode: agent
backendId: opencode
sessionId: "ses_f31113d6bffeemeY6ZOYgYvGlJ"
agentLabel: "Guía de uso de ExcaliBrain"
usage: '{"usedTokens":20072,"contextWindow":200000,"updatedAt":1790178227752}'
tags:
  - copilot-conversation
---

**user**: instalé excalibrain pero no sé como usarlo
[Timestamp: 2026/09/23 17:42:39]

**ai**: ¡Buena noticia! Ya tienes todo lo necesario instalado — comprobé tu vault y junto a ExcaliBrain tienes **Dataview** y **Excalidraw**, que son sus dependencias obligatorias. Así que puedes empezar ya mismo.

## Qué es

ExcaliBrain es un **mapa mental interactivo y estructurado** de tu vault. Toma la nota en la que estás, la pone en el centro y dibuja sus relaciones con otras notas: padres, hijos, amigos y hermanos.

## Cómo abrirlo

1. Pulsa `Ctrl + P` para abrir la paleta de comandos.
2. Escribe "excalibrain".
3. Elige:
   - **ExcaliBrain (Normal)** — se abre como una pestaña más dentro de Obsidian.
   - **ExcaliBrain (Popout Window)** — se abre en una ventana aparte, ideal para tenerlo al lado de tus notas (es el que recomienda la mayoría).

> Nota: al abrirlo, ExcaliBrain crea un archivo `.md` dentro de una carpeta `ExcaliBrain`. No lo edites a mano, se sobreescribe solo.

## Qué relationships muestra y cómo las deduce

No tienes que hacer nada especial para empezar; **infiere las relaciones de tus links normales**:

| Relación | Cómo la infiere |
| --- | --- |
| **Hijo (child)** | Si la nota actual enlaza a otra con `[[...]]`, esa otra es hija |
| **Padre (parent)** | Si otra nota enlaza a la actual (backlink), esa otra es padre |
| **Amigo (friend)** | Si dos notas se enlazan mutuamente |
| **Hermano (sibling)** | Notas que comparten el mismo padre (se deduce solo) |

Ejemplo con tu nota [[2.- El text]]: si en `El text` escribes `[[Coherència]]`, en el mapa `Coherència` aparecerá como hija. Si en cambio otra nota enlaza a `El text`, esa nota aparecerá arriba como padre.

## Usar la interfaz

- **Haz clic en un nodo** para navegar: el mapa se recalcula centrado en esa nota.
- **Arrastra** el fondo para mover el lienzo.
- La **barra de búsqueda** te deja saltar a cualquier nota sin salir del mapa.
- Muestra también notas **enlazadas que todavía no existen** (borde punteado) — útil para detectar huecos en tu vault.
- Puedes fijar el mapa a una nota concreta con el botón de "link ExcaliBrain to the most recent active leaf" (el icono de candado/enlace), para que no siga a la pestaña activa.

## Nivel 2: declarar relaciones explícitas (recomendado)

Cuando quieras control tú en vez de la inferencia, usa campos Dataview en el frontmatter o en el cuerpo de la nota:

```yaml
---
parent: "[[El text]]"
friend: "[[Cohesió]]"
children: "[[Adequació]]"
---
```

O con sintaxis `parent:: [[El text]]` en el cuerpo. Palabras válidas: `parent`, `child`, `friend` (y sus plurales).

Si no quieres que se vean en modo lectura, envuélvelos en comentarios:

```
%%parent:: [[El text]]%%
```

## Niveles superiores (para más adelante)

- **Nivel 3 — relaciones personalizadas:** en Ajustes → ExcaliBrain defines tus propias palabras clave (por ejemplo `author::`, `contradicts::`) para que también las reconozca.
- **Nivel 4 — relaciones semánticas:** asignar significado a los ejes, como que "padre" signifique `refuerza` o que "amigo" signifique `contradice`, para pensar críticamente en vez de solo jerarquizar.

## Empezar hoy mismo

1. Abre [[2.- El text]] en una pestaña.
2. `Ctrl+P` → "ExcaliBrain (Popout Window)".
3. Verás tu nota casi sola (poco enlazada todavía). Entra a cualquier nota y empieza a enlazar con `[[...]]` — el mapa irá creciendo solo.

Para profundizar, el mejor recurso es el [README en GitHub](https://github.com/zsviczian/excalibrain) y el tutorial de Nicole van der Hoeven ([video](https://www.youtube.com/watch?v=gqEtn3gCZF0)), que lo explica justo con estos 4 niveles.
[Timestamp: 2026/09/23 17:42:39]