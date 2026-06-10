#!/usr/bin/env python3

# <xbar.title>Weather</xbar.title>
# <xbar.version>v1.0</xbar.version>
# <xbar.author>Example</xbar.author>
# <xbar.desc>Display current weather</xbar.desc>
# <xbar.dependencies>python3, requests</xbar.dependencies>

# <xbar.var>string(VAR_CITY="Beijing"): City name.</xbar.var>
# <xbar.var>string(VAR_COUNTRY="China"): Country name.</xbar.var>
# <xbar.var>string(VAR_API_KEY=""): OpenWeatherMap API key.</xbar.var>

import os
import requests
import sys

# Read Variables
CITY = os.getenv('VAR_CITY', 'Beijing')
COUNTRY = os.getenv('VAR_COUNTRY', 'China')
API_KEY = os.getenv('VAR_API_KEY', '')

# Check API Key
if not API_KEY:
    print("Error: API key not set | color=red")
    print("---")
    print("Please configure API key in plugin settings")
    sys.exit(1)

# Call OpenWeatherMap API
url = f"https://api.openweathermap.org/data/2.5/weather?q={CITY},{COUNTRY}&appid={API_KEY}&units=metric&lang=zh_cn"

try:
    response = requests.get(url, timeout=10)
    response.raise_for_status()
    data = response.json()

    # Extract weather info
    temp = data['main']['temp']
    description = data['weather'][0]['description']
    city_name = data['name']

    # Menu bar display
    print(f"🌡️ {temp}°C {description} | href=https://openweathermap.org/city/{data['id']}")

    print("---")

    # Dropdown menu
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
