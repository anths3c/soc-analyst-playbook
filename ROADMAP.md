# Ruta de aprendizaje SOC

[Inicio](README.md) · [Primer repaso](01-networking/01-origen-y-destino.md)

## Seguimiento

| Competencia | Estado | Próxima comprobación |
| --- | --- | --- |
| Origen y destino IPv4 | En progreso | Interpretar dos paquetes en sentidos opuestos |
| Correlación SSH con Wazuh | Practicado | Explicar los controles del caso 003 sin consultar el informe |
| Investigación de duplicados | Practicado | Distinguir documentos, alertas y acciones en otro conjunto de datos |
| Resto de la ruta | Pendiente | Diagnóstico breve antes de cada bloque |

**Pendiente** indica que falta evaluar el tema en esta ruta. **En progreso** indica que se está estudiando. **Practicado** requiere un ejercicio realizado con evidencia. **Dominado** requiere resolver un caso nuevo sin ayuda y justificarlo en un repaso posterior.

## Orden orientativo

| Bloque | Contenido | Objetivo práctico |
| --- | --- | --- |
| 01 · Redes | IPv4, subredes, MAC, ARP, TCP/IP, UDP, ICMP, puertos y Wireshark | Reconstruir una conexión en una captura |
| 02 · Seguridad de red | DNS, HTTP/S, TLS, DHCP, NAT, VPN, firewalls, VLAN y Wi-Fi | Explicar dónde se interrumpe una comunicación |
| 03–05 · Sistemas | Linux, Bash, Windows, PowerShell, Active Directory, Kerberos y NTLM | Relacionar cuenta, sesión y proceso |
| 06 · Seguridad | IAM, AAA, criptografía, vulnerabilidades, IoC e IoA | Diferenciar indicadores de comportamientos |
| 07–08 · SOC N1 | Triaje, prioridad, falsos positivos, escalado, auth.log, Event Logs, Sysmon y aplicaciones | Redactar un ticket con hechos y dudas |
| 09 · SIEM | Wazuh, Sentinel y KQL, Splunk y SPL, Elastic | Adaptar una búsqueda a otra fuente |
| 10–11 · Endpoint y red | EDR, XDR, NDR, Defender, CrowdStrike, Cortex XDR, SentinelOne, IDS/IPS, Suricata y Zeek | Contrastar procesos y tráfico |
| 12 · Amenazas | Phishing, malware, ransomware y enriquecimiento | Evaluar un correo sospechoso |
| 13–14 · Purple Team e incidentes | Reconocimiento, enumeración, conceptos de explotación y privilegios en escenarios educativos, contención, erradicación y recuperación | Reconstruir un incidente y proponer medidas |
| 15–16 · Detección e investigación | Sigma, MITRE ATT&CK, correlación, OSINT, TTP, inteligencia y hunting | Validar una hipótesis con controles |
| 17–18 · Cloud y automatización | Azure, AWS, permisos, logs, Python, APIs, playbooks y SOAR | Enriquecer una alerta y revisar el resultado |
| Transversal | ISO 27001/27002, ENS, NIS2, entrevistas y certificaciones | Defender decisiones en una simulación |

Distribución flexible del tiempo total de estudio: 60 % defensa, 20 % perspectiva ofensiva y 20 % AI Security con José Picón. Para Windows se priorizan registros y capturas ya preparados por el límite de 16 GB de RAM.
