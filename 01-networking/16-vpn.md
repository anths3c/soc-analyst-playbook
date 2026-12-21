# 16 · VPN y acceso remoto

**Antes de leer** · ¿Por qué puede cambiar la dirección que ve un servidor cuando activas una VPN?

Una **VPN** crea una red lógica sobre otra red. En una VPN de acceso remoto protegida, el cliente autentica la conexión y establece un túnel cifrado hasta una pasarela. El tráfico interno se encapsula dentro de paquetes externos para cruzar la red de transporte.

- **Acceso remoto** conecta un dispositivo con la red de una organización.
- **Site-to-site** conecta redes mediante pasarelas.
- **Full tunnel** envía normalmente todo el tráfico de datos por el túnel.
- **Split tunnel** envía por la VPN determinados destinos y conserva otras rutas locales.

IPsec es una familia de mecanismos que puede proteger el tráfico IP. También existen VPN basadas en TLS. El cifrado del túnel termina en su extremo. El trayecto posterior depende de cómo se proteja cada servicio.

## Cómo reconstruir una sesión

Ejemplo hipotético. El concentrador ve una IP externa de acceso. Tras la autenticación asigna al cliente una IP de túnel. La aplicación interna puede registrar esa dirección o una dirección traducida por la pasarela.

Para unir las fuentes, busca identificador de sesión, usuario, MFA, IP externa, IP asignada, dispositivo y horas de conexión y desconexión. Una IP geolocalizada en otro país puede corresponder a una salida corporativa.

## Repaso sin apuntes

¿Qué datos pedirías al administrador de la VPN si una alerta solo muestra una IP de túnel y una hora?

[Referencia técnica · RFC 4301](https://www.rfc-editor.org/rfc/rfc4301.html)

[Índice de redes](README.md) · [15 · VLAN y segmentación](15-vlan.md) · [17 · Wi-Fi y seguridad inalámbrica](17-wifi.md)
