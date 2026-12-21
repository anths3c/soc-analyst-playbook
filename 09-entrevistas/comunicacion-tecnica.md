# 09 · Simulaciones y entrevistas SOC N1

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Cómo explicarías una conclusión con incertidumbre?

## La diferencia entre observar e interpretar

Una **observación** puede contrastarse con un registro. Una **hipótesis** ofrece una explicación que todavía se debe comprobar. Una **conclusión** indica hasta dónde permiten llegar los datos disponibles. La confianza aumenta cuando fuentes independientes apoyan la misma explicación.

Por ejemplo, en el [hunt 001](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/hunts/001-ssh-y-sudo.md) el informe distingue los identificadores de alerta del manager de los identificadores de documento del índice. Eso permite explicar por qué contar documentos puede inflar el número de alertas. Determinar el origen técnico de la duplicación exige evidencia adicional. Este es un buen ejemplo para explicar en entrevista qué se pudo demostrar y qué quedó abierto.

## Cómo se prepara un relevo

Un ticket debe permitir que otra persona continúe la investigación sin repetirla. La primera línea resume qué ha pasado, dónde y por qué importa. Después se registran hechos con hora y fuente. El cierre identifica la decisión y el siguiente responsable.

| Parte | Información que necesita el siguiente analista |
| --- | --- |
| Resumen | Activo, cuenta, intervalo y motivo de atención |
| Evidencias | Referencias a registros y campos relevantes, con zona horaria |
| Valoración | Alcance, prioridad, explicación alternativa y límites |
| Acciones | Qué se ha hecho y qué resultado tuvo |
| Petición | Qué queda por comprobar, por quién y con qué urgencia |

## Cómo responder en una entrevista

Ante una pregunta técnica, empieza con una definición breve, explica el mecanismo y termina con un ejemplo que puedas defender. Si hablas de experiencia, distingue la práctica de laboratorio del trabajo en producción y señala tu contribución concreta.

Ante un caso abierto, explica primero qué dato necesitas y qué decisión cambiaría según el resultado. Enumerar cinco herramientas aporta menos información que justificar por qué revisarías una fuente.

## Criterios de evaluación

Las simulaciones finales serán de autenticación, phishing y endpoint. En cada una se evaluarán la cronología, la selección de evidencias, el razonamiento sobre impacto y la claridad del ticket. Una conclusión que afirme un compromiso sin respaldo se revisará antes de avanzar.

Como referencia de formato, consulta el [caso 001 de Anthwatch](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/001-autenticacion-ssh.md). Los escenarios de evaluación serán nuevos.

## Referencias

- [NIST · Gestión y respuesta a incidentes](https://csrc.nist.gov/pubs/sp/800/61/r3/final)

[Volver al índice](../README.md)
