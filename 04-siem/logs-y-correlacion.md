# 04 · SIEM y análisis de logs

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Por qué una acción puede generar varios documentos?

## Del hecho al documento

Un **evento** es algo que ocurre, por ejemplo un intento de acceso. Un **log** registra información sobre ese hecho. Una **alerta** se genera cuando una lógica de detección señala actividad relevante. Un **incidente** requiere una valoración de lo ocurrido y de su impacto según los criterios de la organización.

Un SIEM (Security Information and Event Management) centraliza y analiza eventos de varias fuentes para facilitar búsquedas e investigaciones. Una acción puede dejar varios registros. También puede quedar sin registrar si falta la auditoría adecuada.

## Qué hace Wazuh en cada paso

| Etapa | Función | Posible pérdida de información |
| --- | --- | --- |
| Fuente | SSH o la aplicación genera un registro | El sistema agrupa mensajes repetidos |
| Recogida | El agente lee y envía los registros configurados | El archivo correcto queda fuera de la configuración |
| Decodificación | El decoder extrae campos como usuario e IP | Un cambio de formato impide extraer el usuario |
| Evaluación | Las reglas comprueban condiciones o correlacionan eventos | La regla exige un campo que falta |
| Indexación | Las alertas se almacenan para su búsqueda | Puede haber documentos duplicados |
| Visualización | El dashboard consulta los datos indexados | Una zona horaria o filtro oculta resultados |

## Cómo leer una línea

Ejemplo sintético simplificado de una aplicación.

```text
2026-11-09T08:03:28+01:00 portal login_fail user=ana src=192.0.2.8
```

La fuente es el portal, la acción es un intento fallido y la cuenta indicada es ana. La hora equivale a las 07:03:28 UTC. El campo src representa el origen que percibe la aplicación. Conviene averiguar si hay un proxy intermedio. Conserva el mensaje original para contrastar la extracción de campos.

## Correlación y búsqueda

Correlacionar consiste en relacionar eventos mediante criterios como cuenta, equipo, IP y tiempo. En el [caso 003](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/003-ssh-fallos-seguidos-de-exito.md), la regla 100100 combina tres fallos y un éxito para el mismo usuario y la misma IP en 120 segundos. En el [caso 004](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/004-portal-nominas.md), la regla 100111 relaciona por IP. Esa diferencia cambia lo que se puede afirmar sobre las cuentas.

En Microsoft Sentinel, KQL permite filtrar y agrupar tablas. Esta consulta ilustrativa requiere la tabla SecurityEvent con esos campos. No se ha ejecutado en Anthwatch.

```kusto
SecurityEvent
| where TimeGenerated > ago(1h)
| where EventID == 4625
| summarize Fallos=count() by Computer, TargetUserName, bin(TimeGenerated, 5m)
| order by Fallos desc
```

Cada fila de salida agrupa registros por equipo, cuenta e intervalo fijo de cinco minutos. Dos intentos separados por segundos pueden caer en intervalos distintos. Para interpretar el recuento hay que revisar duplicados y cobertura, como en el [hunt 001](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/hunts/001-ssh-y-sudo.md).

## Referencias

- [Wazuh · Decoders y reglas](https://documentation.wazuh.com/current/user-manual/ruleset/index.html)

[Siguiente capítulo · EDR, XDR, IDS e IPS](../05-deteccion/endpoint-y-red.md)
