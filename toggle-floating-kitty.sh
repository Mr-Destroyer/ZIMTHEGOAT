#!/usr/bin/env sh

class="floating-kitty"
hidden_workspace="special:floatingkitty"

client_json=$(hyprctl clients -j | jq -r --arg class "$class" 'map(select(.class == $class)) | first // empty')

if [ -n "$client_json" ]; then
    address=$(printf '%s\n' "$client_json" | jq -r '.address')
    workspace=$(printf '%s\n' "$client_json" | jq -r '.workspace.name')

    if [ "$workspace" = "$hidden_workspace" ]; then
        current_workspace=$(hyprctl activeworkspace -j | jq -r '.name')
        hyprctl dispatch movetoworkspacesilent "$current_workspace,address:$address"
        hyprctl dispatch focuswindow "address:$address"
        hyprctl dispatch centerwindow
    else
        hyprctl dispatch movetoworkspacesilent "$hidden_workspace,address:$address"
    fi
else
    hyprctl dispatch exec "kitty --class $class"
fi
