# 14 · Firewalls, estado y registros

**Antes de leer** · ¿Qué significa exactamente que una conexión figure como permitida?

Un **firewall** aplica políticas al tráfico que atraviesa un punto de control. Puede ejecutarse en un equipo o entre redes. Una regla puede valorar interfaz, sentido, direcciones, protocolo, puertos y estado. Algunos productos también reconocen aplicaciones e identidades.

Un filtro **stateless** evalúa cada paquete con las condiciones configuradas. Uno **stateful** conserva información de los flujos y puede reconocer el tráfico de respuesta de una conexión permitida. El orden, las prioridades y la acción por defecto dependen de la plataforma.

| Acción típica | Efecto |
| --- | --- |
| Allow | Permite continuar al tráfico evaluado |
| Drop | Descarta sin enviar una respuesta explícita de rechazo |
| Reject | Rechaza y puede enviar un error ICMP o un RST de TCP |
| Log | Registra información y puede combinarse con otra acción |

Un proxy intermedia entre cliente y servicio. Un WAF interpreta solicitudes web para aplicar reglas sobre HTTP. Es posible que un firewall permita TCP 443 y un WAF rechace después una solicitud concreta.

## Ejemplo de lectura

```text
action=allow proto=tcp src=192.168.56.101 dst=192.168.56.102 dpt=22
```

Registro sintético. Se conoce la decisión del dispositivo. Faltan, entre otros datos, la respuesta del destino y el resultado de la autenticación. Para conocerlos habría que revisar tráfico de retorno y eventos de sshd.

## Repaso sin apuntes

Si se ven varios SYN sin respuesta, ¿qué dos explicaciones contrastarías antes de culpar al firewall?

[Referencia técnica · NIST · Firewalls](https://nvlpubs.nist.gov/nistpubs/Legacy/SP/nistspecialpublication800-41r1.pdf)

[Índice de redes](README.md) · [13 · NAT, traducción de puertos y atribución](13-nat.md) · [15 · VLAN y segmentación](15-vlan.md)
