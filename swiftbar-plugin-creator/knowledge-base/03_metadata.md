# 插件元数据（Metadata）

元数据（Metadata）是插件源文件中的注释，用于描述插件信息。这些信息会被 xbar/SwiftBar 应用和网站读取，用于展示和分类插件。

> **兼容性**：SwiftBar 完全兼容 xbar 的 `<xbar.*>` 元数据格式，并增加了 SwiftBar 专有元数据（`<swiftbar.*>`）。详见 `knowledge-base/07_swiftbar.md` 第 3 章。

## 元数据格式

元数据使用 **XML 风格的注释标签** 格式：

```
# <xbar.title>插件标题</xbar.title>
# <xbar.version>版本号</xbar.version>
# <xbar.author>作者名</xbar.author>
...
```

**重要**：
- 注释字符可以是任何语言适合的注释符号（`#`、`//`、`--` 等）
- 标签必须单独占一行
- 标签格式：`<xbar.字段名>值</xbar.字段名>`

## 必需元数据字段

### 1. `xbar.title` - 插件标题

插件的名称。

**示例**：
```bash
# <xbar.title>Battery Status</xbar.title>
```

### 2. `xbar.version` - 插件版本

插件的版本号，建议使用 `v` 前缀。

**示例**：
```bash
# <xbar.version>v1.0</xbar.version>
```

### 3. `xbar.author` - 作者

作者列表，多个作者用逗号分隔（主要作者在前）。

**示例**：
```bash
# <xbar.author>Mat Ryer, John Doe</xbar.author>
```

### 4. `xbar.author.github` - GitHub 用户名

作者的 GitHub 用户名列表（不带 `@`），多个用逗号分隔。

**示例**：
```bash
# <xbar.author.github>matryer,johndoe</xbar.author.github>
```

### 5. `xbar.desc` - 插件描述

简短描述插件的功能。

**示例**：
```bash
# <xbar.desc>Display battery status in menu bar</xbar.desc>
```

## 可选元数据字段

### 6. `xbar.image` - 插件预览图

托管插件预览图的 URL（最好是可以公开访问的）。

**示例**：
```bash
# <xbar.image>https://example.com/preview.png</xbar.image>
```

### 7. `xbar.dependencies` - 依赖

插件依赖的列表，逗号分隔。

**示例**：
```bash
# <xbar.dependencies>python,requests,node</xbar.dependencies>
```

### 8. `xbar.abouturl` - 关于页面 URL

插件详细介绍页面的绝对 URL。

**示例**：
```bash
# <xbar.abouturl>https://example.com/about-plugin</xbar.abouturl>
```

## Variables 元数据（用户配置）

使用 `<xbar.var>` 标签定义用户可配置变量。这些变量会在 xbar 应用中显示为配置项，用户输入的值会作为环境变量传递给插件。

### 语法

```
# <xbar.var>type(VAR_NAME="默认值"): 描述 [选项]</xbar.var>
```

**字段说明**：
- `type` - 变量类型（`string`、`number`、`boolean`、`select`）
- `VAR_NAME` - 变量名（会成为环境变量，`VAR_` 前缀会在 UI 中格式化为空格分隔的标签）
- `默认值` - 初始值
- `描述` - 变量的简短描述
- `[选项]` - 仅 `select` 类型需要，逗号分隔的选项列表

### 示例

```bash
# <xbar.var>string(VAR_NAME="Mat Ryer"): Your name.</xbar.var>
# <xbar.var>number(VAR_COUNTER=1): A counter.</xbar.var>
# <xbar.var>boolean(VAR_VERBOSE=true): Whether to be verbose or not.</xbar.var>
# <xbar.var>select(VAR_STYLE="normal"): Which style to use. [small, normal, big]</xbar.var>
```

### 在插件中使用 Variables

定义的变量名会成为环境变量，可以在插件中直接使用。

**示例**：
```bash
#!/usr/bin/env bash

# <xbar.var>string(VAR_NAME="World"): Your name.</xbar.var>

echo "Hello, ${VAR_NAME}"
```

**注意**：环境变量的值始终是字符串。

## 完整元数据示例

```bash
#!/usr/bin/env bash

# <xbar.title>Battery Status</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Mat Ryer</xbar.author>
# <xbar.author.github>matryer</xbar.author.github>
# <xbar.desc>Display battery percentage and status</xbar.desc>
# <xbar.image>https://example.com/battery-preview.png</xbar.image>
# <xbar.dependencies>pmset</xbar.dependencies>
# <xbar.abouturl>https://github.com/matryer/xbar-plugins</xbar.abouturl>

# <xbar.var>string(VAR_FORMAT="percentage"): Display format. [percentage, time, both]</xbar.var>

# 插件逻辑开始
pmset -g batt | grep "InternalBattery" | awk '{print $3}' | tr -d '%;'
```

## 旧版元数据格式（不推荐）

旧版格式使用简单的注释，不支持 Variables：

```bash
# Battery Status
# v1.0
# Mat Ryer
# matryer
# Display battery percentage and status
# https://example.com/preview.png
# pmset
# https://github.com/matryer/xbar-plugins
```

**建议**：使用新格式（XML 风格标签），功能更强大。

## Variables 存储位置

Variables 的值存储在插件旁边的 JSON 文件中。

**文件命名**：`插件文件名.vars.json`

**示例**：
- 插件：`tail.5s.sh`
- Variables 文件：`tail.5s.sh.vars.json`

**内容示例**：
```json
{
  "VAR_FILE": "./001-tail.5s.sh",
  "VAR_LINES": 15
}
```

可以通过编程方式修改这些 JSON 文件来调整变量值，修改后使用 xbar URL 控制 API 刷新插件。

## SwiftBar 专有元数据

SwiftBar 在兼容 `<xbar.*>` 的基础上，增加了以下专有元数据标签。

### 隐藏默认菜单项

```bash
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.hideLastUpdated>true</swiftbar.hideLastUpdated>
# <swiftbar.hideDisablePlugin>true</swiftbar.hideDisablePlugin>
# <swiftbar.hideSwiftBar>true</swiftbar.hideSwiftBar>
```

**用途**：创建一个"纯净"的插件菜单，只显示你的插件内容。按住 Option + 单击插件可以临时显示被隐藏的默认菜单项。

### Cron 调度

使用 Cron 表达式代替文件名中的时间间隔。

```bash
# 每小时的第 1、16、31、46 分钟执行
# <swiftbar.schedule>01,16,31,46 * * * *</swiftbar.schedule>

# 多个时间（用 | 分隔）
# <swiftbar.schedule>1 * * * *|2 * * * *</swiftbar.schedule>
```

### 插件类型

```bash
# 标记为 Streamable 类型
# <swiftbar.type>streamable</swiftbar.type>
```

### 完整 SwiftBar 元数据示例

```bash
# <xbar.title>My Plugin</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>SwiftBar plugin with all features</xbar.desc>

# SwiftBar-specific
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.schedule>*/5 * * * *</swiftbar.schedule>
```

## 参考资料

- SwiftBar 元数据详解：`knowledge-base/07_swiftbar.md`
- Variables 详解：https://xbarapp.com/docs/2021/03/14/variables-in-xbar.html
- 示例插件仓库：https://github.com/matryer/xbar-plugins
