
#!/bin/bash
# XMAIL BY RAZOR v0.1

file=$1

regex='[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}'

function ctrl_c(){
    echo -e "\n[!] Exiting...\n"
    exit 1
}

trap ctrl_c SIGINT

if [ ! -f "$file" ]; then
    echo "[!] ERROR: This file doesn't exist."
    echo -e "\nYou can use: XMAIL [ FILE ]\n"
    exit 1
else
    echo "[*] Looking for mails..."
    echo "[*]__________________________________"

    grep -Eio "$regex" "$file" | sort -u
fi

