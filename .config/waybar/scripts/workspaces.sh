#!/usr/bin/env zsh
# One workspace button: hidden unless persistent, existing or focused; listens to Hyprland events.
# Usage: workspaces.sh <id>
# Output (one line per relevant event): waybar JSON {text, class}

ID=$1
PERSISTENT=(1 2 3)
SOCKET="$XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock"

emit() {
    local ws mons
    ws=$(hyprctl workspaces -j)
    mons=$(hyprctl monitors -j)

    local focused visible exists windows
    focused=$(jq --argjson id "$ID" 'any(.[]; .focused and .activeWorkspace.id == $id)' <<<"$mons")
    visible=$(jq --argjson id "$ID" 'any(.[]; .activeWorkspace.id == $id)' <<<"$mons")
    exists=$(jq --argjson id "$ID" 'any(.[]; .id == $id)' <<<"$ws")
    windows=$(jq --argjson id "$ID" 'any(.[]; .id == $id and .windows > 0)' <<<"$ws")

    if (( ! ${PERSISTENT[(Ie)$ID]} )) && [[ $focused == false && $exists == false ]]; then
        echo '{"text": ""}'
        return
    fi

    local class=empty
    if [[ $focused == true ]]; then class=focused
    elif [[ $visible == true ]]; then class=visible
    elif [[ $windows == true ]]; then class=occupied
    fi
    echo "{\"text\": \"$ID\", \"class\": \"$class\"}"
}

emit

zmodload zsh/net/socket
zsocket "$SOCKET" || exit 1
fd=$REPLY
while IFS= read -r line <&$fd; do
    case ${line%%>>*} in
        workspace|workspacev2|focusedmon|focusedmonv2|openwindow|closewindow|movewindow|movewindowv2|createworkspace|destroyworkspace)
            emit ;;
    esac
done
