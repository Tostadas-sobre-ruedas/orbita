# 08. Ciclo de vida de una nota

::block-diagram
```mermaid
stateDiagram-v2
  state "Sin entrega" as SinEntrega
  state "Entregada, a tiempo o tardía" as Entregada
  state "No entregada, 0 %" as NoEntregada
  state "Calificada, borrador" as Borrador
  state "Publicada" as Publicada
  [*] --> SinEntrega
  SinEntrega --> Entregada : el estudiante entrega
  SinEntrega --> NoEntregada : vence la tolerancia
  Entregada --> Borrador : el profesor guarda la nota
  NoEntregada --> Borrador
  Borrador --> Publicada : a medida o en lote, CONF-P2
  Publicada --> Borrador : edición
  note right of Publicada
    Edición libre con el curso activo.
    Con el curso inactivo, solicitud
    aprobada por el admin (PC-72).
  end note
```
::

| ID | Regla |
|----|-------|
| PC-70 | **Publicación (CONF-P2):** por tarea, el profesor elige si las notas se publican **a medida que califica** o **en lote**. |
| PC-71 | **Edición libre mientras el curso está activo**: antes de terminar su periodo (antes del inicio, el profesor prepara el curso libremente; DN-14). |
| PC-72 | Con el **curso inactivo**, cambiar una nota **ya guardada** requiere una solicitud aprobada por el admin, y **la ejecuta el profesor**. Calificar por primera vez una entrega sin nota y publicar borradores no son cambios: se permiten. Hay **una sola solicitud pendiente por nota**. Una solicitud concedida habilita **una sola edición**, con valor libre (el propuesto es informativo) y sin vencimiento; al guardar, la nota vuelve a solo lectura (DN-16, DN-CAL-56, DN-CAL-61). |
| PC-73 | Todo cambio sobre una nota publicada exige motivo, queda auditado y avisa al estudiante (PC-19, DN-CAL-37). |
| PC-74 | El estudiante recibe una notificación al publicarse su nota (ver [Notificaciones](../../../02-negocio-y-dominio/05-notificaciones.md)). |
| PC-75 | **Condición del lote.** "Publicar lote" solo se habilita cuando **venció la tolerancia** (o la fecha límite si la tarea no tiene tolerancia, como en PC-44) y **todas las entregas recibidas están calificadas** (las no entregadas ya valen 0, PC-44). La publica el profesor con un botón, en la web o en la app. Intentarlo antes se rechaza con la regla (DN-CAL-24, DN-MOB-03). |
