# 01 · Origen y destino de un paquete IPv4

[Inicio](../README.md) · [Progreso](../ROADMAP.md)

**Objetivo** · Leer la dirección de un paquete y distinguirla de quién inició la conversación.

## Antes de leer

Un servidor aparece como origen de un paquete. ¿Basta ese dato para afirmar que abrió la conexión? Escribe tu primera respuesta y guarda el razonamiento para revisarlo al final.

## Qué viaja por la red

Un paquete IPv4 es una unidad de datos que lleva una cabecera y una carga útil. La cabecera incluye dos direcciones de 32 bits. Las solemos escribir como cuatro números decimales separados por puntos, cada uno entre 0 y 255.

| Campo de Wireshark | Qué indica en el paquete observado |
| --- | --- |
| `ip.src` | Dirección IP de origen |
| `ip.dst` | Dirección IP de destino |

Una interfaz de red puede tener varias direcciones. Una IP por sí sola tampoco identifica a la persona que utilizó el equipo.

## Ejemplo didáctico

Imagina que un portátil pregunta a un servidor DNS por un nombre. En el mismo punto de captura observas estos dos paquetes simplificados.

| Paquete | Origen | Destino | Contexto conocido |
| --- | --- | --- | --- |
| 1 | 192.168.1.20 | 192.168.1.53 | Consulta |
| 2 | 192.168.1.53 | 192.168.1.20 | Respuesta |

En el segundo paquete, el servidor DNS figura como origen porque está enviando la respuesta. Para saber quién inició el intercambio hemos usado el contexto de la consulta. Si solo conserváramos las dos IP del segundo paquete, nos faltaría ese contexto.

## Aplicación en un SOC

Al leer una alerta, comprueba primero qué representa cada campo. En un registro de autenticación, el agente que comunica el evento al SIEM puede ser el servidor que recibió la conexión. La IP del agente y la IP del cliente cumplen funciones distintas.

En Wireshark puedes seleccionar un paquete IPv4 y desplegar **Internet Protocol Version 4**. Para localizar los paquetes del ejemplo que van del portátil al servidor, utiliza este filtro de visualización.

```text
ip.src == 192.168.1.20 && ip.dst == 192.168.1.53
```

El filtro selecciona una dirección del intercambio. No genera tráfico.

## Ejercicio pendiente · Anthwatch

Escenario inventado para practicar con las direcciones de la [red del laboratorio](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/arquitectura/red-del-laboratorio.md). Las filas no proceden de una captura real. Se desconoce si faltan paquetes anteriores.

| Paquete | ip.src | ip.dst |
| --- | --- | --- |
| A | 192.168.56.102 | 192.168.56.101 |
| B | 192.168.56.101 | 192.168.56.102 |

1. ¿Qué equipo envía A y cuál lo recibe?
2. ¿Qué cambia en B?
3. ¿Puedes saber quién inició la comunicación? Justifica tu respuesta.
4. Escribe un filtro que seleccione únicamente el sentido de B.

**Pregunta de entrevista** · ¿Qué evidencia adicional pedirías antes de atribuir la comunicación a una persona?

## Referencias

- [RFC 791, sección 3.1 · Cabecera IPv4](https://www.rfc-editor.org/rfc/rfc791.html#section-3.1)
- [Wireshark · Campos del protocolo IPv4](https://www.wireshark.org/docs/dfref/i/ip.html)
