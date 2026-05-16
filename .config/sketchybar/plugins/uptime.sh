#!/bin/bash

# Get the uptime string and extract only the time portion
# Example: "up 1 day, 6:15" -> "1 day, 6:15"
UPTIME=$(uptime | awk -F'up ' '{print $2}' | awk -F', ' '{print $1}' | sed 's/user.*//; s/load.*//')
sketchybar --set $NAME label="$UPTIME"
