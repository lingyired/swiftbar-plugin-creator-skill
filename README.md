# swiftbar-plugin-creator-skill

> A Claude / Mavis / OpenCode / Cursor / Codex skill that turns a one-line idea into a **complete, runnable SwiftBar (or xbar) menu-bar plugin** — code, metadata, and install instructions, all in one go.

## What is this?

This repo packages [`swiftbar-plugin-creator`](./swiftbar-plugin-creator) as a **portable skill** that any AI coding agent can pick up. The skill knows the full SwiftBar / xbar plugin protocol — shebangs, `<xbar.*>` / `<swiftbar.*>` metadata, refresh-frequency filename conventions, SF Symbols, Streamable plugins, Variables, dark-mode handling, you name it — and applies it the moment you say "write a SwiftBar plugin" or "build me a menu bar plugin".

## Quick start

### Use it with an AI coding agent

Drop the `swiftbar-plugin-creator/` directory into your agent's skills folder:

| Agent        | Skills directory                                   |
|--------------|----------------------------------------------------|
| Mavis        | `~/.mavis/skills/`                                 |
| Claude Code  | `~/.claude/skills/` (or project `.claude/skills/`) |
| OpenCode     | `~/.opencode/skills/`                              |
| Cursor       | `~/.cursor/skills/`                                |
| Codex        | `~/.codex/skills/`                                 |

Then just ask the agent:

> Write a SwiftBar plugin that shows the current battery level and charging status, with a 🔋 icon in light mode and a  icon in dark mode, refreshing every 30 seconds.

…and the agent will produce a complete `battery.30s.sh` with shebang, metadata, dark-mode handling, and install instructions, ready to drop into your SwiftBar Plugin Folder.

### Use the skill directly (knowledge base only)

Everything inside `swiftbar-plugin-creator/` is also a self-contained reference manual for humans:

- **`SKILL.md`** — entry point, role definition, decision trees, quality checklist
- **`knowledge-base/00_overview.md`** — SwiftBar / xbar ecosystem overview
- **`knowledge-base/01_writing-plugins.md`** — how plugins work end-to-end
- **`knowledge-base/02_parameters.md`** — every metadata parameter, xbar-compatible + SwiftBar-only
- **`knowledge-base/03_metadata.md`** — full metadata reference
- **`knowledge-base/04_examples.md`** — annotated code walkthroughs
- **`knowledge-base/05_variables.md`** — user-configurable Variables
- **`knowledge-base/06_advanced-apis.md`** — advanced APIs (HREF pipes, streaming, etc.)
- **`knowledge-base/07_swiftbar.md`** — **SwiftBar-only features (must-read)**
- **`knowledge-base/99_troubleshooting.md`** — common pitfalls and fixes
- **`examples/`** — runnable sample plugins, from `simple_date.30s.sh` to `complex_spotify.10s.sh`

## Why SwiftBar over xbar?

|                       | SwiftBar             | xbar          |
|-----------------------|----------------------|---------------|
| Maintained            | Active               | Stopped       |
| xbar compatible       | Yes                  | —             |
| SF Symbols            | `sfimage=…`          | Not supported |
| Streamable plugins    | `~~~` delimiter      | Not supported |
| Millisecond refresh   | `.500ms.sh`          | Not supported |
| System shortcuts      | `shortcut=CMD+OPT+T` | Not supported |
| Cron scheduling       | `<swiftbar.schedule>`| Not supported |
| WebView menu items    | `webview=true`       | Not supported |

**Default in this skill: SwiftBar.** Every generated plugin includes a runtime detection branch (`if [ -n "$SWIFTBAR" ]`) so the same file runs unchanged on either host.

## Repository layout

```
swiftbar-plugin-creator-skill/
├── README.md                          ← you are here
├── LICENSE                            ← MIT
├── .gitignore
└── swiftbar-plugin-creator/           ← the actual skill package
    ├── SKILL.md                       ← agent-facing entry point
    ├── soul.md                        ← persona / role doc
    ├── knowledge-base/                ← 9 markdown reference files
    └── examples/                      ← runnable sample plugins
```

## Compatibility

- **SwiftBar 2.x** (primary target) — full feature set
- **xbar** — works for the xbar-compatible subset; SwiftBar-only features degrade gracefully
- **BitBar** — historical, plugins still load but no new development

## Contributing

Issues and PRs welcome. The skill itself lives entirely inside `swiftbar-plugin-creator/`, so most changes are just edits to a markdown file or a new example under `examples/`.

## License

[MIT](./LICENSE) — do whatever, attribution appreciated.
