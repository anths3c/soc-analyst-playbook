# 01 · Qué es una red y qué es un protocolo

**Antes de leer** · ¿Pueden dos máquinas comunicarse sin tener Internet?

Una **red** conecta equipos para intercambiar información. Una LAN cubre un entorno local, como una oficina. Una WAN conecta redes a mayor distancia. Internet es una red de redes. Una red también puede ser enteramente virtual.

Un **protocolo** define el formato de los mensajes, su significado y las reglas del intercambio. Si dos aplicaciones están conectadas pero interpretan los mensajes de manera distinta, pueden intercambiar bytes sin entenderse.

| Palabra | Qué significa | Ejemplo |
| --- | --- | --- |
| Host | Equipo que participa en una comunicación | Una VM Ubuntu |
| Interfaz | Punto por el que un equipo se conecta a una red | enp0s8 |
| Cliente | Programa que solicita un servicio | El cliente SSH |
| Servidor | Programa que presta un servicio, o el equipo que lo aloja | sshd |
| Paquete | Unidad de información que la capa IP transporta entre extremos | Una petición ICMP Echo |

## Tu laboratorio

La [arquitectura documentada de Anthwatch](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/arquitectura/red-del-laboratorio.md) distingue dos interfaces por VM. La NAT permite la salida habitual a Internet y la de solo anfitrión conecta el laboratorio. Las concesiones DHCP pueden cambiar.

| Equipo | IPv4 documentada en enp0s8 | Función |
| --- | --- | --- |
| anthwatch-client | 192.168.56.101/24 | Cliente de pruebas |
| anthwatch-server | 192.168.56.102/24 | Servidor monitorizado |
| anthwatch-wazuh | 192.168.56.103/24 | Monitorización |

Cuando el cliente abre SSH contra el servidor y el agente comunica el evento a Wazuh, hay **dos intercambios**. El equipo que recibe la alerta y el destino del acceso SSH cumplen funciones distintas.

En Ubuntu, `ip -br address` muestra interfaces y direcciones. En Windows, `ipconfig /all` permite consultar la configuración de los adaptadores.

## Repaso sin apuntes

Si falla Internet en el portátil, ¿qué comunicación entre las tres VM intentarías comprobar primero y por qué?

[Referencia técnica · RFC 1122](https://www.rfc-editor.org/rfc/rfc1122.html)

[Índice de redes](README.md) · [02 · Modelos OSI y TCP/IP](02-osi-tcp-ip.md)
