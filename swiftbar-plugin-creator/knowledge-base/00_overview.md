# xbar/SwiftBar 插件开发概述

## 什么是 xbar/SwiftBar？

xbar 是一个 macOS 菜单栏自定义工具。SwiftBar 是其现代替代品，**完全兼容 xbar/BitBar 插件**，同时增加了大量新功能（SF Symbols、WebView、Streamable 插件等）。

**建议**：新项目使用 **SwiftBar**（活跃维护），xbar 插件可直接在 SwiftBar 中运行。

### 核心概念

1. **插件就是可执行脚本**
   - 任何可以输出到标准输出的语言都可以（bash/python/ruby/node/swift...）
   - 输出格式化的文本 → 渲染成菜单栏项和下拉菜单

2. **刷新频率在文件名中定义**
   - 格式：`{name}.{time}.{ext}`
   - 例如：`date.1m.sh`（每分钟刷新）、`battery.30s.py`（每 30 秒刷新）
   - 支持：`10s`（秒）、`1m`（分钟）、`2h`（小时）、`1d`（天）
   - **SwiftBar 额外支持**：`500ms`（毫秒）

3. **输出格式规则（xbar 和 SwiftBar 通用）**
   - **第一行**：菜单栏显示的文字
   - **`---`**（单独一行）：分隔符，之后的内容显示在下拉菜单中
   - **`--`** 开头：子菜单项（每多两个短横线，多一级子菜单）
   - **`|`**：参数分隔符，用于添加颜色、链接、快捷键等

4. **SwiftBar 特有格式**
   - **`~~~`**：Streamable 插件的菜单更新分隔符

### 如何选择？

| 场景 | 推荐 |
|------|------|
| 新项目 | **SwiftBar** — 功能更丰富，活跃维护 |
| 已有 xbar 插件 | 可直接在 SwiftBar 中使用，无需修改 |
| 需要 SF Symbols 图标 | **SwiftBar** — 原生支持 |
| 需要 WebView 内嵌网页 | **SwiftBar** — 菜单内嵌网页 |
| 需要实时数据流（WebSocket） | **SwiftBar** — Streamable 插件 |
| 仅需基础功能 | 两者均可 |

### 安装

**SwiftBar（推荐）**：
```bash
brew install swiftbar
```

**xbar**：
```bash
brew install xbar
# 或从 https://xbarapp.com 下载
```

### 支持的脚本语言

任何可以输出到标准输出的语言都支持，包括但不限于：
- Bash/Zsh
- Python 2/3
- Ruby
- Node.js (JavaScript)
- Deno (TypeScript)
- Swift (解释型或编译型)
- Go (解释型或编译型)
- Perl, PHP, Rust, Lisp, CoffeeScript
- **SwiftBar 额外支持**：macOS Shortcuts（快捷指令）

### 官方资源

- **SwiftBar**：https://github.com/swiftbar/SwiftBar
  - 插件仓库：https://github.com/swiftbar/swiftbar-plugins
- **xbar**：https://github.com/matryer/xbar
  - 插件仓库：https://github.com/matryer/xbar-plugins
