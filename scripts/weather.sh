#!/usr/bin/env bash
temp=$(curl -sf --max-time 10 'wttr.in/?format=%t' | sed 's/+//; s/C//')
echo "${temp:-?°}"
