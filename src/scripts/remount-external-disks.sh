# This script remounts the ejected external disks that are still connected to the system so that there's no need to replug the disk back.

# To remount all the ejected external disks
# @Parameters none
# @Output none, but remounts the external disks
remount_external_disks() {
    # 1. Find the external disks using diskutil, grab their dirs in dev
    # 2. Check their mounting status, skip if mounted
    # 3. Mount ejected external disks

    # To ensure no parameters are passed
    if [[ $# -ne 0 ]]; then
        echo "Error: expected 0 arguments, got $#"
        return 1
    fi

    local PATTERN='BEGIN { ORS=" " } /^\/dev\/disk[0-9]+ \(external.*/ { print $1 }'

    external_disks=$(diskutil list | awk "$PATTERN")

    echo $external_disks

}

result=$(remount_external_disks)
echo $result
