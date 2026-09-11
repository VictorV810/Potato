---
epoch: 1788947259791
mode: agent
backendId: opencode
sessionId: "ses_f7a6fdad9ffeq2I74f0QoNOkJo"
usage: '{"usedTokens":9276,"contextWindow":200000,"updatedAt":1788947282219}'
tags:
  - copilot-conversation
---

**user**: basics of obsidian
[Timestamp: 2026/09/09 11:47:39]

**ai**: ## Basics of Obsidian

Obsidian is a **markdown-based knowledge management tool** that works on a local folder of plain-text files (your "vault"). Here are the core concepts:

### 1. Notes and Folders
- Everything lives as **`.md` (Markdown) files** on your local file system.
- Organize with folders, but Obsidian encourages linking over nesting.

### 2. Wiki Links
- Link notes with `[[Note Name]]` — this creates a bidirectional link.
- If the linked note doesn't exist yet, clicking it will create it.
- You can alias links: `[[Display Text|Link Text]]`.

### 3. Backlinks
- Every note has a **backlinks panel** showing all notes that link to it.
- This forms a network/graph of your knowledge over time.

### 4. Tags
- Add inline tags with `#tag-name` or in note properties (frontmatter).
- Tags are searchable and can be used in queries.

### 5. Properties (Frontmatter)
- YAML block at the top of a note between `---` delimiters.
- Used for metadata like dates, status, categories, etc.
- Example:
```yaml
---
date: 2026-09-09
status: draft
---
```

### 6. Graph View
- Visualizes all notes and their connections as a network graph.
- Helps discover clusters and orphan notes.

### 7. Search and Commands
- `Ctrl+P` opens the **Command Palette** for quick actions.
- `Ctrl+O` opens **Quick Switcher** to jump between notes by name.
- `Ctrl+Shift+F` opens global search across all notes.

### 8. Plugins
- Obsidian supports **community plugins** and **core plugins**.
- Common ones: Calendar, Dataview (queries), Kanban, Excalidraw (drawing), Templater.

### 9. Markdown Syntax
- Standard Markdown: `**bold**`, `*italic*`, `# headings`, `> blockquotes`.
- Obsidian adds: `![[image.png]]` for embeds, `%%comments%%`, `> [!note]` callouts.

### 10. Sync and Publish (Optional)
- **Obsidian Sync** encrypts and syncs your vault across devices.
- **Obsidian Publish** turns notes into a public website.

---

Your vault is simply the folder on your computer where all these `.md` files live. The more you link notes together, the more useful your knowledge base becomes — it grows as a connected graph rather than a rigid hierarchy.

Want me to dive deeper into any of these topics?
[Timestamp: 2026/09/09 11:47:39]