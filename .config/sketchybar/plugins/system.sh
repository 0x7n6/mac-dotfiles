#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C

#!/bin/bash

export PATH="/opt/homebrew/bin:/usr/bin:/bin:$PATH"
export LC_ALL=C

data=$(macmon pipe -s 1 -i 1000) || exit 1

cpu=$(jq -r '(.cpu_scaled_ratio * 100 | round | tostring) + "%"' <<<"$data")

gpu=$(jq -r '(.gpu_scaled_ratio * 100 | round | tostring) + "%"' <<<"$data")

ram=$(jq -r '(.memory.ram_usage / .memory.ram_total * 100 | round | tostring) + "%"' <<<"$data")

temp=$(jq -r '.temp.cpu_temp_avg | if . == null then "N/A" else (round | tostring) + "°C" end' <<<"$data")

power=$(jq -r '.sys_power | if . == null then "N/A" else ((. * 10 | round) / 10 | tostring) + "W" end' <<<"$data")

disk=$(df -h /System/Volumes/Data | awk 'NR==2 {print $5}')

fan=$(jq -r '
    if (.fans // [] | length) == 0 then "N/A"
    elif all(.fans[]; .rpm == 0) then "OFF"
    else [.fans[].rpm | round | tostring] | join("/")
    end
' <<<"$data")

traffic=$(jq -r '
    def speed:
        if . == null then "N/A"
        elif . >= 1048576 then
            (. / 1048576 * 10 | round / 10 | tostring) + "M"
        elif . >= 1024 then
            (. / 1024 * 10 | round / 10 | tostring) + "K"
        else
            (round | tostring) + "B"
        end;
    "↓" + (.net_in | speed) + " ↑" + (.net_out | speed)
' <<<"$data")

sketchybar --set cpu label="$cpu" \
  --set gpu label="$gpu" \
  --set memory label="$ram" \
  --set temperature label="$temp" \
  --set power label="$power" \
  --set disk label="$disk" \
  --set fan label="$fan" \
  --set traffic label="$traffic"
