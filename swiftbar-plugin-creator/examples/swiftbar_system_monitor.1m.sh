#!/usr/bin/env bash

# <xbar.title>SwiftBar System Monitor</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>SwiftBar Example</xbar.author>
# <xbar.author.github>swiftbar</xbar.author.github>
# <xbar.desc>System monitor with SwiftBar-specific features</xbar.desc>
# <xbar.dependencies>top</xbar.dependencies>

# SwiftBar-specific metadata
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.hideLastUpdated>true</swiftbar.hideLastUpdated>
# <swiftbar.schedule>*/1 * * * *</swiftbar.schedule>

# Dual-color based on appearance (SwiftBar feature)
if [ "$OS_APPEARANCE" = "Dark" ]; then
  MENU_COLOR="white"
else
  MENU_COLOR="black"
fi

# Get system info
cpu=$(top -l 1 -n 0 2>/dev/null | awk '/CPU usage/ {print $3}' | tr -d '%')
mem=$(vm_stat 2>/dev/null | awk '/Pages active/ {print $3}' | tr -d '.')

# Menu bar - SF Symbol + badge (SwiftBar-only features)
echo "CPU: ${cpu:-?}% | sfimage=cpu color=${MENU_COLOR} badge=${cpu:-?}%"

echo "---"

# System details
echo "macOS: ${OS_VERSION_MAJOR:-?}.${OS_VERSION_MINOR:-?}.${OS_VERSION_PATCH:-?}"

# Plugin info
if [ -n "$SWIFTBAR" ]; then
  echo "SwiftBar: v${SWIFTBAR_VERSION:-?} | tooltip=Running in SwiftBar"
  echo "Plugin: $(basename "${SWIFTBAR_PLUGIN_PATH:-unknown}")"
  echo "Refresh: ${SWIFTBAR_PLUGIN_REFRESH_REASON:-unknown}"
else
  echo "xbar compatible mode"
fi

echo "---"

# Actions
echo "Open Activity Monitor | bash=/usr/bin/open params=param0=/System/Applications/Utilities/Activity\\ Monitor.app | terminal=false"
echo "Refresh | refresh=true"
