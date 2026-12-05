#!/usr/bin/env bash
# Ícone do Spotify: verde tocando, apagado parado/fechado
icon="󰓇"
status=$(playerctl -p spotify status 2>/dev/null)
case "$status" in
  Playing) cls="playing" ;;
  Paused)  cls="paused" ;;
  *)       cls="off" ;;
esac
tip=$(playerctl -p spotify metadata --format '{{artist}} - {{title}}' 2>/dev/null | sed 's/\\/\\\\/g; s/"/\\"/g')
[ -z "$tip" ] && tip="Spotify"
printf '{"text":"%s","class":"%s","tooltip":"%s"}\n' "$icon" "$cls" "$tip"
