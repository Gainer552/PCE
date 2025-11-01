#!/bin/bash

# Process Creation Engine (Bash executor)

echo
read -p "Enter process name (e.g., nginx): " PROCNAME
echo
read -p "Path to the Bash script to execute as this process: " SCRIPT
echo

if [[ ! -f "$SCRIPT" ]]; then
    echo "[!] Script not found at: $SCRIPT"
    exit 1
fi

echo "[*] Starting process '$PROCNAME'..."
echo
sleep 1

# Optional: create log message.
logger -t "$PROCNAME" "Starting process from Process Creation Engine"

# Actually run the script, argv[0] so `ps` shows it as $PROCNAME
exec -a "$PROCNAME" /bin/bash "$SCRIPT"
