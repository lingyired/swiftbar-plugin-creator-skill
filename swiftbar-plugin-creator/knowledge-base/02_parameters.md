# 插件参数（Parameters）

使用 `|` 分隔符可以为菜单项添加各种参数，实现颜色、链接、快捷键、点击事件等。

> **SwiftBar 增强**：SwiftBar 完全兼容 xbar 以下所有参数，并增加了更多功能。
> 详见 `knowledge-base/07_swiftbar.md` → 第 1 章「新增参数」和第 2 章「增强参数」。

## 参数语法

```
菜单文本 | 参数1=值1 参数2=值2
```

**示例**：
```bash
echo "Open website | href=https://xbarapp.com | color=red | key=CmdOrCtrl+o"
```

## 支持的所有参数

### 1. `key` - 快捷键

为菜单项添加快捷键。

**语法**：`key=组合键`

**修饰键**：
- `CmdOrCtrl` - Command (macOS) 或 Ctrl (其他系统)
- `OptionOrAlt` - Option (macOS) 或 Alt (其他系统)
- `shift` - Shift
- `ctrl` - Control
- `super` - Command (macOS) 或 Windows Key (其他系统)

**特殊键**：
- `tab`, `plus`, `return`, `escape`, `space`
- `f1`-`f12`
- `up`, `down`, `left`, `right`

**示例**：
```bash
echo "Open | key=shift+k"
echo "Copy | key=CmdOrCtrl+c"
echo "Help | key=OptionOrAlt+h"
```

**组合键**：使用 `+` 连接多个修饰键
```bash
echo "Special | key=CmdOrCtrl+shift+s"
```

### 2. `href` - 点击打开链接

使菜单项可点击，点击后打开 URL。

**语法**：`href=URL`

**示例**：
```bash
echo "Open xbar website | href=https://xbarapp.com"
echo "Search Google | href=https://google.com/search?q=xbar"
```

### 3. `color` - 文字颜色

改变菜单项的文字颜色。

**语法**：`color=颜色名称` 或 `color=#十六进制`

**支持的颜色名称**：
- `red`, `green`, `blue`, `yellow`, `orange`, `purple`, `gray`, `black`, `white` 等

**示例**：
```bash
echo "Error | color=red"
echo "Success | color=#00ff00"
echo "Warning | color=#ffaa00"
```

### 4. `font` - 字体

改变菜单项的字体。

**语法**：`font=字体名称`

**示例**：
```bash
echo "Special font | font=UbuntuMono-Bold"
echo "Custom | font=HelveticaNeue-Thin"
```

### 5. `size` - 字体大小

改变菜单项的字体大小。

**语法**：`size=数字`

**示例**：
```bash
echo "Big text | size=16"
echo "Small text | size=10"
```

### 6. `shell` / `bash` - 点击运行脚本

使菜单项点击后运行一个脚本（可以在 Terminal 中或后台）。

**语法**：
- xbar：`shell=脚本路径`
- SwiftBar：`bash=脚本路径`（推荐）+ 兼容 `shell`

**示例**：
```bash
# 通用
bash echo "Open home folder | bash=open | params=param0=~/"

# 调用插件自身
echo "Refresh | bash=$0 | refresh=true"

# 调用外部脚本 (SwiftBar 推荐方式)
echo "Run script | bash=/path/to/script.sh | params=param0=--verbose,param1=arg2"

# 兼容 xbar 方式
echo "Run script (xbar) | shell=/path/to/script.sh | param1=arg1 | param2=arg2"
```

**如果脚本不可执行**，需要指定解释器：
```bash
echo "Run Ruby script | bash=/usr/bin/ruby | params=param0=/path/to/script.rb"
```

### 7. `param1`,`param2` / `params` - 脚本参数

为 `bash`/`shell` 指定的脚本传递参数。

**语法**：
- xbar：`param1=值1 param2=值2 ...`
- SwiftBar（推荐）：`params=param0=值,param1=值,...`

**示例**：
```bash
# SwiftBar 推荐（新格式）
echo "Run with args | bash=/path/to/script.sh | params=param0=--verbose,param1=output.txt"

# xbar 兼容（旧格式）
echo "Run with args | shell=/path/to/script.sh | param1=--verbose | param2=output.txt"
```

> **SwiftBar 增强**：SwiftBar 还支持 `sfimage`、`sfcolor`、`sfconfig`、`md`、`sfsize`、`tooltip`、`badge`、`checked`、`webview`、`shortcut`、`stdin` 等独有参数。详见 `07_swiftbar.md`。

### 8. `terminal` - 是否在 Terminal 中运行

控制 `shell` 指定的脚本是否在 Terminal 中运行。

**语法**：`terminal=true` 或 `terminal=false`

**示例**：
```bash
# 在 Terminal 中运行（可以看到输出）
echo "Run in Terminal | shell=/path/to/script.sh | terminal=true"

# 在后台运行（不打开 Terminal）
echo "Run in background | shell=/path/to/script.sh | terminal=false"
```

### 9. `refresh` - 点击后刷新插件

使菜单项点击后刷新插件（重新运行脚本）。

**语法**：`refresh=true`

**示例**：
```bash
echo "Refresh now | refresh=true"

# 结合 shell 使用：运行脚本后刷新
echo "Run and refresh | shell=/path/to/script.sh | refresh=true"
```

### 10. `dropdown` - 控制是否显示在下拉菜单中

控制菜单项是否显示在下拉菜单中（可以用来只在菜单栏显示，不在下拉菜单中显示）。

**语法**：`dropdown=true` 或 `dropdown=false`

**示例**：
```bash
# 只在菜单栏显示，不在下拉菜单中显示
echo "Cycling text | dropdown=false"

# 默认行为：同时显示在菜单栏和下拉菜单中
echo "Menu and dropdown | dropdown=true"
```

### 11. `length` - 截断文本长度

将菜单项文本截断到指定字符数，并在末尾添加 `…`，同时添加完整文本的 tooltip。

**语法**：`length=字符数`

**示例**：
```bash
echo "Very long text that should be truncated | length=10"
# 显示："Very long..."
```

### 12. `trim` - 是否去除首尾空格

控制是否去除菜单项文本的首尾空格。

**语法**：`trim=true` 或 `trim=false`（默认 `true`）

**示例**：
```bash
echo "  Padded text  | trim=false"  # 保留空格
echo "  Padded text  | trim=true"   # 去除空格（默认）
```

### 13. `alternate` - Alternate 菜单项

标记一个菜单项为上一个菜单项的 alternate（按住 Option 键时显示）。

**语法**：`alternate=true`

**示例**：
```bash
echo "Normal item"
echo "Alternate item | alternate=true"
# 正常显示："Normal item"
# 按住 Option 键显示："Alternate item"
```

### 14. `templateImage` - 模板图片（状态栏）

设置菜单项图片（模板模式，适用于状态栏图标）。图片数据必须是 base64 编码的字符串，且只能包含黑色和透明像素。Alpha 通道可用于调整黑色内容的不透明度。这是设置状态栏图片的推荐方式。

**要求**：
- 图片数据：base64 编码
- 颜色：只能包含黑色和透明像素
- 分辨率：144 DPI（支持 Retina 显示屏）

**语法**：`templateImage=base64编码的图片数据`

**示例**：
```bash
# 假设 icon_base64 包含 base64 编码的图片数据
echo "Icon | templateImage=${icon_base64}"
```

### 15. `image` - 图片（菜单项）

设置菜单项图片。图片数据必须是 base64 编码的字符串。

**要求**：
- 图片数据：base64 编码
- 分辨率：144 DPI（支持 Retina 显示屏）
- 格式：macOS 支持的任何图片格式

**语法**：`image=base64编码的图片数据`

**示例**：
```bash
echo "Item with image | image=${image_base64}"
```

### 16. `emojize` - 是否解析 emoji

控制是否将 GitHub 风格的 `:mushroom:` 解析为 🍄。

**语法**：`emojize=true` 或 `emojize=false`（默认 `true`）

**示例**：
```bash
echo ":mushroom: | emojize=true"   # 显示为 🍄
echo ":mushroom: | emojize=false"  # 显示为 :mushroom:
```

### 17. `ansi` - 是否解析 ANSI 转义码

控制是否解析 ANSI 转义码（用于颜色、粗体等终端样式）。

**语法**：`ansi=true` 或 `ansi=false`（默认 `true`）

**示例**：
```bash
echo "\033[31mRed text\033[0m | ansi=true"   # 显示为红色
echo "\033[31mRed text\033[0m | ansi=false"  # 显示为原始文本
```

### 18. `disabled` - 禁用菜单项

使菜单项变灰并禁用点击。

**语法**：`disabled=true`

**示例**：
```bash
echo "Unavailable | disabled=true | color=gray"
```

## 组合参数示例

```bash
#!/usr/bin/env bash

# 带颜色、链接和快捷键的菜单项
echo "Open xbar | href=https://xbarapp.com | color=blue | key=CmdOrCtrl+o"

# 带颜色和点击事件的菜单项
echo "Refresh | shell=$0 | refresh=true | color=green"

# 带图标和文本的菜单项
icon_base64=$(base64 -i ~/icon.png)
echo "With icon | templateImage=${icon_base64}"

# 组合多个参数
echo "Complex item | color=red | size=14 | font=Helvetica-Bold | href=https://example.com | key=shift+c"
```

## 完整示例插件

### xbar 通用

```bash
#!/usr/bin/env bash

# 检查网站是否可访问
curl -m 1 http://example.com -I >/dev/null 2>&1

if [ $? -gt 0 ]; then
  echo "FAIL | color=red"
else
  echo "OK | color=green"
fi

echo "---"
echo "Show Graphs | color=#123def href=http://example.com/graph?foo=bar"
echo "Show KPI Report | color=purple href=http://example.com/report"
echo "Refresh | refresh=true | color=blue"
```

### SwiftBar 增强版（使用 SwiftBar 独有参数）

```bash
#!/usr/bin/env bash

# <xbar.title>SwiftBar Enhanced</xbar.title>
# <xbar.version>v1.0</xbar.version>

# 根据外观模式切换颜色（SwiftBar）
if [ "$OS_APPEARANCE" = "Dark" ]; then
  FONT_COLOR="white"
else
  FONT_COLOR="black"
fi

# 菜单栏 - 使用 SF Symbol
echo "Status | sfimage=staroflife.fill color=${FONT_COLOR}"

echo "---"

# 带徽章和提示
cat /tmp/data 2>/dev/null && echo "Data loaded | checked=true tooltip=Last updated: $(date)" || echo "No data | color=gray"

# 内嵌 WebView
echo "Live Chart | href=https://example.com/chart webview=true webvieww=600 webviewh=400"

# 系统级快捷键
echo "Open Settings | shortcut=CMD+OPTION+S bash=/usr/bin/open params=param0=/System/Preferences"

# 亮/暗双色
echo "Status | color=${FONT_COLOR},white"
```
