#!/bin/bash

export PATH="/opt/homebrew/bin:$PATH"

focused=$(aerospace list-workspaces --focused)
occupied=$(aerospace list-workspaces --monitor all --empty no)

for sid in 1 2 3 4 5 6 7; do
  if [[ "$sid" == "$focused" ]]; then
    sketchybar --set workspace.$sid \
      background.drawing=on \
      label.color=0xff181818
  elif grep -Fxq "$sid" <<<"$occupied"; then
    sketchybar --set workspace.$sid \
      background.drawing=off \
      label.color=0xffeeeeee
  else
    sketchybar --set workspace.$sid \
      background.drawing=off \
      label.color=0xff666666
  fi
done
