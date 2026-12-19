#!/bin/bash

#sudo mount -t ntfs-3g /dev/sda3 /mnt/usb

function format_mac() {
    echo "$1" | tr '[:lower:]' '[:upper:]' | sed 's/../&:/g; s/:$//'
}


if ! command -v hivexsh >/dev/null 2>&1; then
    echo "Install hivex first."
    exit 1
fi

HIVE="${1:?Usage: $0 /path/to/SYSTEM adapter_mac device_mac}"

if [[ ! -f "$HIVE" ]]; then
    echo "SYSTEM hive not found: $HIVE"
    exit 1
fi

adapter_mac="${2:?Usage: $0 /path/to/SYSTEM adapter_mac device_mac}"
device_mac="${3:?Usage: $0 /path/to/SYSTEM adapter_mac device_mac}"

formatted_adapter_mac=$(format_mac "$adapter_mac")
formatted_device_mac=$(format_mac "$device_mac")

DIR="/var/lib/bluetooth/$formatted_adapter_mac/$formatted_device_mac"
sudo mkdir $DIR


###
### HIVE key extraction
###
echo "Connecting to the hive..."

result=$(
    hivexsh "$HIVE" <<EOF
cd ControlSet001\Services\BTHPORT\Parameters\Keys
cd $adapter_mac
lsval
EOF
)

printf 'Found key: %s\n' "$result" |
    grep -i "$device_mac"

KEY=$(echo "$result" | sed -n 's/^[^=]*=hex(3)://p' | tr -d ',')

###
### Writing pairing key to adapter/device/info
###

sudo sed -i '/^\[LinkKey\]/,/^\[/{ /^\[LinkKey\]/d; /^\[/!d; }' "$DIR/info"

echo "Writing to $DIR/info"

sudo tee "$DIR/info" >/dev/null <<EOF
[LinkKey]
Key=$KEY
Type=4
PINLength=0
EOF
sudo chmod 600 "$DIR/info"

###
### Restarting bluetooth service and connecting to the device
###

echo "Restarting bluetooth service..."
sudo systemctl restart bluetooth
sleep 1
bluetoothctl connect $formatted_device_mac
