#!/usr/bin/env bash

# <xbar.title>GitHub Stars</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Example</xbar.author>
# <xbar.desc>Display GitHub repository stars</xbar.desc>
# <xbar.dependencies>curl, jq</xbar.dependencies>

# <xbar.var>string(VAR_USERNAME="torvalds"): GitHub username.</xbar.var>
# <xbar.var>string(VAR_REPO="linux"): Repository name.</xbar.var>

# Use Variables
USERNAME="$VAR_USERNAME"
REPO="$VAR_REPO"

# Call GitHub API
api_response=$(curl -s "https://api.github.com/repos/${USERNAME}/${REPO}")

# Extract Stars count (requires jq)
stars=$(echo "$api_response" | jq -r '.stargazers_count')

# Output
echo "⭐ ${stars} | href=https://github.com/${USERNAME}/${REPO}"

echo "---"

# Dropdown menu
echo "Open on GitHub | href=https://github.com/${USERNAME}/${REPO}"
echo "Refresh | refresh=true"
