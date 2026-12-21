# 03 · Fundamentos de seguridad

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Qué puede hacer una cuenta después de autenticarse?

## Los tres objetivos de seguridad

La **confidencialidad** limita quién puede ver la información. La **integridad** protege frente a modificaciones indebidas. La **disponibilidad** procura que los sistemas y datos estén accesibles cuando se necesitan.

En un portal de nóminas, leer el salario de otra persona afecta a la confidencialidad. Cambiar su cuenta bancaria afecta a la integridad. Impedir que toda la plantilla acceda al portal afecta a la disponibilidad. Un incidente puede afectar a los tres objetivos.

## Cómo se razona sobre el riesgo

| Término | Significado | Ejemplo hipotético |
| --- | --- | --- |
| Activo | Recurso que tiene valor | Base de datos de nóminas |
| Amenaza | Posible causa de daño | Uso indebido de una cuenta |
| Vulnerabilidad | Debilidad aprovechable | Falta una comprobación de permisos |
| Riesgo | Posibilidad de sufrir daño y magnitud de sus consecuencias | Exposición de datos salariales |
| Control | Medida que reduce el riesgo | Verificar permisos en cada solicitud |
| Riesgo residual | Riesgo que permanece tras aplicar controles | Una cuenta ya autorizada podría utilizarse indebidamente |

Un **CVE** identifica una vulnerabilidad publicada en el catálogo correspondiente. **CVSS** describe su gravedad mediante métricas técnicas. Para priorizar también importa si el activo está expuesto, si la versión está afectada, qué datos contiene y qué controles existen.

## Identidad y acceso

IAM engloba el ciclo de vida de identidades y permisos, desde el alta hasta la retirada de acceso. El modelo AAA distingue tres preguntas.

1. **Authentication**. ¿Qué prueba presenta quien dice ser esa identidad?
2. **Authorization**. ¿Qué operación se le permite realizar sobre ese recurso?
3. **Accounting**. ¿Qué actividad queda registrada y puede revisarse?

MFA combina factores de categorías distintas, por ejemplo una contraseña y un dispositivo de posesión. El mínimo privilegio limita el acceso a las tareas necesarias. Una cuenta autenticada todavía debe pasar los controles de autorización.

## Tres conceptos criptográficos

El cifrado protege el contenido frente a quien carece de la clave de descifrado. Un hash produce una huella que permite comparar datos con una referencia fiable. Una firma digital permite verificar la integridad y el vínculo con una clave de firma mediante la clave pública correspondiente. Identificar a la persona u organización exige además confiar en la asociación de esa clave con su titular.

## Lectura aplicada

En [Vigía](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/006-ataques-web-vigia.md), compara el significado de un fallo de autenticación, una limitación de frecuencia y una denegación de acceso. El registro interno de la aplicación aporta contexto que puede faltar en el código HTTP.

## Referencias

- [NIST · Cybersecurity Framework](https://www.nist.gov/cyberframework)

[Siguiente capítulo · SIEM y análisis de logs](../04-siem/logs-y-correlacion.md)
