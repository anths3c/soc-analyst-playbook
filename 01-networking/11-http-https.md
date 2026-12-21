# 11 · HTTP, HTTPS y códigos de respuesta

¿Qué diferencia hay entre recibir un 401 y no recibir respuesta?

**HTTP** organiza la comunicación web en peticiones y respuestas. En la URL `https://portal.example.org/informes?id=7`, https indica el esquema, portal.example.org el host, /informes la ruta e id=7 un parámetro de consulta.

Una petición contiene un método, un destino, cabeceras y, cuando procede, un cuerpo. GET solicita una representación. POST envía datos para su procesamiento. PUT crea o sustituye el estado del recurso indicado y DELETE solicita eliminarlo. La respuesta incluye un código, cabeceras y a veces un cuerpo.

| Código | Interpretación habitual |
| --- | --- |
| 200 | Petición atendida con éxito según HTTP |
| 302 | Redirección temporal |
| 400 | Petición incorrecta |
| 401 | Faltan credenciales válidas para el recurso |
| 403 | El servidor entiende la solicitud y rechaza atenderla |
| 404 | Recurso no encontrado o existencia ocultada |
| 429 | Demasiadas solicitudes según el límite aplicado |
| 500 / 502 | Error del servidor / respuesta inválida recibida por un intermediario |

**HTTPS** protege HTTP con TLS. Desde una captura cifrada normal no se leen la ruta, las cookies ni el cuerpo. Los registros del servidor o del proxy que termina TLS pueden aportar esos datos. Los tokens y las cookies deben quedar fuera de las evidencias públicas.

En el [caso 006 de Vigía](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/006-ataques-web-vigia.md), la aplicación devolvió un 404 y registró access_denied. El identificador de petición permite relacionar ambas vistas de una operación.

## Pregunta de entrevista

Si el formulario devuelve 200 tanto al acertar como al equivocarse, ¿qué registro permite clasificar el intento?

[Referencia técnica · RFC 9110](https://www.rfc-editor.org/rfc/rfc9110.html)

[Índice de redes](README.md) · [10 · DHCP y concesiones de red](10-dhcp.md) · [12 · TLS y certificados](12-tls-certificates.md)
