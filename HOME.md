---
title: Home
tags:
  - homepage
---

## Calendar

The **Full Calendar** plugin keeps your schedule in the vault: every event is a note in the [[Calendari/How to add events|Calendari]] folder.

```dataviewjs
// Full Calendar embed. If anything fails, the error is printed here instead of a blank area.
// IMPORTANT: capture the container FIRST. Inside plain functions (render), `this` is undefined
// in Dataview's strict-mode wrapper, so we must never touch `this.container` there.
const container = dv.container;

const plugin = app.plugins.plugins["obsidian-full-calendar"];

function buildSources() {
    return plugin.cache.getAllEvents().map(({ events, editable, color, id }) => ({
        id,
        editable,
        color,
        events: events.flatMap(({ event, id }) => plugin.processFrontmatter(id, event) || [])
    }));
}

let calendar = null;

async function render() {
    if (!plugin?.cache) {
        throw new Error("Full Calendar plugin not loaded — check Settings > Community plugins > Full Calendar.");
    }
    if (!plugin.cache.initialized) await plugin.cache.populate();
    if (calendar) {
        calendar.removeAllEventSources();
        for (const source of buildSources()) calendar.addEventSource(source);
        calendar.refetchEvents();
    } else {
        calendar = plugin.renderCalendar(container, buildSources(), {
            initialView: plugin.settings.initialView,
            firstDay: plugin.settings.firstDay,
            timeFormat24h: plugin.settings.timeFormat24h,
        });
        // Without an explicit height, FC sizes to 0 inside a Dataview block and only the
        // toolbar renders. Set a fixed height and re-measure after the pane has laid out.
        calendar.setOption("height", 600);
        setTimeout(() => {
            try { calendar.updateSize(); } catch (e) { /* pane may be gone */ }
        }, 500);
        // note: renderCalendar() already calls render() internally, do not call calendar.render() again
    }
    return true;
}

render()
    .then(() => {
        // Keep the homepage in sync when events are added/edited/deleted anywhere
        plugin.cache.on("update", () => {
            if (container.isConnected) render().catch((e) => dv.paragraph("Calendar refresh error: " + e.message));
        });
    })
    .catch((err) => {
        dv.paragraph("**Calendar failed to render:** `" + ((err && err.message) || err) + "`");
        dv.paragraph("If it persists, run **Full Calendar: Reset Event Cache** (Ctrl+P), then reopen this note.");
        console.error("HOME calendar embed error:", err);
    });
```

## Study areas

- [[Filosofia/FILOSOFIA 2 BAT|Filosofia 2n Batxillerat]]
- [[Filosofia/Bloc 1 - Filosofia antiga (Índex)|Bloc 1 — Filosofia antiga]]
- [[Filosofia/Presocràtics|Presocràtics]]
- [[Filosofia/Filosofia Hel·lenística|Filosofia hel·lenística]]
- [[Filosofia/Pàgines de filosofia|Pàgines de filosofia]]

## 📅 Horario escolar

> [!info]- 🗓️ Horario de clase
> 
> | ⏰ Hora | 🟠 Lunes | 🟠 Martes | 🟠 Miércoles | 🟠 Jueves | 🟠 Viernes |
> | :---: | :---: | :---: | :---: | :---: | :---: |
> | **8:00 - 9:00** | | | | | |
> | **9:00 - 10:00** | | | | | |
> | **10:00 - 11:00** | ☀️ Patio | ☀️ Patio | ☀️ Patio | ☀️ Patio | ☀️ Patio |
> | **11:00 - 12:00** | | | | | |
> | **12:00 - 1:00** | | | | | |
> | **1:00 - 2:00** | ☀️ Patio | ☀️ Patio | ☀️ Patio | ☀️ Patio | ☀️ Patio |
> | **2:00 - 3:00** | | | | | |
> | **3:00 - 4:00** | | | | | |

