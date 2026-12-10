# 07. Notas grupales

| ID | Regla |
|----|-------|
| PC-60 | Una tarea grupal se califica **una vez, para el grupo**. |
| PC-61 | La nota se **copia automáticamente** a cada integrante y es **siempre idéntica**. No hay ajuste individual. |
| PC-62 | Cualquier integrante puede entregar en nombre del grupo. La entrega vale para todos. |
| PC-63 | **Un grupo por tarea.** Un estudiante no puede estar en dos grupos asignados a la **misma** tarea. Una asignación que lo provoque se rechaza nombrando al estudiante y la regla (DN-CAL-29). |
| PC-64 | **Grupo congelado por tarea.** Desde la primera entrega, los integrantes del grupo para esa tarea quedan fijos. Quien sale del grupo conserva la nota; quien entra no la recibe, no puede entregar ni reentregar esa tarea, y la tarea queda **"No aplica"** para él: no suma puntos, no entra en "posibles" (PC-33), no recibe "No entregada" y la aprobación se mide sin ella (PC-55). El cambio se audita (DN-15, DN-CAL-57). |

::block-diagram
```mermaid
flowchart TD
  G["Grupo asignado a la tarea"] --> E1["Primera entrega,<br/>de cualquier integrante"]
  E1 --> C["Integrantes congelados para esa tarea"]
  C --> N["El profesor califica una vez"]
  N --> CP["La nota se copia idéntica<br/>a cada integrante"]
  C -.-> S["Quien sale del grupo<br/>conserva la nota"]
  C -.-> EN["Quien entra después: No aplica<br/>no entrega, no suma, no cuenta<br/>en posibles ni en la aprobación"]
```
::
