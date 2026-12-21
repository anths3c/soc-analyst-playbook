# 05 · MAC, ARP y vecinos

**Antes de leer** · Cuando envías datos a otra red, ¿qué MAC necesita tu equipo?

Una **MAC** es una dirección de enlace, habitualmente de 48 bits en Ethernet. Se representa en hexadecimal, por ejemplo `02:00:00:00:00:01`. Puede configurarse o cambiar. Su alcance y valor como evidencia dependen del segmento observado.

**ARP** traduce una IPv4 del enlace local a una MAC. Primero el sistema selecciona la ruta y determina el siguiente salto. Después consulta su caché de vecinos.

1. Si falta la asociación, emite una petición ARP en broadcast dentro de la VLAN.
2. El equipo que responde por esa IPv4 comunica su dirección MAC, normalmente mediante unicast.
3. El emisor conserva la asociación durante un tiempo y puede construir la trama.

Para un destino directamente conectado se busca habitualmente la MAC del propio destino. Para un destino externo se busca la del router de salida. En IPv6 se utiliza Neighbor Discovery.

## Mirada defensiva

Si cambia la MAC que corresponde al gateway, cabe investigar una posible suplantación ARP. También puede haberse sustituido el router o activado un equipo redundante. Contrasta la hora con el inventario y los cambios de red.

Consulta `ip neigh show` en Linux o `Get-NetNeighbor` en PowerShell. Una entrada en caché puede ser antigua. Una captura que empieza con la caché ya poblada puede carecer de ARP.

## Repaso sin apuntes

¿Por qué podrías ver la misma MAC de destino en tramas dirigidas a dos IP públicas distintas?

[Referencia técnica · RFC 826](https://www.rfc-editor.org/rfc/rfc826.html)

[Índice de redes](README.md) · [04 · Subredes, máscaras y CIDR](04-subnetting.md) · [06 · Switching, routing y gateway](06-switching-routing.md)
