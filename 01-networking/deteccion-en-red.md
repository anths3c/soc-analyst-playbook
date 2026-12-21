# Detección en red · Decisiones de triaje

[Networking](README.md) · [Capturas](capturas.md)

La primera decisión es qué contar. Un paquete, una conexión TCP y un intento de autenticación son unidades distintas. Para interpretar una desviación hace falta comparar con el comportamiento habitual del equipo y su función.

## Del indicio al escalado

| Hipótesis | Señal que buscar | Posible falso positivo | Cuándo escalar |
| --- | --- | --- | --- |
| [Escaneo de puertos](https://attack.mitre.org/techniques/T1046/) | Un origen contacta muchos puertos de un destino o el mismo puerto de muchos equipos. Contar destinos y puertos distintos, descontando retransmisiones. | Inventario o escáner de vulnerabilidades autorizado. | El origen queda fuera del inventario autorizado y alcanza segmentos sensibles, o aparece una conexión posterior inusual. |
| [Fuerza bruta](https://attack.mitre.org/techniques/T1110/) | Fallos de autenticación agrupados por servicio, cuenta, IP y tiempo. Contrastar con sshd, Windows o la aplicación. | Servicio con credenciales antiguas, usuario legítimo o varios usuarios detrás de NAT. | Éxito anómalo tras fallos, cuenta privilegiada afectada o actividad posterior sensible. Si cambia la cuenta, separar las dos secuencias. |
| [Beaconing web](https://attack.mitre.org/techniques/T1071/001/) | Conexiones salientes recurrentes a un destino poco frecuente. Comparar intervalos, tamaños y proceso emisor. | Agente de monitorización, sincronización o actualizador. | El patrón persiste sin justificación y coincide con un proceso inesperado o un destino asociado a actividad maliciosa. |
| [Posible túnel DNS](https://attack.mitre.org/techniques/T1071/004/) | Muchas etiquetas largas y distintas bajo el mismo dominio, volumen atípico o proporción inusual de consultas y respuestas. Revisar registros del resolvedor. | CDN, telemetría de software o filtros antispam. | Hay desviación sostenida respecto a equipos similares, un dominio sin justificar y señales adicionales en el endpoint o de salida de datos. |
| [Suplantación ARP](https://attack.mitre.org/techniques/T1557/002/) | Cambios repetidos en la asociación IP–MAC de la puerta de enlace dentro de la misma VLAN. Contrastar cachés, tramas e inventario. | Conmutación de alta disponibilidad o sustitución del router. | Una MAC ajena a la infraestructura reclama la puerta de enlace sin cambio aprobado, especialmente si afecta a varios equipos. |

Los enlaces MITRE describen técnicas compatibles. El patrón temporal de beaconing también puede darse sobre otros protocolos. El procedimiento del SOC y la criticidad del activo determinan la urgencia.

## Caso 004 · El recuento cambia según el campo

**Fuente** · [Nueve alertas del manager](https://github.com/anths3c/anthwatch-soc-lab/blob/82f34ce34fe45db2637f64256199c0f108d4ce9f/docs/evidencias/caso-004/vivo.jsonl) de la prueba con registros sintéticos del portal. El análisis se limita a ese fichero. Las horas corresponden a `full_log` del 09/11/2026, UTC+01:00.

| Hora aproximada | Cuenta y acción desde 203.0.113.77 | Regla |
| --- | --- | --- |
| 08:03:28–08:03:37 | Cuatro fallos de admin | 100101 |
| 08:03:40 | Quinto fallo de admin | 100110 |
| 08:03:43 | Sexto fallo de admin | 100101 |
| 08:03:46 | Acceso correcto de lucia | 100111 |
| 08:03:49 | Exportación de 4.812 registros con lucia | 100112 |

**Cómo reproducir el recuento** · Desde la raíz de Anthwatch con jq, una fila por alerta, sin volver a sumar el historial incluido en las correlaciones.

```bash
jq -r 'select(.full_log | contains("login_fail user=admin src=203.0.113.77")) | [.rule.id, .full_log] | @tsv' docs/evidencias/caso-004/vivo.jsonl
```

Filtrar únicamente por 100101 deja cinco filas. La sexta está en 100110. La [regla 100111](https://github.com/anths3c/anthwatch-soc-lab/blob/main/rules/ic_portal_nominas_rules.xml) correlaciona por IP. El éxito pertenece a otra cuenta.

**Decisión propuesta si ocurriera en producción** · Escalar la exportación para validar autorización, sensibilidad y alcance. Solicitar identificador de sesión, resultado de MFA, auditoría de la descarga y contexto de la IP. Quedan sin demostrar el acceso a admin, la identidad de la persona y una posible exfiltración.

[Informe del laboratorio](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/004-portal-nominas.md)
