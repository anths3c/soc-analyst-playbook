# 01 · Fundamentos de redes

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Qué diferencia hay entre una IP y una MAC?

## De un equipo a otro

Una red es un conjunto de dispositivos que intercambian datos siguiendo reglas comunes. Esas reglas se llaman **protocolos**. Un cliente solicita un servicio y un servidor lo ofrece. Son funciones que pueden cambiar según la conversación. El servidor de Anthwatch recibe conexiones SSH y a la vez actúa como cliente cuando consulta un servidor DNS.

Una **interfaz** conecta el sistema con una red. Puede ser física, como una tarjeta Wi-Fi, o virtual, como la que VirtualBox presenta a Ubuntu. La dirección IP permite localizar una interfaz en una red IP. Una máquina puede tener varias interfaces y varias direcciones.

## Cómo decide el equipo por dónde enviar los datos

IPv4 utiliza 32 bits e IPv6 utiliza 128. En IPv4, el prefijo indica cuántos bits identifican la red. Por ejemplo, en `192.168.56.101/24` los primeros 24 bits corresponden a la red `192.168.56.0/24`. La máscara equivalente es `255.255.255.0`. La coincidencia de los tres primeros números funciona en este ejemplo porque el prefijo es /24.

El sistema consulta su tabla de rutas y elige la coincidencia más específica. Si el destino está conectado directamente, intenta entregarle los datos en el enlace local. Si está en otra red, normalmente los entrega a un router. La **puerta de enlace predeterminada** es el siguiente salto cuando no existe una ruta más específica.

| Concepto | Función |
| --- | --- |
| MAC | Dirección que se usa para entregar una trama en el enlace local Ethernet |
| ARP | Permite averiguar la MAC asociada a la IPv4 del siguiente salto en ese enlace |
| Switch | Reenvía tramas dentro de una red local según las MAC que aprende |
| Router | Reenvía paquetes entre redes según la dirección IP de destino y las rutas disponibles |
| VLAN | Separa redes de capa 2 sobre una infraestructura compartida |

Los rangos IPv4 privados son `10.0.0.0/8`, `172.16.0.0/12` y `192.168.0.0/16`. Distintas organizaciones pueden reutilizarlos. **NAT** traduce direcciones y a veces puertos. Para atribuir una conexión detrás de NAT pueden hacer falta la hora, los puertos y el registro de traducción.

## Cómo se organiza una comunicación

El modelo OSI ayuda a localizar un problema por capas. En TCP/IP se agrupan varias de esas funciones. Un mensaje de aplicación se encapsula en datos de transporte, después en un paquete IP y finalmente en una trama para cruzar el enlace.

| Capa aproximada de OSI | Qué se observa | Pregunta de análisis |
| --- | --- | --- |
| 1–2 · Física y enlace | Señal, Ethernet, Wi-Fi y MAC | ¿Hay conectividad local? |
| 3 · Red | IPv4, IPv6 e ICMP | ¿Qué ruta sigue el paquete? |
| 4 · Transporte | TCP, UDP y puertos | ¿Hay respuesta del servicio? |
| 5–7 · Funciones superiores | DNS, TLS y HTTP | ¿Qué solicitó la aplicación? |

Un **puerto** es un número que usa el transporte para entregar datos al servicio correspondiente. TCP establece una conexión y ofrece entrega ordenada con retransmisiones. UDP envía datagramas sin garantizar por sí mismo la entrega ni el orden. ICMP transporta mensajes de control y diagnóstico. Una respuesta a ping aporta información de conectividad, pero deja abierta la pregunta de si SSH funciona.

## Al abrir una web

1. El equipo puede haber obtenido dirección, puerta de enlace y servidor DNS mediante DHCP.
2. Si falta la respuesta en caché, DNS permite resolver el nombre del sitio a una o varias IP.
3. En una conexión HTTPS con HTTP/1.1 o HTTP/2 sobre TCP, el cliente establece TCP, negocia TLS y envía la petición HTTP cifrada. HTTP/3 usa QUIC sobre UDP.
4. Un firewall puede permitir o denegar tráfico según sus reglas. Un proxy intermedia en las solicitudes. Una VPN crea un túnel que puede cambiar la ruta y la IP visible.

Un registro de firewall que permite TCP hacia el puerto 443 acredita una decisión del firewall. Para saber si se descargó un fichero habría que consultar otras fuentes, como el proxy o el navegador.

## Para continuar

Lee [Origen y destino de un paquete IPv4](01-origen-y-destino.md). Después consulta la [topología de Anthwatch](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/arquitectura/red-del-laboratorio.md) y localiza las interfaces virtuales.

## Referencias

- [RFC 1918 · Direcciones privadas](https://www.rfc-editor.org/rfc/rfc1918.html)
- [RFC 9293 · TCP](https://www.rfc-editor.org/rfc/rfc9293.html)

[Siguiente capítulo · Linux, Windows y Active Directory](../02-sistemas/sistemas-e-identidades.md)
