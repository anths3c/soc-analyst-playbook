# Prácticas propuestas · SOC N1

[Teoría](README.md) · [Progreso](ROADMAP.md)

Estas tareas están pendientes. Los casos existentes se consultan en Anthwatch. Las nuevas pruebas del laboratorio se documentarán allí y se enlazarán desde el capítulo correspondiente cuando estén verificadas. Para las muestras externas se indicará su procedencia. No publicar datos personales, secretos ni registros de terceros sin anonimizar.

## 01 · [Redes](01-networking/README.md)

1. [ICMP](01-networking/capturas.md#icmp) · Emparejar solicitudes y respuestas entre las dos VM.
2. [DNS](01-networking/capturas.md#dns) · Relacionar consulta, respuesta y TTL.
3. [SSH](01-networking/capturas.md#ssh) · Separar establecimiento TCP y autenticación.

La revisión de [patrones de red](01-networking/deteccion-en-red.md) usa como primer ejemplo los registros del caso 004. Las tres capturas siguen pendientes.

## 02 · [Linux, Windows y Active Directory](02-sistemas/sistemas-e-identidades.md)

Con un EVTX educativo, separa sesiones por equipo y Logon ID. Documenta el canal, los ID de evento y las lagunas.

**Pregunta de repaso** · ¿Qué diferencia hay entre una cuenta y una sesión?

## 03 · [Fundamentos de seguridad](03-seguridad/fundamentos.md)

En Vigía, contrasta una operación permitida y otra denegada con dos cuentas de prueba. Conserva códigos HTTP y request_id sin cookies.

**Pregunta de repaso** · ¿Qué puede hacer una cuenta después de autenticarse?

## 04 · [SIEM y análisis de logs](04-siem/logs-y-correlacion.md)

Usa las evidencias del hunt 001 y compara los recuentos por id y _id. Adjunta la consulta y explica la unidad de cada recuento.

**Pregunta de repaso** · ¿Por qué una acción puede generar varios documentos?

## 05 · [EDR, XDR, IDS e IPS](05-deteccion/endpoint-y-red.md)

En una muestra de telemetría de procesos, reconstruye padre, hijo y conexión. Registra los campos que justifican el enlace.

**Pregunta de repaso** · ¿Cómo sabrías si una alerta de red terminó en bloqueo?

## 06 · [Phishing, malware y amenazas](06-amenazas/phishing-y-malware.md)

Examina las cabeceras de un correo educativo sin visitar enlaces. Separa remitente visible, dominio firmado y destino de respuesta.

**Pregunta de repaso** · ¿Qué demuestra que un correo superó DMARC?

## 07 · [Cloud Security básico](07-cloud/identidad-y-auditoria.md)

Compara dos registros de inicio de sesión de ejemplo de Entra ID. Anota resultado, método, dispositivo y contexto ausente.

**Pregunta de repaso** · ¿Qué registro pedirías para comprobar una lectura de datos?

## 08 · [Triaje, investigación y escalado](08-soc/triaje-y-escalado.md)

Revisa el caso 004 sin leer la conclusión. Redacta un ticket con prioridad, hechos, dudas y petición de escalado.

**Pregunta de repaso** · ¿Cuándo escalarías aunque faltaran evidencias?

## 09 · [Simulaciones y entrevistas SOC N1](09-entrevistas/comunicacion-tecnica.md)

Expón el caso 003 en 90 segundos. Después resolverás tres escenarios nuevos sin guía y entregarás un ticket por caso.

**Pregunta de repaso** · ¿Cómo explicarías una conclusión con incertidumbre?

## Registro de una prueba

Anotar objetivo, entorno, fuente, intervalo con zona horaria, procedimiento, resultado observado, limitaciones y enlace a la evidencia. Si no se puede reproducir, indicar qué faltó.
