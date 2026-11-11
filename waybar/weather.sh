#!/usr/bin/env bash

# 1. Fetch condition name and temperature separated by a pipe
raw=$(curl -s --connect-timeout 3 "wttr.in/Wiry?format=%C|%t")
[ -z "$raw" ] && echo " N/A" && exit 1

# 2. Extract variables cleanly
condition=$(echo "$raw" | cut -d'|' -f1 | tr '[:upper:]' '[:lower:]')
temp=$(echo "$raw" | cut -d'|' -f2)

# 3. Match using condition words (wrapped in quotes to handle spaces!)
case "$condition" in
    *sunny*|*clear*) icon="1" ;;
    *cloudy*|*overcast*|*partly*) icon="1" ;;
    *rain*|*drizzle*|*shower*) icon="󰱋" ;;
    *thunder*|*storm*) icon="1" ;;
    *snow*|*flurry*) icon="11" ;;
    *fog*|*mist*) icon="1" ;;
    *) icon="1" ;; # Fallback icon if no match
esac

echo "$icon $temp"

