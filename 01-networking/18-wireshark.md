# 18 · Wireshark y lectura de una captura

¿Qué filtro permite aislar una conversación?

Wireshark permite examinar paquetes capturados en una interfaz o guardados en un archivo PCAP o PCAPNG. La lista superior resume paquetes, el panel de detalles desglosa las capas y el panel de bytes muestra su representación.

Un **filtro de captura** limita lo que se guarda. Un **filtro de visualización** selecciona lo que aparece en una captura ya disponible. Si se excluyen datos al capturar, cambiar después el filtro de visualización no los recupera.

| Filtro de visualización | Qué selecciona |
| --- | --- |
| `arp` | Mensajes ARP |
| `icmp or icmpv6` | Mensajes ICMP de ambas versiones |
| `ip.addr == 192.168.56.102` | Paquetes IPv4 con esa dirección en algún extremo |
| `ip.src == 192.168.56.101 && tcp.dstport == 22` | Tráfico de esa IPv4 hacia TCP 22 |
| `tcp.flags.syn == 1 && tcp.flags.ack == 0` | SYN sin ACK, incluidas posibles retransmisiones |
| `dns.flags.response == 1` | Respuestas que Wireshark decodifica como DNS |
| `tcp.stream eq 0` | La conversación TCP numerada como 0 en esa captura |

## Lectura de una captura

Primero identifico la interfaz, el periodo y el filtro de captura. Después separo los dos sentidos del intercambio. Si falta una respuesta, reviso el punto de observación y los paquetes descartados antes de interpretar el silencio.

[Prácticas de ICMP, DNS y SSH](capturas.md) · [Detección en red](deteccion-en-red.md)

## Pregunta de entrevista

¿Cómo se emparejan las peticiones ICMP con sus respuestas? ¿Qué evidencia falta para evaluar SSH?

[Referencia técnica · Wireshark · Filtros](https://www.wireshark.org/docs/wsug_html_chunked/ChWorkDisplayFilterSection.html)

[Índice de redes](README.md) · [17 · Wi-Fi y seguridad inalámbrica](17-wifi.md)
