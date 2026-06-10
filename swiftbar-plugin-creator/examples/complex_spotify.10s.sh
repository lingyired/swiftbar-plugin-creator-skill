#!/usr/bin/env bash

# <xbar.title>Spotify Now Playing</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Example</xbar.author>
# <xbar.desc>Display currently playing song on Spotify</xbar.desc>
# <xbar.dependencies>osascript</xbar.dependencies>

# Check if Spotify is running
if ! pgrep -x "Spotify" >/dev/null; then
  echo "Spotify: Not running | color=gray"
  echo "---"
  echo "Open Spotify | shell=open | param1=/Applications/Spotify.app"
  exit 0
fi

# Use AppleScript to get current track info
track_name=$(osascript -e 'tell application "Spotify" to name of current track')
artist_name=$(osascript -e 'tell application "Spotify" to artist of current track')
playback_status=$(osascript -e 'tell application "Spotify" to player state')

# Menu bar display
if [ "$playback_status" = "playing" ]; then
  echo "🎵 ${track_name} - ${artist_name} | color=green"
else
  echo "⏸️ Paused | color=gray"
fi

echo "---"

# Dropdown menu
echo "Now Playing"
echo "--Track: ${track_name}"
echo "--Artist: ${artist_name}"
echo "--Status: ${playback_status}"

echo "---"

# Actions
echo "Open Spotify | shell=open | param1=/Applications/Spotify.app"
echo "Refresh | refresh=true"

# Alternate item (hold Option key to show)
echo "---"
echo "Copy track info | shell=echo | param1=\"${track_name} - ${artist_name}\" | terminal=false"
