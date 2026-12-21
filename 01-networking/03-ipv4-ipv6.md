# 03 · IPv4, IPv6 y alcance de las direcciones

**Antes de leer** · ¿Una IP identifica de manera permanente a una persona?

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

En una investigación registra siempre **IP, hora, zona horaria y red de observación**. Amplía con [Origen y destino IPv4](01-origen-y-destino.md).

## Repaso sin apuntes

Clasifica 172.20.4.7, 172.32.4.7 y 127.0.0.1 según lo que puedes afirmar solo por el rango.

[Referencia técnica · RFC 8200](https://www.rfc-editor.org/rfc/rfc8200.html)

[Índice de redes](README.md) · [02 · Modelos OSI y TCP/IP](02-osi-tcp-ip.md) · [04 · Subredes, máscaras y CIDR](04-subnetting.md)
