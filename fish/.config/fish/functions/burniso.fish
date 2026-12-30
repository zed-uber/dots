function burniso --description "Write an ISO to a USB drive: burniso <iso> <device>"
    if test (count $argv) -ne 2
        echo "Usage: burniso path/to/image.iso /dev/sdX"
        return 1
    end

    set -l iso $argv[1]
    set -l device $argv[2]

    if not test -f "$iso"
        echo "Error: no such file: $iso"
        return 1
    end
    if not test -b "$device"
        echo "Error: not a block device: $device"
        return 1
    end

    lsblk -o NAME,SIZE,MODEL,TRAN,MOUNTPOINTS "$device"

    # Also keeps the running system's disk safe
    if lsblk -nro MOUNTPOINTS "$device" | string match -qr '\S'
        echo "Error: $device is in use, unmount it first."
        return 1
    end

    read -l -P "Erase everything on $device? [y/N] " confirm
    or return 1
    string match -qi y -- "$confirm"
    or return 1

    sudo dd if="$iso" of="$device" bs=4M status=progress oflag=direct conv=fsync
end
