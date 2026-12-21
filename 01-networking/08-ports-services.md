# 08 · Puertos, servicios y conexiones

**Antes de leer** · ¿Cómo distingue el sistema dos conexiones simultáneas al mismo servidor?

Un puerto es un identificador de 16 bits que emplean protocolos como TCP o UDP. Cada protocolo tiene su propio espacio de puertos. Un cliente suele elegir un puerto local temporal, llamado **efímero**, y conectar al puerto donde escucha el servicio.

Una **quíntupla** combina IP de origen, puerto de origen, IP de destino, puerto de destino y protocolo. Por ejemplo, TCP desde 192.168.56.101 puerto 51512 hacia 192.168.56.102 puerto 22. En la respuesta se invierten ambos extremos. Al investigar hay que añadir el tiempo porque una combinación puede reutilizarse.

| Servicio | Transporte y puerto habituales | Función |
| --- | --- | --- |
| SSH | TCP 22 | Administración remota |
| SMTP | TCP 25 | Transferencia entre servidores de correo |
| DNS | UDP/TCP 53 | Resolución de nombres |
| DHCPv4 | UDP 67 y 68 | Configuración de red |
| HTTP | TCP 80 | Peticiones web |
| Kerberos | TCP/UDP 88 | Autenticación |
| NTP | UDP 123 | Sincronización de relojes |
| HTTPS | TCP 443 o UDP 443 con HTTP/3 | Web protegida con TLS |
| SMB | TCP 445 | Recursos compartidos |
| RDP | TCP/UDP 3389 | Escritorio remoto |

En Ubuntu, `ss -lnt` muestra sockets TCP locales en escucha con puertos numéricos. Un servicio en 127.0.0.1 solo escucha en bucle local IPv4. Un puerto en escucha todavía puede estar protegido por un firewall.

El número de puerto es una pista. El proceso propietario y los datos de aplicación ayudan a verificar el servicio real.

## Repaso sin apuntes

Dos conexiones llegan a TCP 22 desde la misma IP a la vez. ¿Qué campo adicional mirarías para separarlas?

[Referencia técnica · RFC 6335](https://www.rfc-editor.org/rfc/rfc6335.html)

[Índice de redes](README.md) · [07 · TCP, UDP e ICMP](07-tcp-udp-icmp.md) · [09 · DNS y resolución de nombres](09-dns.md)
