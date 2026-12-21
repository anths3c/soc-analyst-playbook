# 07 · Cloud Security básico

[Índice](../README.md) · [Progreso](../ROADMAP.md) · [Prácticas](../PRACTICAS.md)

**Antes de leer** · ¿Qué registro pedirías para comprobar una lectura de datos?

## Qué cambia en cloud

Un recurso cloud puede ser una máquina virtual, una base de datos o un contenedor de archivos. Muchas tareas de administración se realizan a través de APIs, incluso cuando se utiliza una consola gráfica. Por ello una acción importante puede dejar evidencia en el proveedor sin generar un inicio de sesión dentro de una máquina.

La **responsabilidad compartida** depende del servicio contratado. En una máquina virtual el cliente suele gestionar el sistema operativo invitado. En un servicio gestionado, el proveedor asume más tareas técnicas. El cliente sigue necesitando controlar identidades, permisos y exposición de datos según el servicio.

## Identidad, permiso y alcance

Una identidad puede representar a una persona o a una aplicación. Un rol reúne permisos. El alcance determina sobre qué recursos se aplican. Con RBAC, el acceso depende de las asignaciones de roles y del ámbito al que se aplican. En AWS también intervienen las políticas aplicables y sus condiciones.

Piensa en una cuenta que puede leer archivos de un proyecto. Esa autorización no implica permiso para modificar la configuración de acceso del proyecto. Leer datos y administrar el recurso son operaciones distintas.

| Pregunta | Microsoft | AWS |
| --- | --- | --- |
| ¿Qué identidad intentó entrar? | Registros de inicio de sesión de Entra ID | Eventos de inicio de sesión en CloudTrail cuando correspondan |
| ¿Quién cambió permisos o configuración? | Auditoría de Entra ID o Azure Activity Log según el recurso | Eventos de administración de CloudTrail |
| ¿Se leyó un objeto concreto? | Logs de acceso del servicio si se recogieron | Eventos de datos del servicio si se habilitaron |

## Qué significa un acceso inusual

La geolocalización se estima a partir de la IP y puede reflejar la salida de una VPN. Para evaluar el riesgo, compara con el dispositivo habitual, el método de autenticación, el resultado y las acciones posteriores. Antes de concluir que faltó actividad, comprueba si el registro pertinente estaba habilitado y qué periodo conserva.

La distinción entre identidad y dirección de origen también aparece en el [caso 004 de Anthwatch](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/004-portal-nominas.md). Ese caso trata de una aplicación simulada. La práctica específica con logs cloud queda pendiente.

## Referencias

- [Microsoft · Sign-in logs](https://learn.microsoft.com/en-us/entra/identity/monitoring-health/concept-sign-ins)
- [AWS · CloudTrail](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-user-guide.html)

[Siguiente capítulo · Triaje, investigación y escalado](../08-soc/triaje-y-escalado.md)
