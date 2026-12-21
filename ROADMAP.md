# Ruta de aprendizaje · SOC N1

[Inicio](README.md) · [Primer repaso](01-networking/01-origen-y-destino.md)

## Seguimiento

| Competencia | Estado | Próxima comprobación |
| --- | --- | --- |
| Origen y destino IPv4 | En progreso | Interpretar dos paquetes en sentidos opuestos |
| Correlación SSH con Wazuh | Practicado | Explicar los controles del caso 003 sin consultar el informe |
| Investigación de duplicados | Practicado | Distinguir documentos, alertas y acciones en otro conjunto de datos |
| Resto de la ruta N1 | Pendiente | Diagnóstico breve antes de cada bloque |

**Pendiente** indica que falta evaluar el tema en esta ruta. **En progreso** indica que se está estudiando. **Practicado** requiere un ejercicio realizado con evidencia. **Dominado** requiere resolver un caso nuevo sin ayuda y justificarlo en un repaso posterior.

## Preparación para el primer puesto SOC N1

El objetivo es investigar una alerta de principio a fin, documentar lo comprobado y decidir cuándo escalar. Cada bloque empieza con una pregunta de diagnóstico y termina con una práctica sin guía. Desde el primer ejercicio se separan observaciones, hipótesis y datos pendientes.

| Bloque | Qué repasar | Prueba de aprendizaje |
| --- | --- | --- |
| 01 · Redes | IP pública y privada, IPv4 e IPv6, subredes, MAC, ARP, switch, gateway, OSI, TCP/IP, UDP, ICMP y puertos | Explicar una comunicación en Wireshark |
| 02 · Seguridad de red | DNS, DHCP, HTTP/S, TLS, NAT, VPN, VLAN, Wi-Fi, firewall y proxy | Contrastar una consulta DNS con el tráfico posterior y un registro de firewall |
| 03 · Sistemas e identidades | Linux, Bash, auth.log, Windows Event Logs, Sysmon, PowerShell, Active Directory, permisos, IAM, AAA y MFA | Reconstruir un inicio de sesión y localizar la actividad posterior |
| 04 · Amenazas | Phishing, malware, ransomware, abuso de credenciales, vulnerabilidades, CVE, CVSS, fundamentos de criptografía, IoC e IoA | Analizar un correo y explicar qué indicios justifican investigarlo |
| 05 · SIEM y registros | Wazuh, logs de aplicaciones, fuentes, zonas horarias, duplicados, correlación y consultas básicas de Sentinel con KQL | Buscar por usuario, equipo, IP y tiempo, y contrastar el resultado con el registro original |
| 06 · Endpoint y red | EDR, XDR, NDR, IDS/IPS, Defender, procesos padre e hijo, alertas de red | Relacionar un proceso con una conexión y justificar si es esperable |
| 07 · Cloud y contexto | Identidades, permisos y logs de Azure y AWS, reputación de indicadores, MITRE ATT&CK | Investigar un acceso inusual y explicar qué contexto falta |
| 08 · Operaciones SOC | Priorización, impacto, SLA, falsos positivos, tickets, preservación de evidencias, respuesta inicial y escalado | Gestionar una cola de alertas y entregar el relevo a otro analista |

Para cada amenaza se estudia el comportamiento, la evidencia que deja y una posible explicación legítima. Las prácticas reutilizan Anthwatch y muestras de registros, sin necesidad de mantener otra máquina virtual Windows. Las consultas en Splunk con SPL o Elastic se incorporarán según las ofertas objetivo.

## Cuándo dar por terminada la ruta N1

Resolver sin guía tres casos nuevos de autenticación, phishing y actividad de endpoint. En cada uno debo poder:

- Reconstruir una cronología e identificar los activos y cuentas afectados.
- Distinguir hechos de hipótesis y pedir la evidencia que falta.
- Asignar prioridad según el impacto y justificar el cierre, la investigación adicional o el escalado.
- Redactar un ticket breve y defender la decisión en una entrevista simulada.

Si falla un criterio, repetiré esa parte con otro ejemplo. Después retomaré [AI Security](https://github.com/anths3c/ai-security), donde mantengo los apuntes de IA por separado.

## Ampliaciones opcionales a largo plazo

La especialización SOC N2 queda fuera de la evaluación anterior. Más adelante podré profundizar en Threat Hunting, ingeniería de detecciones con Sigma, KQL avanzado, respuesta a incidentes complejos y automatización con Python y SOAR.
