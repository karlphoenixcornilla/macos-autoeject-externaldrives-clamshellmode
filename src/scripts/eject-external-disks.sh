#!/bin/zsh
# This script is built to eject external disks using the built-in unix diskutil command.

# To eject disk given based on diskutil
# @Params none 
# @Output none, but ejects the external disks
eject_external_disks() {

    # To catch incorrect usage, though it's unnecessary
    if [[ $# -ne 0 ]]; then
        echo "Error eject_disk(): expected 0 arguments, got $#" >&2
        return 1
    fi

    local PATTERN='BEGIN { ORS=" " } /^\/dev\/disk[0-9]+ \(external.*/ { print $1 }'

    local external_disks="$(diskutil list | awk $PATTERN)"

    # Early stop if there are no disks detected 
    if [[ ${#external_disks} -le 0 ]]; then

        echo "Error eject_external_disks(): there are no external disks detected"
        return 1
    fi


    # Try catch in the case the diskutil eject fails, I don't know the scenarios yet,
    # but it's best to know for debugging purposes
    if diskutil eject "$external_disks" 2>&1 >/dev/null; then

        echo "Success: ejected $external_disks succesfully"
    else 

        local error_msg="$(diskutil eject $external_disks 2>&1 >/dev/null)"
        echo "Error: $error_msg"
        exit 1
    fi 
}

# Execute the function, then display message
RESULT="$(diskutil list | eject_external_disks)"

echo $RESULT
