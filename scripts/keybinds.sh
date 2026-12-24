#!/usr/bin/env bash

hyprctl binds -j | jq -r '
  .[] |
  (
    (
      (if (.modmask / 64 | floor % 2) == 1 then ["SUPER"] else [] end) +
      (if (.modmask / 4 | floor % 2) == 1 then ["CTRL"] else [] end) +
      (if (.modmask / 8 | floor % 2) == 1 then ["ALT"] else [] end) +
      (if (.modmask / 1 | floor % 2) == 1 then ["SHIFT"] else [] end) +
      [.key]
    ) | join(" + ")
  ) as $combo |
  (
    if (.description // "") != "" then
      .description
    else
      "\(.dispatcher // "") \(.arg // "")"
    end
  ) as $label |
  "\($combo)\t→  \($label)"
' | column -t -s $'\t' | wofi --dmenu --prompt "Keybinds" --insensitive
