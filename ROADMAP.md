# Ruta de aprendizaje · SOC N1

[Inicio](README.md) · [Primer repaso](01-networking/README.md)

## Seguimiento

| Competencia | Estado | Próxima comprobación |
| --- | --- | --- |
| Redes · conceptos básicos e IPv4 | En progreso | Interpretar dos paquetes en sentidos opuestos |
| [Capturas de red](01-networking/capturas.md) | Pendiente | ICMP, DNS y establecimiento TCP de SSH, en ese orden |
| [Detección en red](01-networking/deteccion-en-red.md) | Pendiente | Justificar un descarte y un escalado con evidencias |
| Correlación SSH con Wazuh | Practicado | Explicar los controles del caso 003 sin consultar el informe |
| Investigación de duplicados | Practicado | Distinguir documentos, alertas y acciones en otro conjunto de datos |
| Resto de la ruta N1 | Pendiente | Diagnóstico breve antes de cada bloque |

**Pendiente** indica que falta evaluar el tema en esta ruta. **En progreso** indica que se está estudiando. **Practicado** requiere un ejercicio realizado con evidencia. **Dominado** requiere resolver un caso nuevo sin ayuda y justificarlo en un repaso posterior.

## Preparación para el primer puesto SOC N1

El objetivo es investigar una alerta de principio a fin, documentar lo comprobado y decidir cuándo escalar. Cada bloque empieza con una pregunta de diagnóstico y termina con una práctica sin guía. Desde el primer ejercicio se separan observaciones, hipótesis y datos pendientes.

| Bloque | Teoría | Objetivo |
| --- | --- | --- |
| 01 | [Fundamentos de redes](01-networking/README.md) | Qué ocurre al abrir una web y qué parte ve cada dispositivo |
| 02 | [Linux, Windows y Active Directory](02-sistemas/sistemas-e-identidades.md) | Cómo se relacionan una cuenta, una sesión y un proceso |
| 03 | [Fundamentos de seguridad](03-seguridad/fundamentos.md) | Qué se protege, de qué amenaza y mediante qué controles |
| 04 | [SIEM y análisis de logs](04-siem/logs-y-correlacion.md) | Cómo una acción acaba convirtiéndose en una alerta |
| 05 | [EDR, XDR, IDS e IPS](05-deteccion/endpoint-y-red.md) | Qué ve cada sensor y cuándo puede intervenir |
| 06 | [Phishing, malware y amenazas](06-amenazas/phishing-y-malware.md) | Cómo distinguir entrega, interacción, ejecución e impacto |
| 07 | [Cloud Security básico](07-cloud/identidad-y-auditoria.md) | Quién puede actuar sobre un recurso y dónde queda registrado |
| 08 | [Triaje, investigación y escalado](08-soc/triaje-y-escalado.md) | Cómo convertir una alerta en una decisión defendible |
| 09 | [Simulaciones y entrevistas SOC N1](09-entrevistas/comunicacion-tecnica.md) | Cómo explicar una investigación y defender sus límites |

[Prácticas y preguntas por bloque](PRACTICAS.md). La publicación de los apuntes no acredita haber superado la evaluación. Se utilizarán las máquinas actuales de Anthwatch y muestras de registros para Windows, EDR y cloud. Las consultas en Splunk con SPL y Elastic se ampliarán según las ofertas objetivo.

## Cuándo dar por terminada la ruta N1

Resolver sin guía tres casos nuevos de autenticación, phishing y actividad de endpoint. En cada uno debo poder:

- Reconstruir una cronología e identificar los activos y cuentas afectados.
- Distinguir hechos de hipótesis y pedir la evidencia que falta.
- Asignar prioridad según el impacto y justificar el cierre, la investigación adicional o el escalado.
- Redactar un ticket breve y defender la decisión en una entrevista simulada.

Si falla un criterio, repetiré esa parte con otro ejemplo. Después retomaré [AI Security](https://github.com/anths3c/ai-security), donde mantengo los apuntes de IA por separado.

## Ampliaciones opcionales a largo plazo

La especialización SOC N2 queda fuera de la evaluación anterior. Más adelante podré profundizar en Threat Hunting, ingeniería de detecciones con Sigma, KQL avanzado, respuesta a incidentes complejos y automatización con Python y SOAR.
