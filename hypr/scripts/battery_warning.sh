#!/bin/zsh

# Get battery status
battery_info=$(upower -i /org/freedesktop/UPower/devices/battery_BAT0)
percentage=$(echo "$battery_info" | grep "percentage" | awk '{print $2}' | sed 's/%//')
state=$(echo "$battery_info" | grep "state" | awk '{print $2}')

# Check if battery is discharging and below 20%
if [ "$state" = "discharging" ] && [ "$percentage" -lt 20 ]; then
    notify-send "Low Battery" "Your battery is at ${percentage}%" -u critical
fi
