# 08 · Triaje, investigación y escalado

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Cuándo escalarías aunque faltaran evidencias?

## Qué hace un SOC N1

Un SOC es el equipo que supervisa señales de seguridad y coordina la respuesta a posibles incidentes. N1 recibe alertas, revisa su contexto, ejecuta las actuaciones autorizadas en el procedimiento y pasa el caso al equipo adecuado cuando requiere más análisis o intervención.

El **triaje** es la primera valoración. Determina qué merece atención, con qué urgencia y quién debe actuar. La **investigación** contrasta explicaciones con evidencia. El **escalado** entrega el caso con una petición clara a quien tiene la capacidad o autoridad necesaria.

## Severidad, impacto y prioridad

La severidad de la regla refleja cómo se ha valorado la señal. El impacto depende de los activos, datos y personas afectados. La prioridad fija el orden de atención teniendo en cuenta impacto, urgencia y contexto. Un SLA puede establecer plazos distintos para reconocer una alerta, responder y resolverla.

Dos alertas idénticas pueden tener prioridades distintas si una afecta a una cuenta de laboratorio y otra a una cuenta privilegiada de producción. Hay que consultar la criticidad real y los criterios del SOC.

## Cómo clasificar un resultado

- **Verdadero positivo**. La condición que se pretendía detectar ocurrió. Hay que valorar además si la actividad estaba autorizada.
- **Falso positivo**. La evidencia contradice el hecho que la detección pretendía identificar.
- **Falso negativo**. La actividad objetivo ocurrió y la detección no la señaló. Puede descubrirse al contrastar fuentes.
- **Inconcluso**. Faltan datos para resolver la hipótesis. Documenta qué falta y sigue el procedimiento de escalado.

Si una regla detecta tres fallos seguidos de un éxito y un usuario legítimo confirma la secuencia, el patrón se detectó correctamente. La clasificación de la actividad benigna dependerá de la taxonomía del SOC.

## De la alerta al relevo

Delimita el periodo y la zona horaria. Identifica cuenta, activo y fuente. Contrasta los datos originales con el SIEM, busca actividad anterior y posterior y estima el alcance. Conserva referencias a los originales. Si hay indicios de daño en curso, aplica el canal urgente previsto sin esperar a completar toda la investigación.

La contención limita el daño, la erradicación elimina la causa y la recuperación restablece el servicio de manera controlada. Acciones como aislar un equipo requieren la autoridad prevista en el procedimiento.

Lee el [playbook multifuente de Anthwatch](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/playbooks/triaje-multifuente.md) y observa cómo se conectan varias fuentes con una decisión.

## Referencias

- [NIST SP 800-61r3 · Respuesta a incidentes](https://csrc.nist.gov/pubs/sp/800/61/r3/final)

[Siguiente capítulo · Simulaciones y entrevistas SOC N1](../09-entrevistas/comunicacion-tecnica.md)
