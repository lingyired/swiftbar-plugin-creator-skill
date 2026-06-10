#!/usr/bin/env bash

# <xbar.title>SwiftBar Streamable Counter</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>SwiftBar Example</xbar.author>
# <xbar.author.github>swiftbar</xbar.author.github>
# <xbar.desc>Demonstrates SwiftBar streamable plugin type (~~~ separator)</xbar.desc>

# <swiftbar.type>streamable</swiftbar.type>
# <swiftbar.hideAbout>true</swiftbar.hideAbout>
# <swiftbar.hideRunInTerminal>true</swiftbar.hideRunInTerminal>
# <swiftbar.hideDisablePlugin>true</swiftbar.hideDisablePlugin>

# Streamable plugin: runs indefinitely, uses ~~~ to update menu in real-time

count=0

while true; do
  count=$((count + 1))

  # Menu bar
  echo "Count: ${count} | sfimage=number.circle.fill"

  echo "---"

  # Dropdown
  echo "Demo of Streamable Plugin | disabled=true"
  echo "Counter value: ${count}"
  echo "Last updated: $(date '+%H:%M:%S')"

  echo "---"

  echo "Reset | bash=$0 | terminal=false"
  echo "Stop | bash=killall | params=param0=$(basename "$0") | terminal=false"

  # Wait 2 seconds
  sleep 2

  # Tell SwiftBar to update the menu
  echo "~~~"
done
