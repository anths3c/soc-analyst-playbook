# 17 · Wi-Fi y seguridad inalámbrica

**Antes de leer** · ¿Qué pasos separan conectarse al Wi-Fi de poder abrir una web?

Wi-Fi utiliza radio para transportar tramas en una red local. Un **punto de acceso** conecta estaciones inalámbricas con la infraestructura. El **SSID** es el nombre de la red. El **BSSID** identifica un conjunto de servicio concreto y suele corresponder a una dirección MAC de la radio que lo anuncia. Varios puntos de acceso pueden compartir SSID.

## Etapas de conexión

1. El dispositivo descubre redes y selecciona un punto de acceso.
2. Se realizan la asociación y los intercambios de autenticación y claves que correspondan al modo de seguridad.
3. El equipo obtiene parámetros IP, por ejemplo mediante DHCP.
4. Puede usar los servicios accesibles según las rutas, el DNS y las políticas.

WPA2-Personal suele emplear una clave compartida. WPA3-Personal utiliza SAE. En entornos Enterprise es habitual autenticar usuarios o equipos mediante 802.1X y EAP, con un servidor como RADIUS.

## Evidencias disponibles

Un cambio de BSSID puede deberse al roaming entre puntos de acceso. Para valorar un punto de acceso desconocido, contrasta el inventario autorizado, la ubicación, la seguridad anunciada y los logs del controlador. El SSID es un nombre que puede repetirse.

Una captura de la tarjeta Ethernet virtual de Ubuntu en Anthwatch normalmente mostrará tramas Ethernet. Para observar tramas de gestión 802.11 se necesita una fuente de captura inalámbrica adecuada o una muestra educativa.

## Repaso sin apuntes

El dispositivo está asociado al punto de acceso pero carece de IPv4 válida. ¿Qué etapa investigarías primero?

[Referencia técnica · NIST · WLAN](https://csrc.nist.gov/pubs/sp/800/153/final)

[Índice de redes](README.md) · [16 · VPN y acceso remoto](16-vpn.md) · [18 · Wireshark y lectura de una captura](18-wireshark.md)
