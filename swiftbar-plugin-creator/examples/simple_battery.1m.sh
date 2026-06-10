#!/usr/bin/env bash

# <xbar.title>Battery Status</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Example</xbar.author>
# <xbar.desc>Display battery percentage</xbar.desc>
# <xbar.dependencies>pmset</xbar.dependencies>

# Get battery info (macOS)
battery_info=$(pmset -g batt | grep "InternalBattery" | awk '{print $3}' | tr -d '%;')

# Output battery percentage
echo "🔋 ${battery_info}%"
