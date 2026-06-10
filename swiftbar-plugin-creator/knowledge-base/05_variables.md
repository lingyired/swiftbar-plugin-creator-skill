# Variables in xbar

Variables 是 xbar 插件的用户配置机制。通过在元数据中定义 Variables，可以让用户在使用插件时输入自定义值（如 API Key、用户名、显示选项等）。

## 使用场景

Variables 适用于：
- **API Keys 或 Tokens**：插件需要访问外部服务时的认证信息
- **样式或展示选项**：让用户选择显示格式、颜色、数量等
- **用户偏好**：让用户可以自定义插件行为

## 定义 Variables

在插件的元数据中使用 `<xbar.var>` 标签定义 Variables。

### 语法

```
# <xbar.var>type(VAR_NAME="默认值"): 描述 [选项]</xbar.var>
```

**字段说明**：
- `type` - 变量类型
  - `string` - 字符串
  - `number` - 数字
  - `boolean` - 布尔值（`true`/`false`）
  - `select` - 下拉选择
- `VAR_NAME` - 变量名
  - 会成为环境变量
  - 如果前缀是 `VAR_`，xbar 会在 UI 中将 `_` 转换为空格，格式化为友好的标签
  - **建议**：始终使用 `VAR_` 前缀
- `默认值` - 初始值（必须是字符串格式，即使是 number 或 boolean）
- `描述` - 变量的简短描述，会显示为标签
- `[选项]` - 仅 `select` 类型需要，逗号分隔的选项列表

### 示例

```bash
# <xbar.var>string(VAR_NAME="Mat Ryer"): Your name.</xbar.var>
# <xbar.var>number(VAR_COUNTER=1): A counter.</xbar.var>
# <xbar.var>boolean(VAR_VERBOSE=true): Verbose or not?</xbar.var>
# <xbar.var>select(VAR_STYLE="normal"): Which style to use. [small, normal, big]</xbar.var>
```

## 在插件中使用 Variables

定义的 `VAR_NAME` 会成为环境变量，可以在插件中直接读取。

**重要**：环境变量的值**始终是字符串**，即使定义时是 `number` 或 `boolean` 类型。

### Bash 示例

```bash
#!/usr/bin/env bash

# <xbar.var>string(VAR_NAME="World"): Your name.</xbar.var>

echo "Hello, ${VAR_NAME}"
```

### Python 示例

```python
#!/usr/bin/env python3

import os

name = os.getenv('VAR_NAME', 'World')
print(f"Hello, {name}")
```

### 处理布尔值

```bash
#!/usr/bin/env bash

# <xbar.var>boolean(VAR_VERBOSE=true): Verbose or not?</xbar.var>

if [ "$VAR_VERBOSE" = "true" ]; then
  echo "Verbose mode enabled"
else
  echo "Verbose mode disabled"
fi
```

### 处理数字

```bash
#!/usr/bin/env bash

# <xbar.var>number(VAR_COUNTER=1): A counter.</xbar.var>

# 环境变量是字符串，需要转换为数字
count=$((VAR_COUNTER + 1))
echo "Count: $count"
```

### 处理 select 类型

```bash
#!/usr/bin/env bash

# <xbar.var>select(VAR_STYLE="normal"): Which style to use. [small, normal, big]</xbar.var>

case "$VAR_STYLE" in
  "small")
    echo "Small style"
    ;;
  "normal")
    echo "Normal style"
    ;;
  "big")
    echo "Big style"
    ;;
esac
```

## Variables 存储

Variables 的值存储在插件旁边的 JSON 文件中。

### 文件命名规则

**格式**：`插件文件名.vars.json`

**示例**：
- 插件：`tail.5s.sh`
- Variables 文件：`tail.5s.sh.vars.json`

### 文件内容示例

```json
{
  "VAR_FILE": "./001-tail.5s.sh",
  "VAR_LINES": 15
}
```

**注意**：
- 键名是 Variables 名称（如 `VAR_FILE`）
- 值始终是字符串（即使定义时是 number 或 boolean）

### 编程方式修改 Variables

可以通过修改 JSON 文件来编程方式调整 Variables 值。

**步骤**：
1. 修改 `.vars.json` 文件
2. 使用 xbar URL 控制 API 刷新插件

**示例（Bash）**：
```bash
#!/usr/bin/env bash

# 修改 VAR_LINES 为 20
echo '{"VAR_FILE":"./001-tail.5s.sh","VAR_LINES":"20"}' > tail.5s.sh.vars.json

# 刷新插件
open "xbar://app.xbarapp.com/refreshPlugin?path=$(pwd)/tail.5s.sh"
```

## xbar URL 控制 API

可以通过 `xbar://` URL 控制 xbar 行为。

### 可用 URL

1. **打开插件**
   ```
   xbar://app.xbarapp.com/openPlugin?path=path/to/plugin
   ```

2. **刷新特定插件**
   ```
   xbar://app.xbarapp.com/refreshPlugin?path=path/to/plugin
   ```

3. **刷新所有插件**
   ```
   xbar://app.xbarapp.com/refreshAllPlugins
   ```

### 在插件中使用

```bash
#!/usr/bin/env bash

echo "Refresh plugin | shell=open | param1=\"xbar://app.xbarapp.com/refreshPlugin?path=$(pwd)/$0\""
```

## 最佳实践

1. **使用 `VAR_` 前缀**
   - xbar 会自动将 `VAR_` 前缀的变量名格式化为友好的标签（如 `VAR_MY_NAME` → "My Name"）

2. **提供有意义的默认值和描述**
   - 帮助用户理解 Variables 的用途

3. **对于敏感信息（如 API Keys），使用 `string` 类型**
   - 不要硬编码在插件代码中

4. **在插件中处理缺失的 Variables**
   - 使用默认值或显示错误提示

**示例**：
```bash
#!/usr/bin/env bash

# <xbar.var>string(VAR_API_KEY=""): API key for accessing the service.</xbar.var>

if [ -z "$VAR_API_KEY" ]; then
  echo "Error: API key not set | color=red"
  echo "---"
  echo "Please configure API key in plugin settings"
  exit 1
fi

# 使用 API key
curl -H "Authorization: Bearer $VAR_API_KEY" https://api.example.com/data
```

## 为什么使用 Variables 的插件更可能被推荐

xbar 团队在决定推荐哪些插件时，会优先考虑使用现代 xbar 功能的插件。

**原因**：
- 表明插件最近被测试和验证过
- 表明维护者仍然活跃
- 提供更好的用户体验（用户可配置）

**建议**：为你的插件添加 Variables，提升用户体验和被发现的机会。

## 参考资料

- Variables 官方文档：https://xbarapp.com/docs/2021/03/14/variables-in-xbar.html
- xbar GitHub：https://github.com/matryer/xbar
