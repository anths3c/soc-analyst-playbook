# 13 · NAT, traducción de puertos y atribución

**Antes de leer** · ¿Por qué dos equipos pueden aparecer con la misma IP en los registros de una web?

**NAT** modifica direcciones IP al pasar entre redes. SNAT cambia el origen y DNAT cambia el destino. Cuando también se traducen puertos se habla de PAT o NAPT. Esto permite que varias conexiones compartan una dirección de salida.

## Ejemplo didáctico de PAT

Dos equipos consultan el mismo servicio HTTPS en 203.0.113.8. Las direcciones externas son de documentación.

| Origen interno | Origen tras la traducción | Destino TCP |
| --- | --- | --- |
| 192.168.1.20:51000 | 198.51.100.5:61001 | 203.0.113.8:443 |
| 192.168.1.21:51000 | 198.51.100.5:61002 | 203.0.113.8:443 |

El dispositivo guarda las asociaciones. Cuando llega una respuesta a 61002, la tabla permite devolverla a la segunda conexión. El servidor remoto observa la dirección traducida. Los puertos pueden reutilizarse más tarde.

**Para atribuir una conexión** reúne hora precisa, zona horaria, protocolo, IP y puertos de ambos extremos y registro de traducción. Después contrasta la máquina con DHCP y la sesión de usuario.

En el [caso 004](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/004-portal-nominas.md) hay distintas cuentas bajo una IP de origen. NAT es una posibilidad general que ilustra el límite de esa correlación. El caso no demuestra que se utilizara NAT.

## Repaso sin apuntes

¿Qué campo del ejemplo se perdería si el portal solo guardara IP y nombre de usuario?

[Referencia técnica · RFC 3022](https://www.rfc-editor.org/rfc/rfc3022.html)

[Índice de redes](README.md) · [12 · TLS y certificados](12-tls-certificates.md) · [14 · Firewalls, estado y registros](14-firewalls.md)
