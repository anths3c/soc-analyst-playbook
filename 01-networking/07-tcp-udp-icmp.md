# 07 · TCP, UDP e ICMP

**Antes de leer** · Si un servidor responde a ping, ¿qué sabes de su servicio SSH?

**TCP** proporciona un flujo ordenado de bytes. Usa números de secuencia para situarlos, confirmaciones para saber qué se ha recibido y retransmisiones cuando detecta pérdidas. Una conexión típica empieza con el three-way handshake.

| Paso | Dirección | Flags | Significado |
| --- | --- | --- | --- |
| 1 | Cliente → servidor | SYN | Propone iniciar la conexión y anuncia su secuencia inicial |
| 2 | Servidor → cliente | SYN, ACK | Reconoce la propuesta y anuncia su propia secuencia |
| 3 | Cliente → servidor | ACK | Confirma la secuencia del servidor |

A partir de ahí el protocolo de aplicación puede intercambiar datos. FIN permite cerrar ordenadamente un sentido de la conexión. RST indica un reinicio o rechazo. Un SYN repetido sin respuesta visible admite varias explicaciones, entre ellas pérdida, filtrado o captura incompleta.

**UDP** transporta datagramas sin establecer una conexión TCP ni garantizar entrega u orden. Es útil cuando la aplicación gestiona sus propios tiempos y reintentos. DNS puede usar UDP o TCP. QUIC implementa sus propios mecanismos fiables sobre UDP.

**ICMP** comunica información de control y errores. Ping utiliza Echo Request y Echo Reply. Un equipo puede filtrar ICMP y aceptar SSH.

En el [caso 001 de Anthwatch](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/001-autenticacion-ssh.md), los registros de sshd permiten estudiar la autenticación. La captura del handshake por sí sola solo informa del establecimiento TCP.

## Repaso sin apuntes

Ves SYN, SYN/ACK y ACK hacia TCP 22. ¿Qué fuente consultarías para decidir si entró una cuenta concreta?

[Referencia técnica · RFC 9293](https://www.rfc-editor.org/rfc/rfc9293.html)

[Índice de redes](README.md) · [06 · Switching, routing y gateway](06-switching-routing.md) · [08 · Puertos, servicios y conexiones](08-ports-services.md)
