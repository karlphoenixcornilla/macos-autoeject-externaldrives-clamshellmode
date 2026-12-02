#!/bin/zsh

# This script remounts the ejected external disks that are still connected to the system so that there's no need to replug the disk back.

# To remount all the ejected external disks
# @Parameters none
# @Output none, but remounts the external disks
remount_external_disks() {

    # To ensure no parameters are passed
    if [[ $# -ne 0 ]]; then
        echo "Error: expected 0 arguments, got $#"
        return 1
    fi

    local PATTERN='BEGIN { ORS=" " } /^\/dev\/disk[0-9]+ \(external.*/ { print $1 }'

    local external_disks="$(diskutil list | awk "$PATTERN")"


    # To dismount each connected external disk, if any
    if [[ "$external_disks" ]]; then

        local external_disks=(${=external_disks})

        for disk in "${external_disks[@]}"; do

            local REGEX="^${disk}.*"
            local IS_MOUNTED="$(grep -E \'$REGEX\' <<< mount)"

            if [[ ! $IS_MOUNTED ]]; then
                diskutil mountDisk "$disk" 2>&1 >/dev/null
                echo "Success: successfully mounted $disk"
            else
                echo "Fail: $disk is not ejected"
            fi
        done

        return 0       
    fi

    echo "Error: there are no external disks connected"

    return 1
}

RESULT="$(remount_external_disks)"

echo "$RESULT"
