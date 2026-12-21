# 09 · DNS y resolución de nombres

**Antes de leer** · ¿Cómo pasa el navegador de un nombre a una dirección IP?

**DNS** es una base de datos distribuida y jerárquica. Un nombre puede tener varias direcciones y una IP puede alojar muchos nombres. El navegador o sistema consulta primero sus mecanismos locales de resolución. Cuando necesita una respuesta DNS, suele preguntar a un resolvedor recursivo.

Si falta la respuesta en caché, el resolvedor puede consultar un servidor raíz, después los servidores del dominio de nivel superior, como .org, y por último el servidor autoritativo de la zona. La respuesta se puede guardar durante el tiempo que indique el **TTL** del registro, medido en segundos.

| Registro | Qué representa |
| --- | --- |
| A / AAAA | Dirección IPv4 / IPv6 |
| CNAME | Alias de otro nombre |
| MX | Servidor de correo del dominio |
| NS | Servidor de nombres de una zona |
| TXT | Texto utilizado, entre otros fines, para políticas de correo |
| PTR | Resolución inversa de una dirección a un nombre |

**NXDOMAIN** indica que el nombre consultado no existe. **SERVFAIL** indica que el servidor no pudo completar la resolución. Una respuesta NOERROR puede carecer del tipo de registro solicitado.

## Lectura SOC

Un proceso malicioso puede consultar muchos nombres generados automáticamente. Una ráfaga de NXDOMAIN también puede proceder de una aplicación mal configurada. Compara los nombres, la frecuencia, los equipos afectados y el proceso que realiza las consultas.

Con `resolvectl query example.org` en Ubuntu con systemd-resolved o `Resolve-DnsName example.org` en PowerShell puedes consultar un nombre de ejemplo. Una caché local o DNS cifrado pueden explicar que falte tráfico visible en el puerto 53.

## Repaso sin apuntes

¿Demuestra una consulta DNS que alguien visitó una página? ¿Qué evidencia buscarías a continuación?

[Referencia técnica · RFC 1035](https://www.rfc-editor.org/rfc/rfc1035.html)

[Índice de redes](README.md) · [08 · Puertos, servicios y conexiones](08-ports-services.md) · [10 · DHCP y concesiones de red](10-dhcp.md)
