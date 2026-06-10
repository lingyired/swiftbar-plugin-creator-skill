# 编写 xbar 插件指南

## 基础结构

一个 xbar 插件就是一个可执行脚本，输出格式化文本到标准输出。

### 最小示例

```bash
#!/usr/bin/env bash
date
```

保存为 `date.1m.sh`，放到 `~/Library/Application Support/xbar/plugins/`，然后：
```bash
chmod +x ~/Library/Application\ Support/xbar/plugins/date.1m.sh
```

### 完整示例（多行输出）

```bash
#!/usr/bin/env bash

# 菜单栏显示（第一行）
date

# 下拉菜单内容（--- 之后）
echo "---"

# 下拉菜单项
echo "用户名: $USER"
echo "用户 ID: $(id -u)"
```

## 输出格式详解

### 1. 菜单栏文本（第一行）

脚本输出的**第一行**会显示在菜单栏上。

```bash
#!/usr/bin/env bash
echo "Hello World"
```

如果输出多行（没有 `---`），xbar 会**循环显示**这些行。

```bash
#!/usr/bin/env bash
echo "One"
echo "Two"
echo "Three"
# 菜单栏会循环显示：One → Two → Three → One → ...
```

### 2. 下拉菜单（`---` 分隔符）

在输出中插入一行 `---`（单独一行），之后的内容会显示在下拉菜单中。

```bash
#!/usr/bin/env bash
echo "Status"
echo "---"
echo "Item 1"
echo "Item 2"
```

**效果**：
- 菜单栏显示 "Status"
- 点击后下拉显示 "Item 1"、"Item 2"

### 3. 子菜单（`--` 前缀）

以 `--` 开头的行会成为子菜单项。每多两个短横线，多一级子菜单。

```bash
#!/usr/bin/env bash
echo "Menu"
echo "---"
echo "Item 1"
echo "--Subitem 1.1"
echo "----Subitem 1.1.1"
echo "Item 2"
echo "--Subitem 2.1"
```

### 4. 参数化输出（`|` 分隔符）

使用 `|` 可以为菜单项添加参数（颜色、链接、快捷键、点击事件等）。

**语法**：
```
菜单文本 | 参数1=值1 参数2=值2
```

**示例**：
```bash
#!/usr/bin/env bash
echo "Open website | href=https://xbarapp.com | color=red | key=CmdOrCtrl+o"
echo "Open home folder | shell=open | param1=~/"
echo "App version: v1.0 | disabled=true | size=10"
```

## 完整示例（带参数）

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
```

## 最佳实践

1. **始终使用 Shebang**
   - 推荐使用 `#!/usr/bin/env bash` 而不是 `#!/bin/bash`
   - 这样可以兼容不同系统（如 macOS 和 Linux）

2. **确保插件可执行**
   ```bash
   chmod +x your-plugin.1m.sh
   ```

3. **添加 PATH（如果需要）**
   ```bash
   export PATH='/usr/local/bin:/usr/bin:$PATH'
   ```

4. **支持 Retina 显示屏**
   - 如果使用图片，使用 144 DPI 分辨率（36x36 像素）
   - 参考：https://github.com/matryer/xbar/issues/314

5. **处理多语言输出**
   ```bash
   export LANG="es_ES.UTF-8"  # 西班牙语示例
   ```

6. **调用插件自身**
   ```bash
   # 在菜单项中使用 shell=$0 来调用插件自身
   echo "Refresh | shell=$0 | refresh=true"
   ```

## 依赖管理

如果插件依赖外部工具或库，在元数据中添加：

```bash
# <xbar.dependencies>python,requests</xbar.dependencies>
```

并在使用说明中告知用户如何安装依赖。

## 调试技巧

1. **手动运行插件**
   ```bash
   ~/Library/Application\ Support/xbar/plugins/your-plugin.1m.sh
   ```

2. **查看 xbar 日志**
   - 打开 xbar → Preferences → Open Logs

3. **测试输出格式**
   - 直接运行脚本，检查输出是否符合预期
