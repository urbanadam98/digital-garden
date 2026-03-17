---
created: 2026-02-19_22:02
updated: 2026-02-25_19:28
---
# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Repository Is

This is an **Obsidian vault** — a personal knowledge management system. There are no build, lint, or test commands. The "codebase" consists of Markdown notes, Obsidian configuration, Templater templates, and DataviewJS scripts embedded in notes.

## Vault Structure

| Folder | Purpose |
|---|---|
| `0_Inbox/` | Unprocessed capture notes |
| `1_Projects/` | Active project workspaces (PhD, AI pack) |
| `2_Source Material/` | Reference library by type (Articles, Books, Papers, Podcasts, Videos…) |
| `3_Full Notes/` | Processed evergreen notes by topic |
| `4_Bases/` | Obsidian Bases (database views) and canvas dashboards |
| `5_Clippings/` | Web clippings and saved articles |
| `6_Tools/` | Templates, Excalidraw drawings, javascript user scripts, `.bib` files |
| `7_Personal/` | Personal notes |
| `99_Archived/` | Archived material |
| `Home_1.md` | Vault homepage (linked from Obsidian homepage plugin) |

## Key Plugin Configuration

- **Templater** — templates folder: `6_Tools/Templates/`, user scripts folder: `6_Tools/javascript/`. The `trigger_on_file_creation` option is on; new files in `Timestamps/` auto-apply `Daily Note.md`.
- **Dataview** — inline queries use `=` prefix; inline JS queries use `$=`. HTML is allowed in queries.
- **Daily Notes** — stored under `Timestamps/YYYY/MM-MMMM/YYYY-MM-DD-dddd` format. The Daily Note template includes Pomodoro tracking (DataviewJS), Todoist integration, and an Obsidian Tasks block.
- **Zotero integration** — `.bib` files (`library.bib`, `references.bib`, `My Library.bib`) are in `6_Tools/`. The Zotero Desktop Connector plugin is active.
- **Obsidian CLI** — the `obsidian` CLI binary is available at `/home/urbana/.local/bin/obsidian` (wrapper around the AppImage). It communicates with the running Obsidian instance via IPC.

## Note Frontmatter Conventions

Standard notes use:
```yaml
---
updated: YYYY-MM-DD_HH:mm   # auto-updated by update-time-on-edit plugin
tags:
Status:
Parent:
Sibling:
---
```

## Working with This Vault via Tools

Prefer the `obsidian` CLI over direct file editing when possible — it uses the live Obsidian API and respects plugin state. Key equivalents:

| MCP (old) | CLI (new) |
|---|---|
| `get_vault_file` | `obsidian read file="..."` or `path="..."` |
| `search_vault_simple` | `obsidian search query="..."` |
| `search_vault_smart` | `obsidian search:context query="..."` |

Use the `obsidian:obsidian-cli` skill for guidance on available commands. Requires Obsidian to be running.
