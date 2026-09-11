---
title: Home
tags:
  - homepage
---


## Study areas

- [[Filosofia/FILOSOFIA 2 BAT|Filosofia 2n Batxillerat]]
- [[Filosofia/Bloc 1 - Filosofia antiga (Índex)|Bloc 1 — Filosofia antiga]]
- [[Filosofia/Presocràtics|Presocràtics]]
- [[Filosofia/Filosofia Hel·lenística|Filosofia hel·lenística]]
- [[Filosofia/Pàgines de filosofia|Pàgines de filosofia]]

## Tasks

### Overdue

```tasks
not done
due before today
sort by due
hide task count
```

### Due today

```tasks
not done
due today
sort by due
hide task count
```

### Next 7 days

```tasks
not done
due after today
due before in 7 days
sort by due
hide task count
```

### No due date

```tasks
not done
no due date
sort by path
hide task count
```

### Done today

```tasks
done today
sort by done
hide task count
```

> [!note] Adding tasks
> Write a checkbox with a due date anywhere in the vault and it will appear in the lists above automatically. For example:
> `- [ ] Repasar els presocràtics due 2026-09-12`

## Calendar

The **Full Calendar** plugin keeps your schedule in the vault: every event is a note in the [[Calendari/How to add events|Calendari]] folder.

```dataviewjs
this.container.style.minHeight = "500px";
const plugin = app.plugins.plugins["obsidian-full-calendar"];
if (plugin?.cache) {
    const sources = plugin.cache.getAllEvents().map(({ events, editable, color, id }) => ({
        id,
        editable,
        color,
        events: events.flatMap(({ event, id }) => plugin.processFrontmatter(id, event) || [])
    }));
    const calendar = plugin.renderCalendar(this.container, sources, {
        initialView: plugin.settings.initialView,
        firstDay: plugin.settings.firstDay,
        timeFormat24h: plugin.settings.timeFormat24h,
    });
    calendar.render();
} else {
    dv.paragraph("Full Calendar is not loaded yet — reopen this note or restart Obsidian.");
}
```

- Open it with the calendar icon in the ribbon (left edge), or run **Full Calendar: Open Calendar** / **Full Calendar: Open in sidebar**.
- Click a day or drag across a time slot to create an event; double-click an event to edit or move it.

Example events already in place:

- [[Calendari/2026-09-18 Examen de filosofia|Examen de filosofia — 18 September]]
- [[Calendari/(Every M,W) Filosofia|Filosofia — every Monday & Wednesday]]

## Notes index (Dataview demo)

Live example of a Dataview query — every note in the Filosofia folder, sorted by name. Add `tags:` to a note's frontmatter and it shows up in the Tags column:

```dataview
TABLE tags AS "Tags", length(file.inlinks) AS "Incoming links", file.mtime AS "Last edited"
FROM "Filosofia"
SORT file.name ASC
```