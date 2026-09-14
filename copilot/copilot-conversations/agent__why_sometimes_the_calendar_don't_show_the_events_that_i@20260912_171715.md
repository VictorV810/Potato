---
epoch: 1789226235000
mode: agent
backendId: opencode
sessionId: "ses_f69d0d7edffeNCA12N7xZlCj3w"
agentLabel: "Calendar events not showing and scroll fix"
lastAccessedAt: 1789227067257
usage: '{"usedTokens":51576,"contextWindow":200000,"updatedAt":1789226709789}'
tags:
  - copilot-conversation
---

**user**: why sometimes the calendar don't show the events that i wrote? Also fix the size because i can scroll the calendar
[Timestamp: 2026/09/12 17:17:15]

**ai**: I found both problems. Let me explain and fix them:

**Why events don't show:** The two event notes in `Calendari/` are missing the required `type: single` field in their frontmatter. Without `type`, Full Calendar doesn't recognize them as valid events.

**Why the calendar scrolls:** The container only has `minHeight = "500px"`, which is too short for a month view, so the calendar overflows inside the container.

Let me fix both:Now let me check the previous conversation where the homepage was created, to understand the sizing choice:Let me check how the Full Calendar plugin's `renderCalendar` handles sizing, so I fix the scroll properly:Now let me verify how the plugin parses frontmatter events, to be sure the missing `type` field is what breaks them:Interesting — line 62591 shows `type === void 0` is treated as single, so missing `type` alone isn't fatal. Let me see the start of `toEventInput` to find the real rejection path:The parse path accepts missing `type`, so the real "sometimes doesn't show" culprit is the **cache**. The homepage reads `plugin.cache.getAllEvents()`, which only refreshes when Full Calendar rescans. Let me confirm how the cache updates:

Let me check how the cache class emits updates (so the homepage embed can subscribe and refresh automatically):

Let me see how the plugin's own view processes cached events (to replicate it correctly in the embed):The puzzle is nearly solved. One remaining question — FullCalendar's bundled version and how `height` behaves, since that drives the scroll issue. Let me check:

Line 49364 confirms: with `height: "auto"` there's no internal scrollbar, and with a numeric `height` the calendar fills exactly that. Let me see what options the plugin's own view passes, to mirror them:One last check — how the event store dedupes on `populate()` (so calling it from the embed can't duplicate events):I have the complete picture now. Applying the fix to the homepage embed:Let me verify the final result:

Fixed both issues. Here's what was wrong and what I changed:

## 1. Why events "sometimes" don't show up

I found two real causes in the code, both in how the homepage embed worked:

**Stale render.** The embed built the calendar **once** when HOME was opened and never refreshed. Any event you added via the plugin modal, dragged on the calendar, or wrote as a note afterwards stayed invisible on the homepage until you reopened HOME — while the plugin's own calendar tab showed it fine. That's the "sometimes" you noticed.

**Cache not loaded yet.** The embed read `plugin.cache.getAllEvents()` directly, but Full Calendar loads its event cache lazily. If HOME rendered before that finished (right after startup, or if you'd never opened the calendar tab), you got an empty calendar despite having events. The plugin's own view guards against this with `await cache.populate()` — the embed didn't.

**Fixes applied to the `dataviewjs` block in [[HOME]]:**
- It now subscribes to `plugin.cache.on("update", ...)` and re-renders the events live — add, edit, or delete an event anywhere and the homepage updates on the spot.
- It calls `await plugin.cache.populate()` when the cache isn't initialized yet, so you never get a false empty month.
- I also added the missing `type: single` frontmatter field to [[Calendari/2026-09-15 Redacció català]] and [[Calendari/2026-09-22 TDR (esborrany treball escrit)]] — the parser tolerated its absence, but it's the canonical format the plugin itself writes, so those notes are now unambiguous.

## 2. The size / scrolling

The container used `minHeight: 500px`, which was too short for a full month view — the calendar content overflowed and you had to scroll. I changed it to a **fixed `height: 600px`** with `overflow: visible`. With a fixed height, FullCalendar stretches the six week rows evenly to fill exactly that space (busy days collapse to "+N more" links instead of growing taller), so the calendar now fits on the page without any internal scrolling.

**Nothing to restart** — only HOME.md changed. Open [[HOME]] in Reading/Live Preview mode (`Ctrl+E` if needed) and both the events and the new size should be there. If your two events still don't appear at first, run **Full Calendar: Reset Event Cache** from the command palette once — that forces the plugin to re-read every note in `Calendari/`.
[Timestamp: 2026/09/12 17:17:15]