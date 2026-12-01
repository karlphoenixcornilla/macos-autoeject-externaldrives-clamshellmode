# This bash script is built to eject external drives using the built-in unix diskutil command.

# To eject disk given based on diskutil
# @Params none 
# @Output none, but ejects the external disks
eject_disk() {
    if [[ $# -ne 0 ]]; then
        echo "Error eject_disk(): expected 0 arguments, got $#" >&2
        return 1
    fi

    PATTERN='$1 ~ /^\/dev\/disk[0-9]+ \(external/ { print $1 }'

    external_drives=`diskutil list | awk "$PATTERN"`

    echo $external_drives
}


DRIVES=`eject_disk`

echo $DRIVES
