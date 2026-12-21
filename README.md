# SOC Analyst Playbook

Apuntes de [Anthony Zamora · anths3c](https://github.com/anths3c) para preparar un primer puesto como analista SOC N1. El recorrido empieza por redes y termina con tres investigaciones sin guía y una entrevista simulada.

**Punto de partida** · [01. Origen y destino de un paquete IPv4](01-networking/01-origen-y-destino.md) · [Ruta y progreso](ROADMAP.md)

## Cómo estudio un caso

1. Describo lo que observo en el registro o la captura.
2. Formulo una hipótesis y busco otra explicación posible.
3. Identifico qué evidencia permitiría distinguirlas.
4. Justifico si procede cerrar, investigar o escalar.

Los apuntes recogen conceptos y procedimientos reutilizables. Las configuraciones, pruebas y evidencias se mantienen en [Anthwatch SOC Lab](https://github.com/anths3c/anthwatch-soc-lab).

## Laboratorio de referencia

| Pregunta | Evidencias y análisis |
| --- | --- |
| ¿Qué ocurre si se agrupan los mensajes de autenticación? | [Caso 003 · Ingesta SSH](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/003-ssh-fallos-seguidos-de-exito.md) |
| ¿Qué permite relacionar una IP compartida? | [Caso 004 · Portal de nóminas](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/casos/004-portal-nominas.md) |
| ¿Cuántas acciones representan los documentos del SIEM? | [Hunt 001 · SSH y sudo](https://github.com/anths3c/anthwatch-soc-lab/blob/main/docs/hunts/001-ssh-y-sudo.md) |
