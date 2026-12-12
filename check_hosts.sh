#!/bin/bash

verifica_ip() {
    local host="$1"
    local ip="$2"
    local dns_server="$3"

    local dns_ip
    dns_ip=$(nslookup "$host" "$dns_server" 2>/dev/null | awk '/^Address: / {print $2}' | tail -n 1)

    if [[ -n "$dns_ip" && "$dns_ip" != "$ip" ]]; then
        echo "Bogus IP for $host in /etc/hosts! (DNS $dns_server: $dns_ip)"
    fi
}

DNS_SERVER="${1:-8.8.8.8}"

cat /etc/hosts | while read -r ip host rest; do
    if [[ -z "$ip" || "$ip" == \#* ]]; then
        continue
    fi

    verifica_ip "$host" "$ip" "$DNS_SERVER"
done
