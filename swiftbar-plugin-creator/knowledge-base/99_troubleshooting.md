# xbar 插件故障排除指南

本章介绍 xbar 插件开发和运行中的常见问题及解决方法。

## 1. 插件不显示

### 可能原因 1：插件不可执行

**解决方法**：
```bash
chmod +x ~/Library/Application\ Support/xbar/plugins/your-plugin.1m.sh
```

### 可能原因 2：刷新频率格式错误

文件名格式：`{name}.{time}.{ext}`

**正确的时间格式**：
- `10s` - 10 秒
- `1m` - 1 分钟
- `2h` - 2 小时
- `1d` - 1 天

**错误示例**：
- `plugin.60s.sh`（应该是 `plugin.1m.sh`）
- `plugin.1.5h.sh`（不支持小数）

### 可能原因 3：Shebang 错误

**正确示例**：
```bash
#!/usr/bin/env bash
#!/usr/bin/env python3
```

**错误示例**：
```bash
#!bin/bash  # 缺少前导 /
#!usr/bin/env bash  # 缺少前导 /
```

---

## 2. 插件显示错误输出

### 可能原因 1：脚本有语法错误

**解决方法**：手动运行插件，查看错误信息。

```bash
~/Library/Application\ Support/xbar/plugins/your-plugin.1m.sh
```

### 可能原因 2：依赖缺失

**解决方法**：检查元数据中的 `xbar.dependencies`，安装缺失的依赖。

**示例**：
```bash
# 插件需要 jq
brew install jq
```

### 可能原因 3：权限不足

**解决方法**：某些操作需要管理员权限。

**示例**：
```bash
# 插件需要访问系统日志
sudo ~/Library/Application\ Support/xbar/plugins/your-plugin.1m.sh
```

---

## 3. 菜单项点击无反应

### 可能原因 1：`shell` 路径错误

**解决方法**：使用绝对路径，或 `$0` 引用插件自身。

**错误示例**：
```bash
echo "Refresh | shell=./refresh.sh"  # 相对路径可能不工作
```

**正确示例**：
```bash
echo "Refresh | shell=$0 | refresh=true"  # 使用 $0
echo "Open | shell=/path/to/script.sh"  # 使用绝对路径
```

### 可能原因 2：`terminal=false` 但脚本需要 Terminal

**解决方法**：设置 `terminal=true`，或确保脚本不需要 Terminal 输入。

**示例**：
```bash
# 需要 Terminal 输入
echo "Run | shell=/path/to/script.sh | terminal=true"

# 不需要 Terminal 输入
echo "Run | shell=/path/to/script.sh | terminal=false"
```

---

## 4. Variables 不工作

### 可能原因 1：Variables 元数据格式错误

**正确格式**：
```bash
# <xbar.var>string(VAR_NAME="default"): Description.</xbar.var>
```

**常见错误**：
- 缺少 `<xbar.var>` 标签
- 类型错误（如 `stringg` 应该是 `string`）
- 变量名不包含 `VAR_` 前缀（虽然可以工作，但不推荐）

### 可能原因 2：Variables 值未更新

**解决方法**：修改 `.vars.json` 文件后，刷新插件。

```bash
open "xbar://app.xbarapp.com/refreshPlugin?path=/path/to/plugin"
```

### 可能原因 3：环境变量值是字符串

**注意**：即使定义时是 `number` 或 `boolean`，环境变量的值始终是字符串。

**示例**：
```bash
#!/usr/bin/env bash

# <xbar.var>number(VAR_COUNT=1): A counter.</xbar.var>

# 错误：直接计算
# count=$VAR_COUNT + 1  # 这会失败

# 正确：转换为数字
count=$((VAR_COUNT + 1))
echo "Count: $count"
```

---

## 5. 图片不显示

### 可能原因 1：图片未正确 base64 编码

**解决方法**：确保使用 `base64` 命令正确编码。

```bash
icon_base64=$(base64 -i ~/icon.png)
echo "Icon | templateImage=${icon_base64}"
```

### 可能原因 2：图片分辨率不正确

**解决方法**：使用 144 DPI 分辨率（36x36 像素）支持 Retina 显示屏。

### 可能原因 3：`templateImage` 包含非黑色/透明像素

**解决方法**：`templateImage` 只能包含黑色和透明像素。如果需要彩色图片，使用 `image` 参数。

---

## 6. Python 插件不工作

### 可能原因 1：Shebang 格式错误

**正确格式**：
```python
#!/usr/bin/env python3
```

**错误格式**：
```python
#!usr/bin/python3  # 缺少前导 /
#!bin/env python3  # 缺少前导 /
```

### 可能原因 2：打印 Unicode 字符但需要设置编码

**解决方法**：在脚本开头设置编码。

```python
#!/usr/bin/env python3

import sys
import io

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding='utf-8')

print("中文")
```

### 可能原因 3：依赖未安装

**解决方法**：安装缺失的 Python 包。

```bash
pip3 install requests
```

---

## 7. 查看 xbar 日志

如果以上方法都无法解决问题，可以查看 xbar 日志。

**步骤**：
1. 打开 xbar
2. 点击菜单栏 xbar 图标 → Preferences
3. 点击 "Open Logs"

**日志位置**：
```
~/Library/Logs/xbar/xbar.log
```

---

## 8. 常见问题 FAQ

### Q1：如何在插件中使用代理？

**A**：在插件中设置 `http_proxy` 和 `https_proxy` 环境变量。

```bash
#!/usr/bin/env bash

export http_proxy="http://proxy.example.com:8080"
export https_proxy="http://proxy.example.com:8080"

curl https://api.example.com
```

### Q2：如何在插件中访问钥匙串（Keychain）？

**A**：使用 `security` 命令。

```bash
#!/usr/bin/env bash

# 从钥匙串读取密码
password=$(security find-generic-password -a "myaccount" -w)
```

### Q3：如何调试插件？

**A**：手动运行插件，查看输出和错误信息。

```bash
~/Library/Application\ Support/xbar/plugins/your-plugin.1m.sh
```

也可以在插件中添加调试输出：

```bash
#!/usr/bin/env bash

# 调试输出到文件
echo "Debug: VAR_NAME=${VAR_NAME}" >> /tmp/xbar-debug.log

echo "Hello, ${VAR_NAME}"
```

### Q4：插件运行太慢，如何优化？

**A**：
1. 减少刷新频率（修改文件名中的时间）
2. 使用缓存（将结果保存到文件，下次读取缓存）
3. 优化脚本逻辑（避免不必要的命令调用）

**示例（使用缓存）**：
```bash
#!/usr/bin/env bash

cache_file="/tmp/xbar-cache.txt"
cache_expire=60  # 缓存 60 秒

# 检查缓存是否存在且未过期
if [ -f "$cache_file" ] && [ $(($(date +%s) - $(stat -f %m "$cache_file"))) -lt $cache_expire ]; then
  # 使用缓存
  cat "$cache_file"
else
  # 重新获取数据并缓存
  data=$(curl -s https://api.example.com/data)
  echo "$data" | tee "$cache_file"
fi
```

---

## 参考资料

- xbar GitHub：https://github.com/matryer/xbar
- xbar 插件仓库：https://github.com/matryer/xbar-plugins
- xbar 官方文档：https://xbarapp.com/docs
