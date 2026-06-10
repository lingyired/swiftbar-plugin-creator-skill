# swiftbar-plugin-creator-skill

> A Claude / Mavis / OpenCode / Cursor / Codex skill that turns a one-line idea into a **complete, runnable SwiftBar (or xbar) menu-bar plugin** — code, metadata, install instructions, all in one go.

## What is this?

This repo packages [`swiftbar-plugin-creator`](./swiftbar-plugin-creator) as a **portable skill** that any AI coding agent can pick up. The skill knows the full SwiftBar / xbar plugin protocol — shebangs, `<xbar.*>` / `<swiftbar.*>` metadata, refresh-frequency filename conventions, SF Symbols, Streamable plugins, Variables, dark-mode handling, you name it — and applies it the moment you say "写一个 SwiftBar 插件" or "build me a menu bar plugin".

## Quick start

### Use it with an AI coding agent

Drop the `swiftbar-plugin-creator/` directory into your agent's skills folder:

| Agent        | Skills directory                                  |
|--------------|---------------------------------------------------|
| Mavis        | `~/.mavis/skills/`                                |
| Claude Code  | `~/.claude/skills/` (or project `.claude/skills/`)|
| OpenCode     | `~/.opencode/skills/`                             |
| Cursor       | `~/.cursor/skills/`                               |
| Codex        | `~/.codex/skills/`                                |

Then just ask the agent:

> 写一个 SwiftBar 插件，显示当前电池电量 + 充电状态，亮色模式用 🔋 暗色模式用 ，每 30 秒刷新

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

| | SwiftBar | xbar |
|---|---------|------|
| Maintained | ✅ Active | ❌ Stopped |
| xbar compatible | ✅ Yes | — |
| SF Symbols | ✅ `sfimage=…` | ❌ |
| Streamable plugins | ✅ `~~~` delimiter | ❌ |
| Millisecond refresh | ✅ `.500ms.sh` | ❌ |
| System shortcuts | ✅ `shortcut=CMD+OPT+T` | ❌ |
| Cron scheduling | ✅ `<swiftbar.schedule>` | ❌ |
| WebView menu items | ✅ `webview=true` | ❌ |

**Default in this skill: SwiftBar.** We always emit a runtime detection branch (`if [ -n "$SWIFTBAR" ]`) so the same plugin file runs unchanged on either host.

## Repository layout

```
swiftbar-plugin-creator-skill/
├── README.md                          ← you are here
├── swiftbar-plugin-creator/           ← the actual skill package
│   ├── SKILL.md                       ← agent-facing entry point
│   ├── soul.md                        ← persona / role doc
│   ├── knowledge-base/                ← 9 markdown reference files
│   └── examples/                      ← runnable sample plugins
└── LICENSE                            ← MIT
```

## Compatibility

- **SwiftBar 2.x** (primary target) — full feature set
- **xbar** — works for the xbar-compatible subset; SwiftBar-only features degrade gracefully
- **BitBar** — historical, plugins still load but no new development

## Contributing

Issues and PRs welcome. The skill itself lives entirely inside `swiftbar-plugin-creator/`, so most changes are just edits to a markdown file or a new example under `examples/`.

## License

[MIT](./LICENSE) — do whatever, attribution appreciated.
