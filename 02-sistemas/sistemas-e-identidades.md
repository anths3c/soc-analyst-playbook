# 02 · Linux, Windows y Active Directory

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Qué diferencia hay entre una cuenta y una sesión?

## Qué hace el sistema operativo

El sistema operativo reparte memoria y tiempo de CPU, controla el acceso a los archivos y gestiona dispositivos. Un **programa** es código guardado. Un **proceso** es una instancia en ejecución con un identificador (PID), una identidad de seguridad y recursos asignados. Un servicio presta una función en segundo plano, a menudo sin que haya una persona conectada.

Cuando una cuenta se autentica, el sistema puede crear una **sesión**. Dentro de ella pueden ejecutarse muchos procesos. También puede haber varias sesiones simultáneas de la misma cuenta. Para investigar una acción interesa relacionar equipo, hora, sesión, proceso y usuario efectivo.

## Linux

Los usuarios y grupos tienen identificadores numéricos UID y GID. Los permisos clásicos distinguen propietario, grupo y otros. En un archivo, r permite leer, w escribir y x ejecutar. En un directorio, x permite atravesarlo para acceder a entradas conocidas.

Bash interpreta órdenes. El servicio sshd acepta conexiones SSH. Una política de sudo puede autorizar a una cuenta a ejecutar ciertos comandos con otra identidad. Por eso conviene distinguir quién pidió la acción y con qué privilegios se ejecutó.

| Comando de consulta | Qué permite comprobar |
| --- | --- |
| `id` | Identidad y grupos de la sesión actual |
| `ps -eo pid,ppid,user,comm` | Procesos activos, proceso padre y usuario |
| `journalctl -u ssh --since today` | Mensajes de hoy de la unidad ssh en Ubuntu, según permisos |

El listado de procesos describe el presente. Un proceso que terminó hace una hora puede aparecer únicamente en la telemetría histórica.

## Windows y el dominio

Windows identifica entidades de seguridad mediante SID. Al iniciar sesión se crea un contexto de seguridad que incluye grupos y privilegios. Las listas de control de acceso de los recursos determinan qué operaciones se permiten. PowerShell es un entorno de automatización que permite consultar objetos del sistema, por ejemplo con `Get-Process`.

**Active Directory Domain Services** organiza objetos como usuarios, equipos y grupos en un directorio compartido. Un dominio establece un ámbito de administración. Los controladores de dominio mantienen copias del directorio y prestan servicios de autenticación. Las GPO aplican configuraciones a usuarios y equipos.

- **Kerberos** permite presentar tickets para acceder a servicios del dominio.
- **NTLM** es un mecanismo de autenticación basado en desafío y respuesta que aún puede aparecer en determinados entornos.
- **LDAP** permite consultar y modificar el directorio según los permisos concedidos.

## Qué buscar en los registros

En el registro Security, 4624 indica un inicio de sesión correcto y 4625 uno fallido. El tipo 3 indica acceso de red y el 10 corresponde a una sesión interactiva remota. El evento 4688 registra creación de procesos si la auditoría está habilitada. Sysmon puede registrar creación de procesos con el evento 1 en su propio canal.

Para unir varios eventos hay que conservar el equipo y el contexto temporal. El Logon ID ayuda dentro del mismo equipo. Un mismo PID puede reutilizarse.

## Lectura aplicada

El [caso 005](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/005-fim-usuarios-sudo.md) muestra cambios de cuentas, archivos y actividad sudo. El [hunt SSH y sudo](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/hunts/001-ssh-y-sudo.md) explica por qué la proximidad temporal por sí sola puede dejar dudas sobre la sesión.

## Referencias

- [Microsoft · AD DS](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/get-started/virtual-dc/active-directory-domain-services-overview)
- [Microsoft · Evento 4624](https://learn.microsoft.com/en-us/windows/security/threat-protection/auditing/event-4624)
- [Microsoft · Sysmon](https://learn.microsoft.com/en-us/sysinternals/downloads/sysmon)

[Siguiente capítulo · Fundamentos de seguridad](../03-seguridad/fundamentos.md)
