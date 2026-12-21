# 18 · Wireshark y lectura de una captura

**Antes de leer** · ¿Cómo separarías una conversación concreta del resto del tráfico?

Wireshark permite examinar paquetes capturados en una interfaz o guardados en un archivo PCAP o PCAPNG. La lista superior resume paquetes, el panel de detalles desglosa las capas y el panel de bytes muestra su representación.

Un **filtro de captura** limita lo que se guarda. Un **filtro de visualización** selecciona lo que ves en una captura ya disponible. Si excluyes datos al capturar, cambiar después el filtro de visualización no los recupera.

| Filtro de visualización | Qué selecciona |
| --- | --- |
| `arp` | Mensajes ARP |
| `icmp or icmpv6` | Mensajes ICMP de ambas versiones |
| `ip.addr == 192.168.56.102` | Paquetes IPv4 con esa dirección en algún extremo |
| `ip.src == 192.168.56.101 && tcp.dstport == 22` | Tráfico de esa IPv4 hacia TCP 22 |
| `tcp.flags.syn == 1 && tcp.flags.ack == 0` | SYN sin ACK, incluidas posibles retransmisiones |
| `dns.flags.response == 1` | Respuestas que Wireshark decodifica como DNS |
| `tcp.stream eq 0` | La conversación TCP numerada como 0 en esa captura |

## Práctica pendiente en Anthwatch

**Objetivo** · Documentar una comunicación breve entre cliente y servidor sin instalar otra VM. Solo se necesita que esas dos máquinas estén encendidas. Usa exclusivamente tu red de laboratorio.

1. Comprueba en ambas VM las direcciones con `ip -br address`. Si han cambiado, adapta los valores del ejercicio.
2. En el cliente consulta `ip route get 192.168.56.102`. Anota interfaz y dirección de origen.
3. Si tcpdump está disponible, abre una terminal del cliente y ejecuta el primer comando. En otra terminal del mismo cliente ejecuta el segundo. Detén la captura con Ctrl+C al terminar, incluso si hay menos de cuatro paquetes.

```bash
sudo tcpdump -ni enp0s8 -s 96 -c 4 -w /tmp/anthwatch-icmp.pcap 'icmp and host 192.168.56.102'
```

```bash
ping -c 2 192.168.56.102
```

4. Abre el PCAP en Wireshark del anfitrión tras copiarlo por un medio autorizado. También puedes leerlo en Ubuntu con `sudo tcpdump -nn -r /tmp/anthwatch-icmp.pcap`. El límite de 96 bytes puede recortar la carga útil.
5. Registra hora, origen, destino, tipo ICMP, identificador y secuencia. Si faltan respuestas, documenta lo observado sin inventar el motivo.

Conserva el resultado en Anthwatch tras revisarlo. Bastará con una tabla o una captura anonimizada. Publicar un PCAP completo puede revelar información ajena al ejercicio.

## Repaso sin apuntes

¿Cómo emparejarías cada petición con su respuesta y qué necesitarías después para evaluar el servicio SSH?

[Referencia técnica · Wireshark · Filtros](https://www.wireshark.org/docs/wsug_html_chunked/ChWorkDisplayFilterSection.html)

[Índice de redes](README.md) · [17 · Wi-Fi y seguridad inalámbrica](17-wifi.md)
