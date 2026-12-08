#!/usr/bin/env bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "$SCRIPT_DIR/.env" ]]; then
    echo "Bluetooth configuration not found: .env"
    exit 1
fi

source "$SCRIPT_DIR/.env"

if [[ -z "$MAC_ID" ]]; then
    echo "MAC_ID is not configured."
    exit 1
fi

echo "Turning Bluetooth on..."
bluetoothctl power on || exit 1

sleep 2

echo "Connecting to earbuds..."
bluetoothctl connect "$MAC_ID"

exit