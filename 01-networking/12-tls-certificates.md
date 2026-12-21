# 12 · TLS y certificados

**Antes de leer** · ¿Qué garantiza que el navegador acepte el certificado de una web?

**TLS** protege una comunicación frente a la lectura y modificación del contenido en tránsito y permite autenticar al servidor en el uso web habitual. HTTP define los mensajes de la aplicación y TLS protege su intercambio.

En un establecimiento completo típico de TLS 1.3 con certificado:

1. El cliente anuncia opciones compatibles y datos para acordar claves.
2. El servidor elige parámetros e intercambia los datos necesarios para establecer secretos compartidos.
3. El servidor presenta su certificado y demuestra que controla la clave privada asociada. El cliente comprueba la cadena de confianza, la vigencia y la coincidencia del nombre solicitado.
4. Ambas partes verifican el intercambio y usan claves de sesión para proteger los datos.

Un **certificado** vincula una clave pública con nombres u otras identidades. Una autoridad certificadora firma el certificado. El navegador confía en determinadas raíces y comprueba la cadena mediante certificados intermedios.

## Qué puede observar el analista

Una captura suele revelar las IP, los puertos, los tiempos y los tamaños. El nombre solicitado puede aparecer en SNI si el ClientHello lo expone. En TLS 1.3 el certificado del servidor se transmite cifrado después del ServerHello en el intercambio habitual.

Un sitio de phishing puede tener un certificado válido para su propio dominio. Examina el nombre real y su relación con el servicio esperado.

## Repaso sin apuntes

El certificado es válido para pagos.example.org y el usuario esperaba otro dominio. ¿Qué conclusión permite el certificado y qué duda queda abierta?

[Referencia técnica · RFC 8446](https://www.rfc-editor.org/rfc/rfc8446.html)

[Índice de redes](README.md) · [11 · HTTP, HTTPS y códigos de respuesta](11-http-https.md) · [13 · NAT, traducción de puertos y atribución](13-nat.md)
