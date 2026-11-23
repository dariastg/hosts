#!/bin/bash

$1 = nume host, $2 = adresă IP, $3 = server DNS
verifica_ip() {
    local host_name="$1"
    local local_ip="$2"
    local dns_server="$3"

    DNS specificat
    local resolved_ip
    resolved_ip=$(nslookup "$host_name" "$dns_server" 2>/dev/null | awk '/^Address: / { print $2 }' | tail -n1)

    if [[ -n "$resolved_ip" && "$local_ip" != "$resolved_ip" ]]; then
        echo "Bogus IP for $host_name in /etc/hosts! (Local: $local_ip, DNS [$dns_server]: $resolved_ip)"
    fi
}

DNS_SERVER="8.8.8.8"

while read -r ip name rest; do
    [[ -z "$ip" || "$ip" =~ ^# || "$ip" == : ]] && continue
    verifica_ip "$name" "$ip" "$DNS_SERVER"
done < /etc/hosts#!/bin/bash

while read -r ip name rest; do
    [[ -z "$ip" || "$ip" =~ ^# || "$ip" == *:* ]] && continue

    resolved_ip=$(nslookup "$name" 2>/dev/null | awk '/^Address: / { print $2 }' | tail -n1)

    if [[ -n "$resolved_ip" && "$ip" != "$resolved_ip" ]]; then
        echo "Bogus IP for $name in /etc/hosts! (Local: $ip, DNS: $resolved_ip)"
    fi
done < /etc/hosts
