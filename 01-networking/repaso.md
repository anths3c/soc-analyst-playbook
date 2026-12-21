# Repaso de Networking

[Índice](README.md) · [Capturas](capturas.md)

Preguntas pendientes de respuesta personal. Para cada respuesta, una explicación breve, una fuente donde contrastarla y un límite de la conclusión. Las respuestas se incorporarán después de la revisión oral.

## [01 · Qué es una red y qué es un protocolo](01-network-fundamentals.md)

Si el portátil pierde Internet, ¿qué intercambio entre las VM seguiría siendo posible y de qué depende?

## [02 · Modelos OSI y TCP/IP](02-osi-tcp-ip.md)

¿Qué se puede afirmar de una trama si solo está disponible la cabecera Ethernet?

## [03 · IPv4, IPv6 y alcance de las direcciones](03-ipv4-ipv6.md)

¿Cómo se clasifican 172.20.4.7, 172.32.4.7 y 127.0.0.1? ¿Qué queda por verificar?

## [04 · Subredes, máscaras y CIDR](04-subnetting.md)

¿Qué red, broadcast y rango de hosts corresponden a 192.168.56.101/27? ¿El mismo bloque incluye .130?

## [05 · MAC, ARP y vecinos](05-mac-arp.md)

¿Por qué dos destinos IP distintos pueden compartir la misma MAC de siguiente salto?

## [06 · Switching, routing y gateway](06-switching-routing.md)

En la tabla del ejemplo, ¿qué interfaz permite observar el tráfico hacia el manager .103? ¿Por qué?

## [07 · TCP, UDP e ICMP](07-tcp-udp-icmp.md)

Después de SYN, SYN/ACK y ACK hacia TCP 22, ¿qué fuente permite investigar el acceso de una cuenta concreta?

## [08 · Puertos, servicios y conexiones](08-ports-services.md)

¿Qué campo distingue dos conexiones simultáneas desde la misma IP hacia el mismo servidor y puerto TCP?

## [09 · DNS y resolución de nombres](09-dns.md)

¿Qué evidencia adicional a una consulta DNS permitiría investigar una visita a una web?

## [10 · DHCP y concesiones de red](10-dhcp.md)

¿Qué datos hacen falta para relacionar una IP dinámica con un equipo un mes después?

## [11 · HTTP, HTTPS y códigos de respuesta](11-http-https.md)

Si el formulario devuelve 200 tanto al acertar como al equivocarse, ¿qué registro permite clasificar el intento?

## [12 · TLS y certificados](12-tls-certificates.md)

¿Qué demuestra un certificado válido para pagos.example.org si se esperaba otro dominio?

## [13 · NAT, traducción de puertos y atribución](13-nat.md)

Si el portal guarda solo IP y usuario, ¿qué dato de la tabla PAT falta para distinguir las conexiones?

## [14 · Firewalls, estado y registros](14-firewalls.md)

¿Qué dos hipótesis pueden explicar varios SYN sin respuesta visible?

## [15 · VLAN y segmentación](15-vlan.md)

¿Cómo se comprueba si el tráfico desde Pruebas a Administración estaba autorizado?

## [16 · VPN y acceso remoto](16-vpn.md)

¿Qué datos del concentrador permiten investigar una IP de túnel observada a una hora concreta?

## [17 · Wi-Fi y seguridad inalámbrica](17-wifi.md)

Un equipo se asocia al punto de acceso pero carece de IPv4 válida. ¿Qué etapa conviene revisar primero?

## [18 · Wireshark y lectura de una captura](18-wireshark.md)

¿Cómo se emparejan las peticiones ICMP con sus respuestas? ¿Qué evidencia falta para evaluar SSH?
