#!/usr/bin/env bash
# Ejecutar como usuario normal en anthwatch-client. Solo tráfico ICMP del par documentado.
set -euo pipefail
umask 077
export LC_ALL=C TZ=UTC
for cmd in ip tcpdump ping timeout sudo sha256sum; do
    command -v "$cmd" >/dev/null || { echo "Falta $cmd" >&2; exit 1; }
done
src=192.168.56.101
dst=192.168.56.102
iface=enp0s8
route=$(ip -4 route get "$dst")
if [[ " $route " != *" dev $iface "* || " $route " != *" src $src "* || " $route " == *" via "* ]]; then
    echo "La ruta no coincide con la red documentada de Anthwatch. Revisar DHCP e interfaz." >&2
    exit 1
fi
sudo -v
dir=$(mktemp -d "$HOME/anthwatch-icmp.XXXXXXXX")
cd "$dir"
echo "Directorio local: $dir"
filter="icmp and host $src and host $dst and (icmp[0] = 8 or icmp[0] = 0)"
printf '%s\n%s\n%s\n' "$(date -u +%FT%TZ)" "$route" "$filter" > contexto.txt
sudo -n timeout -s INT 8s tcpdump -p -U -i "$iface" -nn -s 0 -w - "$filter" > icmp.pcap 2> captura.log &
pid=$!
for i in {1..40}; do
    grep -q 'listening on' captura.log && break
    kill -0 "$pid" 2>/dev/null || break
    sleep 0.1
done
if ! grep -q 'listening on' captura.log; then
    cat captura.log >&2
    wait "$pid" || true
    exit 1
fi
ping_rc=0
ping -n -I "$src" -c 2 -W 1 "$dst" > ping.txt 2>&1 || ping_rc=$?
printf 'ping_exit=%s\n' "$ping_rc" >> contexto.txt
rc=0
wait "$pid" || rc=$?
cat captura.log
if [[ $rc != 0 && $rc != 124 ]]; then exit "$rc"; fi
tcpdump -nn -tttt -r icmp.pcap > paquetes-utc.txt
sha256sum icmp.pcap > SHA256SUMS
cat ping.txt paquetes-utc.txt
if [[ ! -s paquetes-utc.txt ]]; then echo "Captura sin paquetes. Revisar contexto.txt y captura.log." >&2; exit 1; fi
