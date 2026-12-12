#!/bin/bash

cat /etc/hosts | while read -r ip host rest; do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    dns_ip=$(nslookup "$host" 2>/dev/null | awk '/^Address: / {print $2}' | tail -n 1)

    if [[ -n "$dns_ip" && "$dns_ip" != "$ip" ]]; then
        echo "Bogus IP for $host in /etc/hosts!"
    fi
done
