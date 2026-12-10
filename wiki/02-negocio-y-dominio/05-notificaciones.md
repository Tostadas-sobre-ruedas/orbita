# 05. Notificaciones

Órbita avisa a cada persona de los hechos que le importan. Todos los avisos se ven en el **muro de notificaciones**, agrupados por curso, con un contador de no leídas y la opción de marcarlas como leídas.

Cada usuario elige en sus **preferencias** cómo quiere recibir sus avisos. Es el único lugar donde se elige: no hay una configuración de avisos por curso o tarea (DN-21). El profesor decide **cuándo** se publican las notas (CONF-P2); cada usuario decide **cómo** le llegan.

## Qué se notifica a cada rol

### Estudiante
- Inscripción a un curso
- Creación de una tarea (las que entran por la plantilla de tareas generan **un solo aviso resumido** al publicarse, DN-CAL-86)
- Cambio en una tarea
- Recordatorio de vencimiento de una tarea
- **Calificación de una tarea**: inmediata o en lote, según CONF-P2
- Feedback de un auxiliar (al instante, DN-CAL-45)
- Material de estudio nuevo
- Nueva entrada del profesor en el hilo de una tarea
- **Cambio que mueve sus puntos**: plan del curso o del programa, CONF-A1, reglas de ponderación o asistencia con el curso inactivo (PC-19). La asistencia con el curso activo no avisa (DN-CAL-37, DN-CAL-58, DN-CAL-75)
- **Cambio de una nota publicada** (PC-73, DN-CAL-37)
- Penalización aplicada por una reentrega tardía sobre una entrega cuya nota ya estaba publicada (PC-46, PC-73, DN-CAL-34, DN-CAL-37)

### Auxiliar
- Pedido de revisión de una tarea o una entrega, **enviado por el profesor** (solo si CONF-P1 está activo). Queda pendiente hasta que deja su feedback en cada entrega pedida (en un pedido sobre una tarea, las recibidas al pedir) o el profesor lo cancela (DN-CAL-31, DN-CAL-46, DN-CAL-66)
- Cancelación de un pedido de revisión, también la automática al desactivarse CONF-P1 (DN-CAL-66)

### Profesor
- Recordatorio, **CONF-P8 horas** antes de que venza una tarea (por defecto 24), de las *n* entregas pendientes de calificar (DN-CAL-53)
- Aviso de que se alcanzó la fecha límite de una tarea, para empezar a calificar
- Inscripción a un curso
- Nueva entrada de un estudiante en el hilo de una tarea
- **Decisión sobre una solicitud de cambio de nota**
- **Reentrega tras calificar** (con CONF-A4 en "Permitir y mantener la nota", DN-CAL-30)
- Cambio de CONF-A4 impuesto por el admin al volver a bloquearla (DN-CAL-30)

### Admin
- **Solicitud de cambio de nota**
- Solicitud de cambio de credenciales (DN-13)

> [!NOTE]
> En la app, el admin solo recibe los avisos; todo lo resuelve en la web (DN-MOB-02). El auxiliar recibe sus avisos también en la app ligera.

## Recordatorios y cambios de la actividad (DN-17)

Un recordatorio de una actividad (al estudiante o al profesor) que **ya se envió no se repite**, aunque la actividad se actualice después. Si todavía no salió y cambia la fecha límite, **se reprograma** a la fecha nueva.

::block-diagram
```mermaid
stateDiagram-v2
  state "Programado" as Prog
  state "Enviado" as Env
  [*] --> Prog
  Prog --> Prog : cambia la fecha límite, se reprograma
  Prog --> Env : llega la hora
  Env --> Env : la actividad cambia, no se repite
```
::
