# 04 · Subredes, máscaras y CIDR

**Antes de leer** · ¿Cómo sabes si dos direcciones pertenecen a la misma subred?

Un bit vale 0 o 1. Un octeto reúne ocho bits cuyos pesos son 128, 64, 32, 16, 8, 4, 2 y 1. Por ejemplo, 192 se escribe `11000000` porque suma 128 y 64.

El prefijo CIDR indica cuántos bits iniciales forman la parte de red. En IPv4, con prefijo /p quedan 32 − p bits para direcciones dentro del bloque. El total es 2 elevado a ese número. Al aplicar un AND binario entre dirección y máscara se obtiene la dirección de red.

| Prefijo | Máscara | Direcciones totales | Hosts habituales |
| --- | --- | ---: | ---: |
| /24 | 255.255.255.0 | 256 | 254 |
| /25 | 255.255.255.128 | 128 | 126 |
| /26 | 255.255.255.192 | 64 | 62 |
| /27 | 255.255.255.224 | 32 | 30 |

En una subred IPv4 convencional se reservan la primera dirección para la red y la última para broadcast. /31 en enlaces punto a punto y /32 son casos especiales.

## Ejemplo resuelto

Para `192.168.10.77/26` quedan seis bits. Cada bloque contiene 64 direcciones. Los bloques empiezan en 0, 64, 128 y 192. El 77 cae en el segundo.

- Red · 192.168.10.64
- Primer y último host · 192.168.10.65 y 192.168.10.126
- Broadcast · 192.168.10.127

En un SOC, filtrar por /24 en lugar de /26 podría incluir equipos de otras tres subredes. Comprueba el prefijo real antes de definir el alcance.

## Repaso sin apuntes

Para 192.168.56.101/27, calcula red, broadcast y rango de hosts. ¿Pertenecería .130 al mismo bloque?

[Referencia técnica · RFC 4632](https://www.rfc-editor.org/rfc/rfc4632.html)

[Índice de redes](README.md) · [03 · IPv4, IPv6 y alcance de las direcciones](03-ipv4-ipv6.md) · [05 · MAC, ARP y vecinos](05-mac-arp.md)
