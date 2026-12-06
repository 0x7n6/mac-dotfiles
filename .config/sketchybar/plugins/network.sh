#!/bin/bash

iface=$(route -n get default 2>/dev/null |
  awk '/interface:/ {print $2; exit}')

if [[ -n "$iface" ]]; then
  sketchybar --set "$NAME" label="$iface"
else
  sketchybar --set "$NAME" label="OFF"
fi
