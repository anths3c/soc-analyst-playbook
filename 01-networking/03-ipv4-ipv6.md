# 03 · IPv4, IPv6 y alcance de las direcciones

¿Una IP identifica de manera permanente a una persona?

Una dirección IP es una dirección lógica que permite entregar paquetes. Una interfaz puede tener varias y una dirección puede cambiar de equipo a lo largo del tiempo.

| Propiedad | IPv4 | IPv6 |
| --- | --- | --- |
| Longitud | 32 bits | 128 bits |
| Escritura | Cuatro octetos decimales | Ocho grupos hexadecimales antes de abreviar |
| Ejemplo documental | 192.0.2.15 | 2001:db8::15 |
| Bucle local | 127.0.0.1 | ::1 |
| Resolución de vecinos | ARP en Ethernet | Neighbor Discovery con ICMPv6 |

En IPv6 se pueden omitir ceros iniciales de cada grupo. Una sola secuencia de grupos de ceros se puede comprimir con `::`. Por ejemplo, `2001:db8::15` representa `2001:0db8:0000:0000:0000:0000:0000:0015`.

## Alcance

Los bloques IPv4 privados son **10.0.0.0/8**, **172.16.0.0/12** y **192.168.0.0/16**. El segundo abarca desde 172.16.0.0 hasta 172.31.255.255. Que una IP quede fuera de esos tres bloques no garantiza que sea pública y enrutable. Hay rangos especiales, incluidos los de documentación.

Una dirección de bucle local apunta al propio sistema. Una dirección de enlace local, como una IPv6 de fe80::/10, tiene alcance limitado al enlace. Una IP pública tampoco garantiza que exista un servicio accesible.

El bloque IPv4 [169.254.0.0/16](https://www.rfc-editor.org/rfc/rfc3927.html) es de enlace local. Puede aparecer cuando el equipo se autoconfigura sin obtener una concesión DHCP. La dirección por sí sola no identifica la causa. Para comprobarla hacen falta los registros del cliente y del servidor DHCP.

## Origen y destino

Una cosa es la dirección de un paquete y otra quién inició la conversación. La cabecera IPv4 contiene dos direcciones de 32 bits. En Wireshark aparecen como `ip.src` e `ip.dst`.

| Paquete de ejemplo | Origen | Destino | Contexto |
| --- | --- | --- | --- |
| 1 | 192.168.1.20 | 192.168.1.53 | Consulta DNS |
| 2 | 192.168.1.53 | 192.168.1.20 | Respuesta DNS |

La segunda fila tiene al servidor como origen. Para identificar al iniciador importa el mensaje de consulta. Si la captura empieza a mitad del intercambio, la primera IP de origen visible puede inducir a error.

Filtro de visualización para el sentido de la primera fila, con independencia del protocolo de aplicación.

```text
ip.src == 192.168.1.20 && ip.dst == 192.168.1.53
```

En Wazuh, la IP del agente identifica al equipo que informa del evento. En una autenticación SSH, el campo de origen del registro puede identificar al cliente que conectó con ese equipo. Para investigar una IP hacen falta la hora, la zona horaria y la red de observación.

### Ejercicio de atribución

Escenario hipotético basado en la [topología de Anthwatch](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/arquitectura/red-del-laboratorio.md). Se desconoce si faltan paquetes anteriores.

| Paquete | ip.src | ip.dst |
| --- | --- | --- |
| A | 192.168.56.102 | 192.168.56.101 |
| B | 192.168.56.101 | 192.168.56.102 |

¿Qué equipo envía A? ¿Qué cambia en B? ¿Qué permite saber quién inició la comunicación? ¿Qué filtro seleccionaría solo el sentido de B? ¿Qué evidencia permitiría atribuir una sesión a una cuenta?

[RFC 791 · Cabecera IPv4](https://www.rfc-editor.org/rfc/rfc791.html#section-3.1) · [Wireshark · Campos IPv4](https://www.wireshark.org/docs/dfref/i/ip.html)

## Pregunta de entrevista

¿Cómo se clasifican 172.20.4.7, 172.32.4.7 y 127.0.0.1? ¿Qué queda por verificar?

[Referencia técnica · RFC 8200](https://www.rfc-editor.org/rfc/rfc8200.html)

[Índice de redes](README.md) · [02 · Modelos OSI y TCP/IP](02-osi-tcp-ip.md) · [04 · Subredes, máscaras y CIDR](04-subnetting.md)
