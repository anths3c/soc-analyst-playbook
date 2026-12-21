# 05 · EDR, XDR, IDS e IPS

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Cómo sabrías si una alerta de red terminó en bloqueo?

## Dos puntos de observación

Un **endpoint** es un equipo como un portátil o un servidor. Desde él se pueden observar procesos, archivos y usuarios. Desde la red se observan intercambios entre equipos. Las dos perspectivas se complementan porque un flujo de red aislado normalmente carece del nombre del proceso que lo originó.

| Tecnología | Qué hace | Ejemplo de lo que permite investigar |
| --- | --- | --- |
| EDR · Endpoint Detection and Response | Registra actividad del equipo, detecta comportamientos y ofrece acciones de respuesta | Qué proceso creó un archivo y qué programa lo inició |
| XDR · Extended Detection and Response | Relaciona señales de varios dominios integrados | Vincular un correo, una identidad y un equipo en una investigación |
| IDS · Intrusion Detection System | Identifica actividad sospechosa y avisa | Una coincidencia con una firma en tráfico observado |
| IPS · Intrusion Prevention System | Puede intervenir sobre el tráfico según su política | Una conexión descartada por una regla |
| NDR · Network Detection and Response | Analiza comunicaciones y comportamientos de red | Un equipo empieza a contactar con destinos poco habituales |

Un IDS puede funcionar en un host o en una red. En red, un sensor pasivo recibe una copia del tráfico. Un IPS en línea está en el recorrido del tráfico y puede bloquearlo. Para verificar un bloqueo hay que leer la acción aplicada y el resultado.

## Cómo se interpreta un árbol de procesos

Cada proceso puede crear otros. El que lo inicia se llama padre y el nuevo proceso es el hijo. En un ejemplo hipotético, un cliente de correo abre un lector de documentos y el lector inicia un intérprete de comandos. La cadena merece revisión porque el último paso puede ser inusual para esa aplicación.

Antes de clasificarla, interesa revisar la ruta del ejecutable, la línea de comandos, el usuario, el momento y las conexiones asociadas. Una firma válida ayuda a identificar al editor del fichero, pero un programa legítimo también puede utilizarse de forma indebida.

## Límites de la evidencia

Con TLS, un sensor de red sin descifrado puede observar direcciones, tiempos y tamaños aunque no vea el contenido HTTP. El EDR puede aportar el proceso responsable si registró esa conexión. Defender for Endpoint, CrowdStrike, SentinelOne y Cortex XDR son productos que estudiaremos a partir de estos conceptos.

El [caso 005](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/005-fim-usuarios-sudo.md) muestra **FIM**, monitorización de integridad de archivos. Detectar que un archivo cambió deja abierta la pregunta de qué proceso lo hizo. Esa atribución es una práctica pendiente.

## Referencias

- [Microsoft · EDR](https://learn.microsoft.com/en-us/defender-endpoint/overview-endpoint-detection-response)
- [NIST · IDS e IPS](https://csrc.nist.gov/pubs/sp/800/94/final)

[Siguiente capítulo · Phishing, malware y amenazas](../06-amenazas/phishing-y-malware.md)
