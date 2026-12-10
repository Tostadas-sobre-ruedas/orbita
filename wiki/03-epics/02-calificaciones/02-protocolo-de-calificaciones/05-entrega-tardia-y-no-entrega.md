# 05. Entrega tardía, penalización y no entrega

Qué pasa con una entrega según cuándo llega:

::block-diagram
```mermaid
  flowchart TD
    E["Llega una entrega<br/>la hora la fija Órbita"] --> F{"¿Antes de la<br/>fecha límite?"}
    F -->|"sí"| AT["A tiempo"]
    F -->|"no"| T{"¿Dentro de la<br/>tolerancia CONF-P4?"}
    T -->|"sí"| TA["Tardía: se descuenta CONF-P5<br/>de la nota, con piso 0"]
    T -->|"no"| NA["No se acepta"]
    V["Vence la tolerancia,<br/>o la fecha límite si no hay"] --> S{"¿El estudiante o el<br/>grupo entregó?"}
    S -->|"no"| NE["No entregada, 0 %"]
    S -->|"sí"| CU["Cuenta la última versión"]
    class NA,NE rechazo
    class AT ok
    classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
classDef ok fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20
```
::

Qué pasa cuando se reentrega:

::block-diagram
```mermaid
flowchart TD
  R["El estudiante reentrega"] --> G{"¿El profesor ya<br/>guardó la nota?"}
  G -->|"no"| U["Cuenta la última versión,<br/>tardía si llega tarde"]
  G -->|"sí"| A4{"CONF-A4"}
  A4 -->|"Bloquear"| X["No se puede reentregar"]
  A4 -->|"Permitir y mantener la nota"| M["La nota sigue vigente<br/>marca Reentregada tras calificar<br/>aviso al profesor"]
  M --> L{"¿Llegó tarde?"}
  L -->|"sí"| P["La penalización se aplica sola, auditada<br/>si la nota estaba publicada, aviso al estudiante"]
  L -->|"no"| Q["Sin cambios en la nota"]
  class X rechazo
  classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
```
::

| ID | Regla |
|----|-------|
| PC-40 | Cada tarea configura si acepta entregas tardías y **cuánto tiempo de tolerancia** (CONF-P4) y **qué penalización** (CONF-P5). Esa configuración se copia del curso al crear la tarea y se puede editar (DN-11). |
| PC-41 | Una entrega fuera de la fecha límite pero dentro de la tolerancia se marca **"tardía"** y recibe la penalización configurada. |
| PC-42 | Pasada la tolerancia, la entrega **no se acepta**. |
| PC-43 | **Fórmula de la penalización:** un **% fijo entero (0–100) sobre la nota obtenida**, aplicado a la nota de la tarea antes de ponderar: `nota_final% = redondeo(nota_tarea% × (1 − penalización%))`, al entero más cercano (PC-35). Ej.: 82 % con −20 % = 65,6 % → 66 %. Sin tramos ni tope (la tolerancia ya limita el tiempo). **La nota nunca baja de 0** (DN-CAL-14, DN-CAL-64). |
| PC-44 | **No entrega.** Al vencer la tolerancia (o la fecha límite si la tarea no la tiene), cada estudiante o grupo sin entrega pasa a **"No entregada" con 0 %**. Se publica según CONF-P2 y el profesor puede editarla como cualquier nota (PC-71 a PC-73). Un estudiante dado de baja no recibe "No entregada" en las tareas que vencen después de su baja (DN-CAL-22, DN-CAL-52). |
| PC-45 | **Grupal y tardía.** Si la entrega de un grupo es tardía, la penalización se aplica a **la nota del grupo**, que sigue siendo idéntica para todos (PC-61, DN-CAL-25). |
| PC-46 | **Reentregas.** Cuenta la **última versión**: si llega después de la fecha límite (dentro de la tolerancia), la entrega es tardía aunque la anterior fuera a tiempo. Si la entrega ya tenía nota (CONF-A4 en "Permitir y mantener la nota"), la nota de la rúbrica se mantiene y la penalización se aplica sola, auditada como esta regla; si esa nota ya estaba publicada, el estudiante recibe el aviso (PC-73, DN-CAL-33, DN-CAL-34, DN-CAL-37). |
| PC-47 | **Reentrega tras calificar** (CONF-A4). Con "Bloquear", una entrega calificada no se puede reentregar. Con "Permitir y mantener la nota", la nota sigue vigente, la entrega se marca "Reentregada tras calificar" y se avisa al profesor; cambiar la nota es una edición normal (PC-71 a PC-73). Una entrega cuenta como calificada **desde que el profesor guarda la nota** (borrador o publicada); al estudiante se le dice que ya fue revisada, sin mostrarle la nota. **Candado:** CONF-A4 es la única configuración bloqueable; con el candado cerrado, un profesor que intenta cambiarla recibe un rechazo con esta regla. Por defecto: "Permitir y mantener la nota" con el candado cerrado (DN-CAL-30, DN-CAL-42). |
| PC-48 | **Tolerancia y penalización fijas tras la fecha límite.** CONF-P4 y CONF-P5 de una tarea se pueden editar hasta su fecha límite. Después quedan bloqueadas: intentarlo se rechaza con esta regla (DN-CAL-41). |
