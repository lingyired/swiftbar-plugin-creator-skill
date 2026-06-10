# SwiftBar：超越 xbar 的新增功能

SwiftBar 是 xbar 的现代替代品，**完全兼容 xbar/BitBar 插件**，同时增加了大量新功能。

## 核心差异概览

| 维度 | xbar | SwiftBar |
|------|------|----------|
| **状态** | 已停止活跃开发 | 活跃维护 |
| **插件兼容** | - | 完全兼容 xbar 插件 |
| **OS 要求** | 任意 | macOS Catalina (10.15)+ |
| **安装** | 官网下载 | GitHub Releases / Homebrew |
| **插件类型** | 仅有 Standard | Standard + Streamable + Shortcuts + Ephemeral |
| **SF Symbols** | 不支持 | 原生支持 |
| **WebView** | 不支持 | 支持（菜单内嵌网页） |
| **快捷键** | 仅参数 key | 支持系统级 Hotkey |
| **调度方式** | 文件名时间 | 文件名时间 + Cron 表达式 |
| **环境变量** | ~10 个 | ~20 个 |

---

## 1. 新增参数（SwiftBar 独有）

### 1.1 `sfimage` — SF Symbols 图标

使用 macOS 内置的 SF Symbols 作为菜单图标。

**语法**：`sfimage=SF Symbol 名称`

**可用性**：macOS Big Sur (11.0) 及以上

**示例**：
```bash
echo "Battery at 85% | sfimage=battery.75"
echo "WiFi | sfimage=wifi"
echo "Weather | sfimage=cloud.sun.fill"
```

### 1.2 `sfcolor` — SF Symbols 颜色

设置 SF Symbol 的颜色。

**语法**：`sfcolor=CSS颜色` 或 `sfcolor=亮色,暗色`

**多图标颜色**：使用 `sfcolor2`、`sfcolor3` 等索引为不同图标设置不同颜色。

**示例**：
```bash
# 单色
echo "Warning | sfimage=exclamationmark.triangle.fill | sfcolor=red"

# 亮/暗双色
echo "Status | sfimage=staroflife.fill | sfcolor=red,green"

# 多图标颜色
echo "Multi | sfimage=person.fill | sfcolor=yellow | sfimage2=star.fill | sfcolor2=blue"
```

### 1.3 `sfconfig` — SF Symbols 配置

配置 SF Symbol 的渲染模式和样式。

**语法**：`sfconfig=Base64编码的JSON`

**JSON 结构**：
```json
{
  "renderingMode": "Monochrome | Hierarchical | Palette",
  "colors": ["red", "blue"],
  "scale": "small | medium | large",
  "weight": "ultralight | thin | light | regular | medium | semibold | bold | heavy | black"
}
```

**示例**：
```python
#!/usr/bin/env python3
import base64, json

config = base64.b64encode(json.dumps({
    "renderingMode": "Palette",
    "colors": ["red", "blue"],
    "scale": "large",
    "weight": "bold"
}).encode()).decode()

print(f"Custom Icon | sfimage=person.badge.clock.fill | sfconfig={config}")
```

### 1.4 `md` — Markdown 支持

在菜单标题中启用 Markdown 渲染（支持 `**粗体**` 和 `*斜体*`）。

**语法**：`md=true`

**示例**：
```bash
echo "**Bold Title** | md=true"
echo "*Italic subtitle* | md=true | size=10"
```

### 1.5 `sfsize` — SF Symbols 大小

设置 SF Symbol 的尺寸。

**语法**：`sfsize=数字`

**示例**：
```bash
echo "Title | sfimage=star | sfsize=24"
```

### 1.6 `tooltip` — 悬停提示

鼠标悬停在菜单项上时显示的提示文字。

**语法**：`tooltip=文字`

**示例**：
```bash
echo "Hover over me | tooltip=This is a helpful tooltip"
```

### 1.7 `badge` — 徽章

在菜单项右侧显示徽章文字（如通知数）。

**语法**：`badge=文字`

**示例**：
```bash
echo "Notifications | badge=3"
echo "Messages | badge=99+"
```

### 1.8 `checked` — 勾选标记

在菜单项前添加勾选标记 ✓。

**语法**：`checked=true`

**示例**：
```bash
echo "Option 1 | checked=true"
echo "Option 2 | checked=false"
echo "Disabled option | disabled=true | checked=true"
```

### 1.9 `webview` / `webvieww` / `webviewh` — 内嵌网页

点击菜单项后，在菜单内嵌的 WebView 中打开页面，而不是浏览器。

**语法**：
- `webview=true` — 启用 WebView
- `webvieww=数字` — 宽度（像素）
- `webviewh=数字` — 高度（像素）

**示例**：
```bash
echo "Watch Graph | href=https://example.com/chart | webview=true | webvieww=600 | webviewh=400"
echo "Mini view | href=https://example.com/mini | webview=true | webvieww=300 | webviewh=200"
```

### 1.10 `shortcut` — 系统级快捷键

为菜单项分配系统级快捷键。如果是菜单栏项，快捷键直接显示菜单；如果是下拉菜单项，快捷键触发关联操作。

**语法**：`shortcut=组合键`

**示例**：
```bash
echo "Show menu | shortcut=CMD+OPTION+T"
echo "Run action | shortcut=CMD+SHIFT+R | bash=/path/to/script.sh | terminal=false"
```

### 1.11 `stdin` — 输入流

将文本传递回 Streamable 类型插件的输入流。

**语法**：`stdin=文字`

**示例**：
```bash
echo "Send Message | stdin=hello | bash=/path/to/streamable.sh"
```

### 1.12 `params` — Bash 参数（新格式）

为 `bash` 参数传递参数。取代 xbar 的 `param1`/`param2` 格式。

**语法**：`params=param0=值,param1=值,param2=值...`

**示例**：
```bash
echo "Run with args | bash=/path/to/script.sh | params=param0=--verbose,param1=output.txt"
```

---

## 2. 增强参数（与 xbar 兼容但功能更强）

### 2.1 `color` — 支持亮/暗双色

xbar 仅支持单色，SwiftBar 支持亮色/暗色模式下的不同颜色。

**语法**：`color=亮色,暗色`

**示例**：
```bash
echo "Title | color=black,white"
echo "Status | color=#ff0000,#00ff00"
```

### 2.2 `image` — 支持亮/暗双图片

xbar 仅支持单图片，SwiftBar 支持亮色/暗色模式下的不同图片。

**语法**：`image=亮图片Base64,暗图片Base64`

**示例**：
```bash
# 假设 light_icon_base64 和 dark_icon_base64 包含图片数据
echo "Dynamic icon | image=${light_icon_base64},${dark_icon_base64}"
```

### 2.3 `bash` — shell 参数（新名称）

与 xbar 的 `shell` 参数功能相同，但使用新名称 `bash`。同时也兼容 `shell` 参数。

**语法**：`bash=可执行脚本路径`

**示例**：
```bash
echo "Run | bash=$0 | refresh=true | terminal=false"
echo "Open URL | bash=open | params=param0=https://example.com"
```

---

## 3. 新增元数据（Metadata）

### 3.1 隐藏默认菜单项

控制 SwiftBar 自动添加到插件下拉菜单的默认项。

```bash
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.hideLastUpdated>true</swiftbar.hideLastUpdated>
# <swiftbar.hideDisablePlugin>true</swiftbar.hideDisablePlugin>
# <swiftbar.hideSwiftBar>true</swiftbar.hideSwiftBar>
```

**用途**：创建一个"纯净"的插件菜单，只显示插件自己的内容。

### 3.2 Cron 调度

使用 Cron 表达式代替文件名中的时间间隔。可设置多个时间。

**语法**：
```bash
# <swiftbar.schedule>cron表达式</swiftbar.schedule>

# 每小时的第 1、16、31、46 分钟执行
# <swiftbar.schedule>01,16,31,46 * * * *</swiftbar.schedule>

# 多个时间，用 | 分隔
# <swiftbar.schedule>1 * * * *|2 * * * *</swiftbar.schedule>
```

### 3.3 插件类型

标记插件类型。

**语法**：
```bash
# <swiftbar.type>streamable</swiftbar.type>
```

### 3.4 拖放类型（Droptypes）

声明插件支持的拖放文件类型。

**语法**：
```bash
# <xbar.droptypes>public.png,public.jpeg</xbar.droptypes>
```

### 3.5 完整元数据示例

```bash
# <xbar.title>My Plugin</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.author.github>your-username</xbar.author.github>
# <xbar.desc>My awesome SwiftBar plugin</xbar.desc>
# <xbar.abouturl>https://github.com/your-username/repo</xbar.abouturl>
# <xbar.droptypes>public.txt</xbar.droptypes>

# SwiftBar-specific
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.schedule>*/5 * * * *</swiftbar.schedule>
# <swiftbar.type>streamable</swiftbar.type>
```

---

## 4. 新增插件类型

### 4.1 Standard（标准）— 与 xbar 相同

执行、输出、退出。最简单，最常用。

### 4.2 Streamable（流式）

插件持续运行，使用 `~~~` 分隔符更新菜单内容。

**适用场景**：
- WebSocket 数据流
- 实时监控
- 深度学习模型输出

**示例**：
```bash
#!/bin/bash
# <swiftbar.type>streamable</swiftbar.type>

# 实时更新菜单内容
echo "Test 1"
echo "---"
echo "Item 1"
sleep 3

# ~~~ 告诉 SwiftBar 更新菜单
echo "~~~"

# 新内容
echo "Test 2"
echo "---"
echo "Item 2"
echo "Item 3"
sleep 5

echo "~~~"

echo "Final state"
echo "---"
echo "Item done"
```

**行为**：
- 每次遇到 `~~~`，SwiftBar 重置菜单并使用后面的输出重建
- 插件持续运行直到 SwiftBar 关闭或插件失败
- 内容在 `~~~` 之间被缓存

### 4.3 Shortcuts（快捷指令）

使用 macOS 快捷指令（Shortcuts）创建菜单栏项。

**配置方式**：
- SwiftBar 设置 → Shortcuts Plugin → 选择快捷指令
- 快捷指令输出格式与标准插件相同

**示例快捷指令**：
- [Unsplash Example](https://www.icloud.com/shortcuts/3e66b6012aae4cb68290143590eca5b1)
- [Fake Weather Example](https://www.icloud.com/shortcuts/bd6b1db2c5ef4a078bd2a9a4f3e0ec09)

### 4.4 Ephemeral（临时）

通过 SwiftBar 的运行快捷指令或 URL Scheme 动态创建的临时菜单项。最适合通知或临时提示。

**URL Scheme 方式**：
```
swiftbar://setephemeralplugin?name=ephemeral_name&content=菜单内容&exitafter=60
```

**参数**：
- `name` — 插件名称（唯一）
- `content` — 插件输出内容（标准格式）
- `exitafter` — 可选，自动退出时间（秒），0 表示不退出

---

## 5. 新增环境变量

SwiftBar 提供了比 xbar 更丰富的环境变量。

| 变量 | 值 | 说明 |
|------|-----|------|
| `SWIFTBAR` | `1` | 总是设置为 1，用于检测是否在 SwiftBar 中运行 |
| `SWIFTBAR_VERSION` | `2.x.x` | SwiftBar 版本号 |
| `SWIFTBAR_BUILD` | 数字 | SwiftBar 构建号 |
| `SWIFTBAR_PLUGINS_PATH` | 路径 | 插件文件夹路径 |
| `SWIFTBAR_PLUGIN_PATH` | 路径 | 当前运行插件的路径 |
| `SWIFTBAR_PLUGIN_CACHE_PATH` | 路径 | 插件专属缓存文件夹 |
| `SWIFTBAR_PLUGIN_DATA_PATH` | 路径 | 插件专属数据文件夹 |
| `SWIFTBAR_PLUGIN_REFRESH_REASON` | 字符串 | 插件刷新原因/触发 |
| `SWIFTBAR_LAUNCH_TIME` | ISO8601 | SwiftBar 启动时间 |
| `OS_APPEARANCE` | `Light` / `Dark` | macOS 外观模式（取代 xbar 的 `XBARDarkMode`） |
| `OS_VERSION_MAJOR` | 数字 | macOS 主版本号（如 14） |
| `OS_VERSION_MINOR` | 数字 | macOS 次版本号 |
| `OS_VERSION_PATCH` | 数字 | macOS 补丁版本号 |
| `OS_LAST_SLEEP_TIME` | ISO8601 | 上次系统休眠时间 |
| `OS_LAST_WAKE_TIME` | ISO8601 | 上次系统唤醒时间 |

**检测是否在 SwiftBar 中运行**：
```bash
if [ -n "$SWIFTBAR" ]; then
  echo "Running in SwiftBar"
else
  echo "Running elsewhere"
fi
```

**检测 macOS 版本**：
```bash
if [ "$OS_VERSION_MAJOR" -ge 14 ]; then
  echo "macOS 14+ | color=green"
else
  echo "macOS < 14 | color=yellow"
fi
```

---

## 6. URL Scheme API（swiftbar://）

SwiftBar 提供了比 xbar 更丰富的 URL Scheme API。

### 可用端点

| 端点 | 参数 | 说明 |
|------|------|------|
| `refreshallplugins` | 无 | 刷新所有已加载的插件 |
| `refreshplugin` | `name` 或 `index` | 按名称或菜单位置刷新插件 |
| `enableplugin` | `name` | 启用插件 |
| `disableplugin` | `name` | 禁用插件 |
| `toggleplugin` | `name` | 切换插件启用/禁用 |
| `addplugin` | `src` | 从 URL 添加插件 |
| `notify` | `plugin`, `title`, `subtitle`, `body`, `href`, `silent` | 显示通知 |
| `setephemeralplugin` | `name`, `content`, `exitafter` | 创建临时插件 |

### 示例

```bash
# 刷新所有插件
open "swiftbar://refreshallplugins"

# 刷新指定插件
open "swiftbar://refreshplugin?name=myplugin"

# 按位置刷新（从 0 开始）
open "swiftbar://refreshplugin?index=0"

# 添加插件
open "swiftbar://addplugin?src=https://example.com/plugin.sh"

# 显示通知
open "swiftbar://notify?plugin=MyPlugin&title=Alert&body=Something happened&silent=true"
```

**提示**：使用 `open -g` 防止命令抢占焦点：
```bash
open -g "swiftbar://refreshallplugins"
```

---

## 7. 其他新增功能

### 7.1 `.swiftbarignore` 文件

在插件文件夹中创建 `.swiftbarignore` 文件，SwiftBar 会忽略其中列出的文件。

**示例**（`.swiftbarignore`）：
```
# 忽略备份文件
*.bak
# 忽略读取me
README.md
# 忽略隐藏文件
._*
```

### 7.2 毫秒级刷新

SwiftBar 的刷新时间支持毫秒（`ms`）。

```bash
# 每 500 毫秒刷新
my-metrics.500ms.sh
```

### 7.3 扩展文件属性（二进制插件）

对于编译型插件，可以使用扩展文件属性添加元数据。

```bash
xattr -w "com.ameba.SwiftBar" "$(cat metadata.txt | base64)" <plugin_file>
```

### 7.4 插件执行行为

| 退出码 | stdout | 菜单栏行为 |
|--------|--------|-----------|
| 0 | 非空 | 正常显示菜单 |
| 0 | 空 | 什么都不显示 |
| 1 | 任意 | 显示错误 ❗ |

### 7.5 Options+Click

按住 Option 键单击插件，会显示完整下拉菜单（包括隐藏的默认项），即使设置了 `swiftbar.hide*`。

### 7.6 隐藏 Preferences

```bash
# 隐藏 SwiftBar 菜单项（所有插件禁用时）
defaults write com.ameba.SwiftBar StealthMode -bool YES

# 禁用 Bash Wrapper
defaults write com.ameba.SwiftBar DisableBashWrapper -bool YES

# 禁用自动 chmod +x
defaults write com.ameba.SwiftBar MakePluginExecutable -bool NO

# 启用开发者模式
defaults write com.ameba.SwiftBar PluginDeveloperMode -bool YES
```

---

## 8. 迁移指南：xbar → SwiftBar

### 自动兼容（无需修改）

以下 xbar 功能在 SwiftBar 中**完全兼容**：
- 插件命名：`{name}.{time}.{ext}`
- 输出格式：第一行 = 菜单栏，`---` = 分隔符
- 参数：`color`（单色）、`href`、`shell`、`terminal`、`refresh`、`alternate`、`dropdown`、`font`、`size`、`length`、`trim`、`image`（单图）、`templateImage`、`emojize`、`ansi`、`disabled`
- 元数据：`<xbar.*>` 全部兼容
- Variables：`<xbar.var>` 完全兼容
- XBARDarkMode → 同时在 SwiftBar 中可用

### 推荐更新（提升体验）

| 旧（xbar） | 新（SwiftBar） | 优势 |
|------------|----------------|------|
| `XBARDarkMode` | `OS_APPEARANCE` | 语义更清晰 |
| `shell=/path` | `bash=/path` | 名称更直观 |
| `color=red` | `color=red,white` | 支持亮/暗双色 |
| `param1=...` | `params=param0=...` | 更简洁的格式 |
| 文件名刷新 | `swiftbar.schedule` | 更灵活的时间调度 |
| 默认菜单项 | `swiftbar.hide*` | 可隐藏默认项 |
| 无插件增强 | `sfimage` / `webview` | macOS 原生体验 |

---

## 9. 完整 SwiftBar 插件示例

```bash
#!/usr/bin/env bash

# <xbar.title>System Monitor</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>SwiftBar User</xbar.author>
# <xbar.author.github>username</xbar.author.github>
# <xbar.desc>Monitor system status with SwiftBar features</xbar.desc>
# <xbar.dependencies>top</xbar.dependencies>
# <xbar.abouturl>https://github.com/username/repo</xbar.abouturl>

# SwiftBar-specific metadata
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.schedule>*/1 * * * *</swiftbar.schedule>

# Dark mode detection
if [ "$OS_APPEARANCE" = "Dark" ]; then
  MENU_COLOR="white"
  BADGE_COLOR="white"
else
  MENU_COLOR="black"
  BADGE_COLOR="black"
fi

# Get CPU usage
cpu=$(top -l 1 -n 0 | awk '/CPU usage/ {print $3}' | tr -d '%')

# Menu bar with SF Symbol
echo "CPU: ${cpu}% | sfimage=cpu | color=${MENU_COLOR} | badge=${cpu}%"

echo "---"

# System info
echo "macOS: ${OS_VERSION_MAJOR}.${OS_VERSION_MINOR}.${OS_VERSION_PATCH}"
echo "SwiftBar: v${SWIFTBAR_VERSION}"
echo "Plugin: ${SWIFTBAR_PLUGIN_PATH}"

echo "---"

# Actions
echo "Open Activity Monitor | bash=open | params=param0=/System/Applications/Utilities/Activity\\ Monitor.app"
echo "Refresh | refresh=true"
```
