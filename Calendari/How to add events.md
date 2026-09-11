---
tags:
  - help
---

# How to add events

Every file in this folder is an **event**. Full Calendar reads the frontmatter (the `---` block at the top). A note without valid event frontmatter (like this one) is ignored.

## Options

**1. Mouse on the calendar** (easiest)

- Click a day in the **month** view → event modal opens.
- **Click-and-drag** across a time slot in the **week** view → creates a timed event.
- Double-click an existing event to edit or move it.

**2. Command palette**

`Full Calendar: New Event` opens the same modal, anywhere in the vault.

**3. Write the note yourself**

A single, all-day event:

```yaml
---
title: Exam
type: single
date: 2026-09-18
allDay: true
---
```

A timed event:

```yaml
---
title: Philosophy class
type: single
date: 2026-09-18
allDay: false
startTime: "09:00"
endTime: "10:00"
---
```

A recurring event (M = Mon, T = Tue, W = Wed, R = Thu, F = Fri, S = Sat, U = Sun):

```yaml
---
title: Philosophy
type: recurring
daysOfWeek: [M, W]
allDay: true
startRecur: 2026-09-14
---
```

The rest of the note is yours — links, notes, homework, whatever. Events and their notes stay together.

If an event does not show up after editing, run **Full Calendar: Reset Event Cache**.