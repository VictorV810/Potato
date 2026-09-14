---
title: Home
tags:
  - homepage
---

## Calendar

The **Full Calendar** plugin keeps your schedule in the vault: every event is a note in the [[Calendari/How to add events|Calendari]] folder.

```dataviewjs
this.container.style.height = "600px";
this.container.style.overflow = "visible";

const plugin = app.plugins.plugins["obsidian-full-calendar"];
let calendar = null;

function buildSources() {
    return plugin.cache.getAllEvents().map(({ events, editable, color, id }) => ({
        id,
        editable,
        color,
        events: events.flatMap(({ event, id }) => plugin.processFrontmatter(id, event) || [])
    }));
}

async function render() {
    if (!plugin?.cache) return false;
    if (!plugin.cache.initialized) await plugin.cache.populate();
    if (calendar) {
        calendar.removeAllEventSources();
        for (const source of buildSources()) calendar.addEventSource(source);
        calendar.refetchEvents();
    } else {
        calendar = plugin.renderCalendar(this.container, buildSources(), {
            initialView: plugin.settings.initialView,
            firstDay: plugin.settings.firstDay,
            timeFormat24h: plugin.settings.timeFormat24h,
        });
        calendar.render();
    }
    return true;
}

render().then((ok) => {
    if (!ok) {
        dv.paragraph("Full Calendar is not loaded yet — reopen this note or restart Obsidian.");
        return;
    }
    // Keep the homepage in sync when events are added/edited/deleted anywhere
    plugin.cache.on("update", () => {
        if (this.container.isConnected) render();
    });
});
```

## Study areas

- [[Filosofia/FILOSOFIA 2 BAT|Filosofia 2n Batxillerat]]
- [[Filosofia/Bloc 1 - Filosofia antiga (Índex)|Bloc 1 — Filosofia antiga]]
- [[Filosofia/Presocràtics|Presocràtics]]
- [[Filosofia/Filosofia Hel·lenística|Filosofia hel·lenística]]
- [[Filosofia/Pàgines de filosofia|Pàgines de filosofia]]

## Horario escolar

| Hora        | Lunes | Martes | Miércoles | Jueves | Viernes |
| ----------- | ----- | ------ | --------- | ------ | ------- |
| 8:00-9:00   |       |        |           |        |         |
| 9:00-10:00  | PATIO | PATIO  | PATIO     | PATIO  | PATIO   |
| 10:00-11:00 |       |        |           |        |         |
| 11:00-12:00 |       |        |           |        |         |
| 12:00-1:00  | PATIO | PATIO  | PATIO     | PATIO  | PATIO   |
| 1:00-2:00   |       |        |           |        |         |
| 2:00-3:00   |       |        |           |        |         |
| 3:00-4:00   |       |        |           |        |         |

