# 02 · Modelos OSI y TCP/IP

**Antes de leer** · ¿En qué se diferencian una trama, un paquete y un segmento?

Un modelo por capas divide una comunicación en tareas. **OSI** distingue siete capas. El modelo TCP/IP clásico agrupa esas funciones en cuatro. La correspondencia es aproximada.

| OSI | Función | TCP/IP | Ejemplos |
| --- | --- | --- | --- |
| 7 Aplicación | Reglas del servicio | Aplicación | HTTP, DNS, SSH |
| 6 Presentación | Representación y codificación | Aplicación | Formatos y cifrado |
| 5 Sesión | Gestión del diálogo | Aplicación | Control de sesión |
| 4 Transporte | Comunicación entre procesos | Transporte | TCP, UDP |
| 3 Red | Direccionamiento y rutas | Internet | IP, ICMP |
| 2 Enlace | Entrega en el enlace local | Acceso a red | Ethernet, Wi-Fi |
| 1 Física | Transmisión de señales | Acceso a red | Radio, fibra, cobre |

## Encapsulación

Imagina una petición HTTP sin cifrar sobre TCP y Ethernet. La aplicación genera bytes. TCP los organiza en segmentos y añade puertos y números de secuencia. IP añade direcciones de origen y destino. Ethernet envuelve el paquete en una trama para cruzar el enlace. El receptor interpreta la información en sentido inverso. Una petición puede repartirse entre varios segmentos.

Al atravesar un router se construye una nueva trama para el siguiente enlace. En un recorrido sin NAT las direcciones IP de los extremos suelen mantenerse. El TTL de IPv4 disminuye con cada router.

**Aplicación SOC.** Si el navegador recibe un HTTP 403, algún componente HTTP ha respondido. La investigación puede empezar por quién emitió esa respuesta, por ejemplo un proxy o la aplicación.

## Repaso sin apuntes

¿Qué parte del intercambio conoces si solo ves una trama Ethernet sin poder interpretar su contenido?

[Referencia técnica · RFC 1122](https://www.rfc-editor.org/rfc/rfc1122.html)

[Índice de redes](README.md) · [01 · Qué es una red y qué es un protocolo](01-network-fundamentals.md) · [03 · IPv4, IPv6 y alcance de las direcciones](03-ipv4-ipv6.md)
