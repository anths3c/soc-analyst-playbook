# SOC Analyst Playbook

Apuntes de [Anthony Zamora · anths3c](https://github.com/anths3c) para preparar un primer puesto como analista SOC N1. El recorrido empieza por redes y termina con tres investigaciones sin guía y una entrevista simulada.

## Apuntes de teoría

Empieza por [Fundamentos de redes](01-networking/00-fundamentos.md) y continúa con [Origen y destino IPv4](01-networking/01-origen-y-destino.md). Cada capítulo abre con una pregunta de diagnóstico.

| Bloque | Apuntes | Qué aprenderás |
| --- | --- | --- |
| 01 | [Fundamentos de redes](01-networking/00-fundamentos.md) | Qué ocurre cuando abres una web y qué parte ve cada dispositivo |
| 02 | [Linux, Windows y Active Directory](02-sistemas/sistemas-e-identidades.md) | Cómo se relacionan una cuenta, una sesión y un proceso |
| 03 | [Fundamentos de seguridad](03-seguridad/fundamentos.md) | Qué se protege, de qué amenaza y mediante qué controles |
| 04 | [SIEM y análisis de logs](04-siem/logs-y-correlacion.md) | Cómo una acción acaba convirtiéndose en una alerta |
| 05 | [EDR, XDR, IDS e IPS](05-deteccion/endpoint-y-red.md) | Qué ve cada sensor y cuándo puede intervenir |
| 06 | [Phishing, malware y amenazas](06-amenazas/phishing-y-malware.md) | Cómo distinguir entrega, interacción, ejecución e impacto |
| 07 | [Cloud Security básico](07-cloud/identidad-y-auditoria.md) | Quién puede actuar sobre un recurso y dónde queda registrado |
| 08 | [Triaje, investigación y escalado](08-soc/triaje-y-escalado.md) | Cómo convertir una alerta en una decisión defendible |
| 09 | [Simulaciones y entrevistas SOC N1](09-entrevistas/comunicacion-tecnica.md) | Cómo explicar una investigación y defender sus límites |

[Prácticas pendientes](PRACTICAS.md) · [Ruta y progreso](ROADMAP.md)

## Cómo estudio un caso

1. Describo lo que observo en el registro o la captura.
2. Formulo una hipótesis y busco otra explicación posible.
3. Identifico qué evidencia permitiría distinguirlas.
4. Justifico si procede cerrar, investigar o escalar.

Los apuntes recogen conceptos y procedimientos reutilizables. Las configuraciones, pruebas y evidencias se mantienen en [Anthwatch SOC Lab](https://github.com/anths3c/anthwatch-soc-lab).

## Laboratorio de referencia

| Pregunta | Evidencias y análisis |
| --- | --- |
| ¿Qué ocurre si se agrupan los mensajes de autenticación? | [Caso 003 · Ingesta SSH](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/003-ssh-fallos-seguidos-de-exito.md) |
| ¿Qué permite relacionar una IP compartida? | [Caso 004 · Portal de nóminas](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/004-portal-nominas.md) |
| ¿Cuántas acciones representan los documentos del SIEM? | [Hunt 001 · SSH y sudo](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/hunts/001-ssh-y-sudo.md) |
