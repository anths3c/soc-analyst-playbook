# 15 · VLAN y segmentación

**Antes de leer** · ¿Pueden dos equipos conectados al mismo switch pertenecer a redes separadas?

Una **VLAN** separa dominios de broadcast en una infraestructura de capa 2. Una petición ARP se difunde dentro de su VLAN. Una subred IP define un conjunto de direcciones de capa 3. Es habitual asignar una subred a cada VLAN, aunque se trata de conceptos distintos.

Un puerto **access** suele conectar un equipo a una VLAN y entregar tramas sin etiqueta. Un enlace **trunk** puede transportar varias VLAN y distinguirlas con etiquetas IEEE 802.1Q. Según la configuración puede existir una VLAN sin etiquetar.

## Ejemplo de diseño

| VLAN | Subred propuesta | Uso |
| --- | --- | --- |
| 10 | 10.0.1.0/24 | Administración |
| 20 | 10.0.2.0/24 | Servicios en DMZ |
| 30 | 10.0.3.0/24 | Pruebas |

Este ejemplo es independiente de la red documentada de Anthwatch. Para comunicar VLAN diferentes normalmente se necesita un router o un switch de capa 3. Las políticas de acceso determinan qué servicios se permiten entre ellas.

**En el SOC.** Comprueba las zonas de origen y destino, el servicio y la regla aplicada. Una comunicación entre segmentos puede estar autorizada. El identificador de VLAN puede faltar en una captura de un puerto access aunque la red esté segmentada.

## Repaso sin apuntes

¿Cómo averiguarías si una conexión desde Pruebas hacia Administración estaba autorizada?

[Referencia técnica · IEEE · VLAN](https://www.ieee802.org/1/pages/802.1Q.html)

[Índice de redes](README.md) · [14 · Firewalls, estado y registros](14-firewalls.md) · [16 · VPN y acceso remoto](16-vpn.md)
