#!/usr/bin/env bash
bars="▁▂▃▄▅▆▇█"
dict="s/;//g"
for ((i = 0; i < ${#bars}; i++)); do dict="$dict;s/$i/${bars:$i:1}/g"; done
conf="/tmp/waybar_cava.conf"
cat > "$conf" <<EOF
[general]
bars = 12
framerate = 30
[input]
method = pulse
source = auto
[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
EOF
pkill -f "cava -p $conf" 2>/dev/null
cava -p "$conf" | sed -u "$dict"
