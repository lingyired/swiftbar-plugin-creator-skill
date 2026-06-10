# xbar 插件示例

本章包含从简单到复杂的 xbar 插件示例，供参考和学习。

## 简单示例（Simple）

### 示例 1：显示日期和时间

**功能**：在菜单栏显示当前日期和时间，每 30 秒刷新。

**文件**：`date.30s.sh`

```bash
#!/usr/bin/env bash

# <xbar.title>Date and Time</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>Display current date and time</xbar.desc>

date "+%Y-%m-%d %H:%M:%S"
```

**说明**：
- 最基础的插件，只输出一行文本
- 刷新频率：30 秒（文件名中的 `30s`）

---

### 示例 2：显示电池电量

**功能**：在菜单栏显示电池电量百分比，每 1 分钟刷新。

**文件**：`battery.1m.sh`

```bash
#!/usr/bin/env bash

# <xbar.title>Battery Status</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>Display battery percentage</xbar.desc>
# <xbar.dependencies>pmset</xbar.dependencies>

# 获取电池信息（macOS）
battery_info=$(pmset -g batt | grep "InternalBattery" | awk '{print $3}' | tr -d '%;')

# 输出电量百分比
echo "🔋 ${battery_info}%"
```

**说明**：
- 使用 macOS 自带的 `pmset` 命令获取电池信息
- 输出格式：`🔋 85%`

---

### 示例 3：检查网站是否可访问

**功能**：检查网站是否可访问，显示 OK 或 FAIL，点击可打开网站。

**文件**：`website-check.1m.sh`

```bash
#!/usr/bin/env bash

# <xbar.title>Website Check</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>Check if website is accessible</xbar.desc>

# 检查网站（1 秒超时）
curl -m 1 http://example.com -I >/dev/null 2>&1

if [ $? -gt 0 ]; then
  # 网站不可访问
  echo "FAIL | color=red"
else
  # 网站可访问
  echo "OK | color=green"
fi

echo "---"

# 下拉菜单项
echo "Open website | href=https://example.com | color=blue"
echo "Refresh | refresh=true"
```

**说明**：
- 使用 `curl` 检查网站
- 使用参数：`color`、`href`、`refresh`

---

## 中等复杂度示例（Medium）

### 示例 4：显示 GitHub Stars（使用 Variables）

**功能**：显示 GitHub 仓库的 Stars 数，用户可以配置用户名和仓库名。

**文件**：`github-stars.5m.sh`

```bash
#!/usr/bin/env bash

# <xbar.title>GitHub Stars</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>Display GitHub repository stars</xbar.desc>
# <xbar.dependencies>curl, jq</xbar.dependencies>

# <xbar.var>string(VAR_USERNAME="torvalds"): GitHub username.</xbar.var>
# <xbar.var>string(VAR_REPO="linux"): Repository name.</xbar.var>

# 使用 Variables
USERNAME="$VAR_USERNAME"
REPO="$VAR_REPO"

# 调用 GitHub API
api_response=$(curl -s "https://api.github.com/repos/${USERNAME}/${REPO}")

# 提取 Stars 数（需要 jq）
stars=$(echo "$api_response" | jq -r '.stargazers_count')

# 输出
echo "⭐️ ${stars} | href=https://github.com/${USERNAME}/${REPO}"

echo "---"

# 下拉菜单
echo "Open on GitHub | href=https://github.com/${USERNAME}/${REPO}"
echo "Refresh | refresh=true"
```

**说明**：
- 使用 Variables 让用户配置用户名和仓库名
- 调用 GitHub API 获取数据
- 需要依赖：`curl`、`jq`

**安装依赖**：
```bash
brew install jq
```

---

### 示例 5：显示系统负载（多行输出 + 子菜单）

**功能**：在菜单栏显示系统负载，下拉菜单显示详细信息。

**文件**：`system-load.1m.sh`

```bash
#!/usr/bin/env bash

# <xbar.title>System Load</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>Display system load average</xbar.desc>

# 获取系统负载（1 分钟、5 分钟、15 分钟平均值）
load_1min=$(uptime | awk -F'load averages?:' '{print $2}' | awk '{print $1}' | tr -d ',')
load_5min=$(uptime | awk -F'load averages?:' '{print $2}' | awk '{print $2}' | tr -d ',')
load_15min=$(uptime | awk -F'load averages?:' '{print $2}' | awk '{print $3}' | tr -d ',')

# 菜单栏显示（1 分钟负载）
echo "Load: ${load_1min}"

echo "---"

# 下拉菜单：详细信息
echo "System Load Averages"
echo "--1 min: ${load_1min}"
echo "--5 min: ${load_5min}"
echo "--15 min: ${load_15min}"

echo "---"

# 下拉菜单：操作
echo "Open Activity Monitor | shell=open | param1=/Applications/Utilities/Activity\ Monitor.app"
echo "Refresh | refresh=true"
```

**说明**：
- 使用 `uptime` 命令获取系统负载
- 使用子菜单（`--` 前缀）显示详细信息
- 使用 `shell` 参数打开 Activity Monitor

---

## 复杂示例（Complex）

### 示例 6：显示 Spotify 当前播放（使用 Advanced APIs）

**功能**：显示 Spotify 当前播放的歌曲，点击可打开 Spotify，右键可刷新。

**文件**：`spotify-now-playing.10s.sh`

```bash
#!/usr/bin/env bash

# <xbar.title>Spotify Now Playing</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>Display currently playing song on Spotify</xbar.desc>
# <xbar.dependencies>osascript</xbar.dependencies>

# 检查 Spotify 是否运行
if ! pgrep -x "Spotify" >/dev/null; then
  echo "Spotify: Not running | color=gray"
  echo "---"
  echo "Open Spotify | shell=open | param1=/Applications/Spotify.app"
  exit 0
fi

# 使用 AppleScript 获取当前播放信息
track_name=$(osascript -e 'tell application "Spotify" to name of current track')
artist_name=$(osascript -e 'tell application "Spotify" to artist of current track')
playback_status=$(osascript -e 'tell application "Spotify" to player state')

# 菜单栏显示
if [ "$playback_status" = "playing" ]; then
  echo "🎵 ${track_name} - ${artist_name} | color=green"
else
  echo "⏸️  Paused | color=gray"
fi

echo "---"

# 下拉菜单
echo "Now Playing"
echo "--Track: ${track_name}"
echo "--Artist: ${artist_name}"
echo "--Status: ${playback_status}"

echo "---"

# 操作
echo "Open Spotify | shell=open | param1=/Applications/Spotify.app"
echo "Refresh | refresh=true"

# Alternate 项（按住 Option 键显示）
echo "---"
echo "Copy track info | shell=echo | param1=\"${track_name} - ${artist_name}\" | terminal=false"
```

**说明**：
- 使用 `osascript` 调用 AppleScript 控制 Spotify
- 使用 `if` 判断播放状态
- 使用 Alternate 项（`alternate=true`）
- 使用 `terminal=false` 在后台运行

**注意**：
- 需要 Spotify 安装并运行
- 需要辅助功能权限（macOS 系统设置 → 隐私与安全 → 辅助功能）

---

### 示例 7：天气插件（使用 API + Variables）

**功能**：显示当前天气，用户可以配置城市和国家。

**文件**：`weather.30m.py`

```python
#!/usr/bin/env python3

# <xbar.title>Weather</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Your Name</xbar.author>
# <xbar.desc>Display current weather</xbar.desc>
# <xbar.dependencies>python3, requests</xbar.dependencies>

# <xbar.var>string(VAR_CITY="Beijing"): City name.</xbar.var>
# <xbar.var>string(VAR_COUNTRY="China"): Country name.</xbar.var>
# <xbar.var>string(VAR_API_KEY=""): OpenWeatherMap API key.</xbar.var>

import os
import requests
import sys

# 读取 Variables
CITY = os.getenv('VAR_CITY', 'Beijing')
COUNTRY = os.getenv('VAR_COUNTRY', 'China')
API_KEY = os.getenv('VAR_API_KEY', '')

# 检查 API Key
if not API_KEY:
    print("Error: API key not set | color=red")
    print("---")
    print("Please configure API key in plugin settings")
    sys.exit(1)

# 调用 OpenWeatherMap API
url = f"https://api.openweathermap.org/data/2.5/weather?q={CITY},{COUNTRY}&appid={API_KEY}&units=metric&lang=zh_cn"

try:
    response = requests.get(url, timeout=10)
    response.raise_for_status()
    data = response.json()

    # 提取天气信息
    temp = data['main']['temp']
    description = data['weather'][0]['description']
    city_name = data['name']

    # 菜单栏显示
    print(f"🌡️ {temp}°C {description} | href=https://openweathermap.org/city/{data['id']}")

    print("---")

    # 下拉菜单
    print(f"City: {city_name}")
    print(f"Temperature: {temp}°C")
    print(f"Description: {description}")
    print(f"Humidity: {data['main']['humidity']}%")

    print("---")

    print("Refresh | refresh=true")

except requests.exceptions.RequestException as e:
    print(f"Error: {e} | color=red")
    print("---")
    print("Check API key and city name")
    print("Refresh | refresh=true")
```

**说明**：
- 使用 Python 编写（更适合处理 JSON API）
- 使用 Variables 配置城市、国家和 API Key
- 调用 OpenWeatherMap API 获取天气数据
- 需要依赖：`requests`

**安装依赖**：
```bash
pip3 install requests
```

**获取 API Key**：
1. 注册 OpenWeatherMap：https://openweathermap.org/api
2. 获取免费 API Key
3. 在 xbar 插件设置中配置 `VAR_API_KEY`

---

## 总结

- **简单示例**：基础输出、检查状态
- **中等复杂度**：使用 Variables、子菜单
- **复杂示例**：调用 API、使用 Advanced APIs、多语言（Python）
- **SwiftBar 示例**：SF Symbols、亮/暗模式适配、Cron 调度、Streamable 流式插件

> **提示**：SwiftBar 示例详见 `examples/` 目录（`swiftbar_system_monitor.1m.sh`、`swiftbar_streamable_demo.sh`）和 `knowledge-base/07_swiftbar.md`。

在编写自己的插件时，可以参考这些示例，根据需求进行修改和组合。

## SwiftBar 参考示例

除了以上 xbar 通用示例，本 Skill 还包含以下 SwiftBar 特有示例：

- `examples/swiftbar_system_monitor.1m.sh` — 系统监控（SF Symbols + 亮/暗模式 + Cron 调度）
- `examples/swiftbar_streamable_demo.sh` — 实时流式插件（Streamable 类型 + ~~~ 分隔符）

这些示例展示了 SwiftBar 独有特性，**建议新项目参考使用**。

## 参考资料

- SwiftBar GitHub：https://github.com/swiftbar/SwiftBar
- SwiftBar 插件仓库：https://github.com/swiftbar/swiftbar-plugins
- xbar 插件仓库：https://github.com/matryer/xbar-plugins
- xbar GitHub：https://github.com/matryer/xbar
