# Advanced APIs

除了基础的菜单项参数（如 `href`、`color`、`bash` 等），xbar 和 SwiftBar 还提供了一些高级 API，用于实现更复杂的交互和控制。

> **注意**：本章以 xbar 基础 API 为主，SwiftBar 提供了更多增强功能（SF Symbols、WebView、Streamable 等）。详见 `knowledge-base/07_swiftbar.md`。

## 1. URL Scheme 控制 API

通过 URL 可以编程方式控制应用行为。

### xbar（`xbar://`）

### 可用 URL

#### 打开插件

```
xbar://app.xbarapp.com/openPlugin?path=path/to/plugin
```

**用途**：在 xbar 应用中打开指定插件。

**示例**：
```bash
#!/usr/bin/env bash

echo "Open Plugin Settings | shell=open | param1=\"xbar://app.xbarapp.com/openPlugin?path=$(pwd)/$0\""
```

#### 刷新特定插件

```
xbar://app.xbarapp.com/refreshPlugin?path=path/to/plugin
```

**用途**：刷新指定插件（重新运行脚本）。

**示例**：
```bash
#!/usr/bin/env bash

echo "Refresh | shell=open | param1=\"xbar://app.xbarapp.com/refreshPlugin?path=$(pwd)/$0\" | refresh=true"
```

#### 刷新所有插件

```
xbar://app.xbarapp.com/refreshAllPlugins
```

**用途**：刷新所有插件。

**示例**：
```bash
#!/usr/bin/env bash

echo "Refresh All | shell=open | param1=\"xbar://app.xbarapp.com/refreshAllPlugins\""
```

### 在插件中使用 URL Scheme

可以在菜单项的 `bash`/`shell` 参数中调用 `open` 命令来打开 URL。

### SwiftBar URL Scheme（`swiftbar://`）

SwiftBar 提供了更丰富的 URL Scheme，详见 `07_swiftbar.md` 第 6 章。

**常用端点**：

| 端点 | 说明 |
|------|------|
| `swiftbar://refreshallplugins` | 刷新全部 |
| `swiftbar://refreshplugin?name=name` | 刷新指定 |
| `swiftbar://enableplugin?name=name` | 启用插件 |
| `swiftbar://disableplugin?name=name` | 禁用插件 |
| `swiftbar://toggleplugin?name=name` | 切换插件 |
| `swiftbar://addplugin?src=https://...` | 添加插件 |
| `swiftbar://notify?plugin=...&title=...` | 显示通知 |
| `swiftbar://setephemeralplugin?name=...&content=...` | 临时插件 |

**示例**：
```bash
echo "Refresh All | bash=/usr/bin/open params=param0=-g,param1=swiftbar://refreshallplugins"
echo "Notify | bash=/usr/bin/open params=param0=-g,param1=swiftbar://notify?plugin=test&title=Hello&body=World"
```

**示例**：
```bash
#!/usr/bin/env bash

echo "Refresh this plugin | shell=open | param1=\"xbar://app.xbarapp.com/refreshPlugin?path=$(pwd)/$0\""
```

**注意**：
- `$(pwd)` 获取当前工作目录
- `$0` 是脚本自身的路径

## 2. 外观模式检测

xbar 和 SwiftBar 都支持根据系统外观（深色/浅色模式）调整插件行为。

### 环境变量对比

| 平台 | 变量 | 值 |
|------|------|----|
| xbar | `XBARDarkMode` | `true`（深色）/ `false`（浅色）|
| SwiftBar | `OS_APPEARANCE` | `Dark` / `Light` |

### 推荐兼容写法

```bash
#!/usr/bin/env bash

if [ "$OS_APPEARANCE" = "Dark" ] || [ "$XBARDarkMode" = "true" ]; then
  # 深色模式
  echo "Dark Mode | color=white"
  DARK_MODE=true
else
  # 浅色模式
  echo "Light Mode | color=black"
  DARK_MODE=false
fi
```

### 进阶：SwiftBar 颜色参数支持亮/暗双色

SwiftBar 的 `color` 参数支持同时指定亮色和暗色：
```bash
echo "Title | color=black,white"
# 浅色模式显示黑色，深色模式显示白色
```

同样 `image` 也支持双图片：
```bash
echo "Icon | image=${light_icon},${dark_icon}"
```

## 3. 多行菜单项（换行）

在菜单项文本中使用 `\n` 可以实现多行显示。

**示例**：
```bash
#!/usr/bin/env bash

echo "Line 1\nLine 2 | font=Helvetica size=12"

# 或者
echo -e "Line 1\nLine 2 | font=Helvetica size=12"
```

**注意**：
- Bash 中需要使用 `echo -e` 来解析转义字符
- Python 中可以直接使用 `\n`

**Python 示例**：
```python
#!/usr/bin/env python3

print("Line 1\nLine 2 | font=Helvetica size=12")
```

## 4. 动态刷新（编程方式）

除了在文件名中定义刷新频率（如 `plugin.1m.sh`），还可以在插件运行时动态触发刷新。

### 方法 1：使用 `refresh=true` 参数

在菜单项中添加 `refresh=true`，点击后会刷新插件。

**示例**：
```bash
#!/usr/bin/env bash

echo "Click to refresh | refresh=true"
```

### 方法 2：使用 xbar URL

通过 `shell=open` + `xbar://` URL 刷新插件。

**示例**：
```bash
#!/usr/bin/env bash

echo "Refresh | shell=open | param1=\"xbar://app.xbarapp.com/refreshPlugin?path=$(pwd)/$0\""
```

### 方法 3：结合 `shell` 和 `refresh`

运行脚本后自动刷新。

**示例**：
```bash
#!/usr/bin/env bash

echo "Run and refresh | shell=/path/to/script.sh | refresh=true"
```

## 5. 调用插件自身

在菜单项中调用插件自身（重新运行插件脚本）。

### 使用 `shell=$0`

`$0` 是脚本自身的路径。

**示例**：
```bash
#!/usr/bin/env bash

echo "Refresh | shell=$0 | refresh=true"
```

**注意**：
- 如果插件需要参数，可以使用 `param1`、`param2` 等传递

**示例（带参数）**：
```bash
#!/usr/bin/env bash

action="$1"

if [ "$action" = "toggle" ]; then
  # 切换某种状态
  touch /tmp/plugin-toggle
fi

if [ -f /tmp/plugin-toggle ]; then
  echo "ON | color=green"
else
  echo "OFF | color=red"
fi

echo "---"
echo "Toggle | shell=$0 | param1=toggle | refresh=true"
```

## 6. 使用 `alternate` 实现按住 Option 键显示替代项

使用 `alternate=true` 参数可以标记一个菜单项为上一个菜单项的"替代项"。按住 Option 键时会显示替代项，释放后恢复。

**示例**：
```bash
#!/usr/bin/env bash

echo "Normal: ON | color=green"
echo "Alternate: OFF | color=red alternate=true"
```

**效果**：
- 正常显示："Normal: ON"（绿色）
- 按住 Option 键显示："Alternate: OFF"（红色）

**用途**：
- 显示额外信息（如详细路径、PID 等）
- 提供快捷操作（如按住 Option 键显示高级选项）

## 7. 子菜单（嵌套菜单）

使用 `--` 前缀可以创建子菜单。每多两个短横线，多一级子菜单。

**示例**：
```bash
#!/usr/bin/env bash

echo "Menu"
echo "---"
echo "Item 1"
echo "--Subitem 1.1"
echo "----Subitem 1.1.1"
echo "Item 2"
echo "--Subitem 2.1"
echo "--Subitem 2.2"
echo "Item 3"
```

**效果**：
```
Menu
├── Item 1
│   └── Subitem 1.1
│       └── Subitem 1.1.1
├── Item 2
│   ├── Subitem 2.1
│   └── Subitem 2.2
└── Item 3
```

**子菜单项也可以带参数**：
```bash
#!/usr/bin/env bash

echo "Menu"
echo "---"
echo "--Subitem | color=blue | href=https://example.com"
```

## 8. 截断长文本（`length` 参数）

使用 `length` 参数可以截断菜单项文本到指定字符数，并在末尾添加 `…`，同时添加完整文本的 tooltip。

**语法**：`length=字符数`

**示例**：
```bash
#!/usr/bin/env bash

long_text="This is a very long text that should be truncated"
echo "${long_text} | length=20"
```

**效果**：
- 显示："This is a very lo…"
- Tooltip（鼠标悬停）："This is a very long text that should be truncated"

## 9. 禁用菜单项（`disabled` 参数）

使用 `disabled=true` 可以使菜单项变灰并禁用点击。

**示例**：
```bash
#!/usr/bin/env bash

echo "Available | color=green"
echo "---"
echo "Unavailable | disabled=true | color=gray"
```

## 10. 隐藏菜单项（`dropdown=false`）

使用 `dropdown=false` 可以使菜单项只在菜单栏显示，不显示在下拉菜单中。配合循环显示多个菜单栏文本时很有用。

**示例**：
```bash
#!/usr/bin/env bash

# 只在菜单栏循环显示，不在下拉菜单中显示
echo "Text 1 | dropdown=false"
echo "Text 2 | dropdown=false"
echo "Text 3 | dropdown=false"
echo "---"
echo "Dropdown item 1"
echo "Dropdown item 2"
```

**效果**：
- 菜单栏循环显示："Text 1" → "Text 2" → "Text 3"
- 下拉菜单显示："Dropdown item 1"、"Dropdown item 2"

## 完整示例（结合多个 Advanced APIs）

```bash
#!/usr/bin/env bash

# <xbar.title>Advanced Example</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Example Author</xbar.author>
# <xbar.desc>Demo of advanced APIs</xbar.desc>

# 根据深色模式显示不同颜色
if [ "$XBARDarkMode" = "true" ]; then
  COLOR="white"
else
  COLOR="black"
fi

# 菜单栏显示（循环）
echo "Item 1 | dropdown=false color=$COLOR"
echo "Item 2 | dropdown=false color=$COLOR"
echo "---"

# 下拉菜单
echo "Normal item | color=green"
echo "Alternate item | color=red alternate=true"

echo "---"

# 子菜单
echo "Options"
echo "--Refresh | shell=$0 | refresh=true"
echo "--Open Settings | shell=open | param1=\"xbar://app.xbarapp.com/openPlugin?path=$(pwd)/$0\""

echo "---"

# 长文本截断
long_text="This is a very long text that demonstrates the length parameter"
echo "${long_text} | length=30"

echo "---"

# 禁用项
echo "Unavailable | disabled=true | color=gray"

echo "---"

# 点击打开链接
echo "Open website | href=https://xbarapp.com | color=blue"
```

## 参考资料

- xbar GitHub：https://github.com/matryer/xbar
- xbar 插件仓库：https://github.com/matryer/xbar-plugins
