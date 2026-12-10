# 04. Configuraciones y herencia

## Regla de herencia

::block-diagram
```mermaid
flowchart LR
  subgraph PROG["Programa (admin)"]
    A2["CONF-A2<br/>nota mínima"]
    A3["CONF-A3<br/>reglas del programa"]
    A4["CONF-A4<br/>reentrega tras calificar,<br/>con candado"]
  end
  subgraph CUR["Curso (profesor)"]
    P3["CONF-P3<br/>nota mínima del curso"]
    PX["CONF-P1, P2, P4, P5, P8"]
    A4C["CONF-A4 del curso"]
  end
  subgraph TAR["Tarea"]
    TX["CONF-P1, P2, P4, P5, P8"]
    A4T["CONF-A4 de la tarea"]
  end
  A2 -->|"copia al crear"| P3
  PX -->|"copia al crear o clonar"| TX
  A4 ==>|"candado cerrado: se impone"| A4C
  A4 ==>|"candado cerrado: se impone"| A4T
  A4C -->|"candado abierto: copia"| A4T
  A3 -.-x|"no se hereda"| CUR
```
::

Las flechas finas copian una sola vez: si después cambia el nivel superior, el inferior no cambia. Las gruesas son la única propagación (CONF-A4 con el candado cerrado).

- Un nivel inferior **copia** la configuración del superior **al crearse o clonarse** (DN-11).
- La herencia es **siempre editable**: cualquier valor heredado se puede cambiar en el nivel inferior.
- La herencia **solo sirve para ahorrar tiempo** al crear tareas. Ejemplo: al clonar una tarea de un curso a otro, todo se hereda y solo se ajusta la fecha de entrega.
- **No hay propagación.** Si después cambia un valor del curso, las tareas existentes no cambian, aunque no lo hubieran modificado. Así ninguna nota cambia por efecto lateral (DN-11).
- **Excepción:** las reglas de ponderación del programa (CONF-A3) **no se copian** a los cursos; actúan solo sobre el total del programa (PC-56, DN-CAL-19).
- **Excepción:** CONF-A4 (reentrega tras calificar) es la **única configuración bloqueable**. Bloqueada, el valor del programa se aplica a todos los cursos y tareas, también a los existentes. Si el admin la desbloquea, el profesor la fija en su curso y la tarea la copia. Al volver a bloquearla, se impone el valor del programa (DN-CAL-30).

## Catálogo de configuraciones

Convención: `CONF-A*` las fija el admin y `CONF-P*` el profesor. Los valores por defecto los fija DN-20 (CONF-A4 y CONF-P8 tenían el suyo). Con el curso inactivo, CONF-P3 y CONF-P6 las cambia solo el admin (DN-CAL-58).

| ID | Nivel | Quién | Tipo | Descripción | Hereda |
|----|-------|-------|------|-------------|--------|
| **CONF-A1** | Programa | Admin | Entero (10–100.000), obligatorio | Puntos máximos del programa (= 100 %, DN-CAL-17, DN-20) | — |
| **CONF-A2** | Programa | Admin | Entero (0–100) %, obligatorio | Nota mínima de aprobación del programa (PC-55, DN-CAL-18, DN-20) | Se copia a cada curso como CONF-P3 |
| **CONF-A3** | Programa | Admin | Lista de reglas | Reglas de ponderación del programa, sobre `puntos_programa` (PC-50, PC-56) | **No se hereda** |
| **CONF-A4** | Programa | Admin (profesor si se desbloquea) | Elección + candado | Reentrega tras calificar: "Bloquear" o "Permitir y mantener la nota". El candado decide si los profesores pueden cambiarla. Por defecto: "Permitir y mantener la nota" con el candado cerrado (DN-CAL-30, DN-CAL-42) | Bloqueada: manda el programa y **propaga**. Desbloqueada: curso → tarea (copia) |
| **CONF-P1** | Curso o tarea | Profesor | Checkbox, por defecto desactivado | Permite que los auxiliares comenten las tareas. Desactivarla cancela los pedidos de revisión pendientes (DN-CAL-66, DN-20) | Curso → tarea (DN-CAL-54) |
| **CONF-P2** | Curso o tarea | Profesor | Elección, por defecto "en lote" | Publicación de notas: a medida que se califica, o en lote (PC-70, PC-75, DN-20) | Curso → tarea |
| **CONF-P3** | Curso | Profesor o admin (con el curso inactivo, solo admin, DN-CAL-58) | Entero (0–100) % | Nota mínima de aprobación del curso (PC-55, DN-CAL-18) | Copia de CONF-A2 |
| **CONF-P4** | Curso o tarea | Profesor | Sí/No + duración, por defecto sin tolerancia | Tolerancia: si se aceptan entregas tardías y por cuánto tiempo (PC-40). En la tarea, fija tras su fecha límite (PC-48, DN-CAL-41) | Curso → tarea |
| **CONF-P5** | Curso o tarea | Profesor | Entero (0–100) %, por defecto 0 | Penalización tardía: % fijo sobre la nota obtenida, con piso 0 (PC-43). En la tarea, fija tras su fecha límite (PC-48, DN-CAL-14, DN-CAL-41) | Curso → tarea |
| **CONF-P6** | Curso | Profesor o admin (con el curso inactivo, solo admin, DN-CAL-58) | Lista de reglas | Reglas de ponderación del curso, sobre `puntos_curso` (PC-50, PC-56) | — |
| **CONF-P7** | Curso | Profesor | Checkbox, por defecto "mostrar" | Mostrar u ocultar a los estudiantes dados de baja en la bandeja, el libro de notas y las exportaciones del curso y sus tareas (DN-07) | — |
| **CONF-P8** | Curso o tarea | Profesor | Entero (1–168) horas, por defecto 24 | Anticipación del recordatorio al profesor de las *n* entregas pendientes de calificar antes de la fecha límite (DN-CAL-53) | Curso → tarea |
| Preferencias de notificación | Usuario | Cada usuario | Varios | Cómo recibe sus avisos. Es el único lugar donde se elige: no hay una configuración de avisos por curso o tarea (DN-21) | — |

**No son configuraciones** (no llevan ID `CONF-*`):

| Elemento | Qué es |
|----------|--------|
| Fecha de entrega | Atributo de la tarea (fecha y hora). Se ajusta al clonar |
| Plan de ponderación | Reparto de pesos de un nivel, con sus reglas propias (PC-16 a PC-19) |
| Detalle en exportación | Opción que se elige en cada exportación: columnas ocultas y configuración completa de las reglas (PC-52) |
| Bajas en la exportación del programa | Opción "Incluir dados de baja" de cada exportación del programa, marcada por defecto (DN-CAL-43) |
