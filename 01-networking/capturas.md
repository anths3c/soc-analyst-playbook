# Capturas de red · Anthwatch

[Índice](README.md) · [Filtros de Wireshark](18-wireshark.md)

**Estado** · Tres pruebas pendientes. Los comandos describen el procedimiento previsto. Los resultados se enlazarán cuando haya evidencia revisada en Anthwatch.

## ICMP

**Pregunta** · ¿Qué peticiones de anthwatch-client recibieron respuesta de anthwatch-server durante la ventana observada?

Con las dos VM encendidas, comprobar en cada una `ip -br -4 address`. Las direcciones documentadas para enp0s8 son 192.168.56.101 en el cliente y 192.168.56.102 en el servidor. Si las concesiones cambiaron, verificar las identidades y actualizar las variables locales del script antes de ejecutarlo.

Desde la raíz de la copia actualizada del playbook en el cliente Ubuntu, con bash, iproute2, iputils-ping, tcpdump, sudo y coreutils:

```bash
bash 01-networking/capturar-icmp.sh
```

[Revisar el script](capturar-icmp.sh). Comprueba la ruta directa y el origen, limita la captura a Echo Request y Echo Reply entre esas dos direcciones durante ocho segundos y lanza dos pings. Solo la captura requiere privilegios. El directorio local se crea en la carpeta personal con un nombre único.

| Archivo | Qué revisar |
| --- | --- |
| contexto.txt | Inicio UTC, ruta, filtro y estado de salida de ping |
| captura.log | Interfaz y descartes comunicados por tcpdump |
| ping.txt | Transmisiones, respuestas y tiempo de ida y vuelta informado por ping |
| icmp.pcap y SHA256SUMS | Captura original y huella para comprobar su integridad |
| paquetes-utc.txt | Cronología legible para iniciar la revisión |

### Análisis pendiente

En Wireshark, filtro `icmp.type == 8 or icmp.type == 0`. Para cada petición de tipo 8, buscar la respuesta de tipo 0 con extremos invertidos, mismo identificador y número de secuencia dentro de la ventana. Calcular el tiempo de ida y vuelta restando las marcas de captura. Compararlo con ping teniendo en cuenta que los puntos de medida difieren.

| Secuencia | Identificador | Hora UTC de petición | Hora UTC de respuesta | RTT en ms | Observaciones |
| --- | --- | --- | --- | --- | --- |
| Pendiente | — | — | — | — | — |

Si falta una respuesta, distinguir ausencia en la captura de pérdida confirmada. Revisar el filtro, la ruta, los descartes y el resultado de ping. La prueba se limita a conectividad ICMP entre esos extremos. El filtro excluye los errores ICMP de otros equipos.

**Entrega para revisión** · Adjuntar el PCAP y, si están disponibles, ping.txt y captura.log. Alternativa en texto: paquetes-utc.txt, ping.txt y captura.log. Conservar el PCAP local y revisar los datos antes de publicar extractos. El informe en Anthwatch debe indicar fecha, hipótesis, método, tabla, conclusión y limitaciones.

## DNS

**Pregunta** · ¿Qué contestó el resolvedor a la consulta A de example.org?

Comprobar el resolvedor de la interfaz NAT con `resolvectl status` y la ruta hacia él. En una terminal del cliente, sustituir INTERFAZ e IP_DNS por los valores comprobados. En la otra, ejecutar la consulta con dig. Si se usa un stub local, distinguir la consulta en loopback del tráfico hacia el resolvedor externo.

```bash
sudo timeout -s INT 10s tcpdump -p -ni INTERFAZ -w dns.pcap 'host IP_DNS and port 53'
dig @IP_DNS example.org A +tries=1 +time=3
```

Comparar ID de transacción, extremos, nombre, tipo, código de respuesta y TTL de los registros devueltos si existen. Guardar solo las filas pertinentes. Una resolución por sí sola no acredita una visita web.

## SSH

**Pregunta** · ¿En qué momento se establece TCP y qué fuente permite valorar la autenticación?

En el cliente, tras verificar la IP del servidor, iniciar la captura. Desde otra terminal, abrir una única conexión habitual con una cuenta autorizada del laboratorio. El filtro recoge como máximo tres paquetes TCP del puerto 22 hacia o desde el servidor.

```bash
sudo timeout -s INT 12s tcpdump -p -ni enp0s8 -s 96 -c 3 -w ssh-inicio.pcap 'host 192.168.56.102 and tcp port 22'
```

El límite de tres paquetes puede incluir retransmisiones o tráfico de otra sesión. Verificar la quíntupla y los flags antes de identificar el handshake. Si falta un paso, indicarlo como pendiente de observación. Contrastar la hora con el registro del servidor y el [caso 001](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/001-autenticacion-ssh.md). Comprobar la zona horaria y evitar publicar nombres de cuenta o datos sensibles.
