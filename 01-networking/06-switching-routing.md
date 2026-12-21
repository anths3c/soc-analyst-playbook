# 06 · Switching, routing y gateway

**Antes de leer** · ¿Cómo elige Linux una interfaz cuando tiene dos adaptadores?

Un **switch** aprende qué MAC de origen ve en cada puerto dentro de una VLAN. Cuando conoce el puerto de destino, reenvía allí la trama. Si desconoce una MAC unicast, normalmente difunde la trama por los demás puertos habilitados de esa VLAN.

Un **router** consulta la IP de destino y busca la ruta coincidente más específica. La ruta por defecto IPv4 es `0.0.0.0/0`. La métrica ayuda a decidir entre rutas comparables, una vez consideradas las reglas de selección y el prefijo.

## Cómo leer una tabla de rutas

Ejemplo ilustrativo inspirado en Anthwatch. Comprueba siempre los datos actuales.

```text
default via 10.0.2.2 dev enp0s3
192.168.56.0/24 dev enp0s8 scope link
```

El segundo destino cubre la red del laboratorio y se alcanza directamente. Para un destino sin ruta más concreta se utiliza el siguiente salto 10.0.2.2. El gateway es la dirección del router al que se entrega el paquete para continuar su recorrido.

```bash
ip route
ip route get 192.168.56.102
```

El segundo comando consulta la decisión local de encaminamiento. No comprueba por sí mismo que el destino responda.

**En el SOC.** Si Wireshark está escuchando en el adaptador equivocado, una conexión válida puede quedar fuera de la captura.

## Repaso sin apuntes

Según la tabla, ¿dónde capturarías tráfico dirigido al manager .103? ¿Cómo justificarías tu elección?

[Referencia técnica · RFC 1812](https://www.rfc-editor.org/rfc/rfc1812.html)

[Índice de redes](README.md) · [05 · MAC, ARP y vecinos](05-mac-arp.md) · [07 · TCP, UDP e ICMP](07-tcp-udp-icmp.md)
