# 10 · DHCP y concesiones de red

**Antes de leer** · ¿Por qué puede cambiar la IP de una VM sin que nadie edite su configuración?

**DHCP** permite recibir parámetros de red automáticamente. DHCPv4 puede proporcionar dirección IPv4, máscara, router predeterminado y servidores DNS. Cada interfaz puede recibir parámetros diferentes. La **concesión** o lease autoriza el uso de una dirección durante un periodo.

## DORA en una asignación inicial

| Mensaje | Emisor | Qué sucede |
| --- | --- | --- |
| Discover | Cliente | Busca servidores disponibles |
| Offer | Servidor | Propone una dirección y parámetros |
| Request | Cliente | Solicita la oferta seleccionada |
| Acknowledge | Servidor | Confirma la concesión |

Al renovar una concesión puede bastar un intercambio Request y ACK. Un DHCP relay permite comunicar clientes y servidores situados en redes distintas. DHCPv4 emplea normalmente UDP 67 en el servidor y 68 en el cliente.

## Por qué importa en Anthwatch

La red vboxnet0 tiene DHCP habilitado según su documentación. Si una alerta antigua cita 192.168.56.101, la asignación de hoy no basta para atribuir aquel evento. Busca la concesión que cubría la hora exacta y contrástala con el identificador de cliente, la MAC y el inventario del agente.

Un servidor DHCP no autorizado podría anunciar parámetros inesperados. Si cambian el DNS o la puerta de enlace, compara las ofertas con la configuración aprobada antes de clasificar el evento.

## Repaso sin apuntes

¿Qué datos guardarías hoy para poder atribuir una IP dinámica en una investigación dentro de un mes?

[Referencia técnica · RFC 2131](https://www.rfc-editor.org/rfc/rfc2131.html)

[Índice de redes](README.md) · [09 · DNS y resolución de nombres](09-dns.md) · [11 · HTTP, HTTPS y códigos de respuesta](11-http-https.md)
