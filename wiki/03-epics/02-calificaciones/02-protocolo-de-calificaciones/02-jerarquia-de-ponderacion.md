# 02. Jerarquía de ponderación

::block-diagram
```mermaid
flowchart TD
  P["Programa<br/>CONF-A1 = máximo de puntos = 100 %<br/>entero de 10 a 100.000, obligatorio"]
  P -->|"peso % entero<br/>Σ cursos del programa = 100 %"| C["Curso i"]
  C -->|"peso % entero<br/>Σ tareas calificables del curso = 100 %"| T["Tarea j"]
  T --> R["Rúbrica"]
  R -->|"peso % entero<br/>Σ criterios = 100 %"| K["Criterio k"]
```
::

| ID | Regla |
|----|-------|
| PC-10 | El programa define **CONF-A1**: los puntos máximos que puede alcanzar un estudiante en todo el programa (entero entre 10 y 100.000, obligatorio al crear el programa). Equivale al 100 %. Si ya hay notas, cambiarlo sigue PC-19 (motivo, auditoría, recálculo y aviso; DN-CAL-32). |
| PC-11 | La suma de los pesos de los cursos de un programa debe ser **exactamente 100 %**. Si no, se rechaza. |
| PC-12 | La suma de los pesos de las tareas calificables de un curso debe ser **exactamente 100 %**. Si no, se rechaza. |
| PC-13 | La suma de los pesos de los criterios de una rúbrica debe ser **exactamente 100 %**. Si no, se rechaza. |
| PC-14 | Las sesiones y los materiales **no ponderan**. Exposiciones, proyectos y foros son tareas y sí ponderan. |
| PC-15 | **Pesos enteros.** Los pesos de criterios, tareas y cursos son enteros (sin decimales). Un peso con decimales se rechaza (DN-CAL-17). |
| PC-16 | **Plan de ponderación.** Los pesos de un nivel solo se fijan guardando su **plan completo**, que se valida y se acepta o rechaza entero. El plan incluye **todos** los elementos del nivel: todas las tareas calificables del curso o todos los cursos del programa; si falta uno, se rechaza con PC-11 o PC-12. El plan del **programa** lo guarda **solo el admin**; el del **curso**, el profesor o el admin (DN-CAL-10, DN-CAL-27, DN-CAL-60). |
| PC-17 | **Tarea sin ponderar.** Una tarea calificable creada fuera del plan (también un clon) queda **"sin ponderar"** y no se puede publicar a los estudiantes hasta entrar en un plan válido (DN-CAL-10). **Curso fuera del plan del programa:** funciona normal en %, pero sus puntos quedan **"pendientes de ponderar"** (no suma al programa) hasta que el admin guarde un plan del programa que lo incluya (solo pasa si el curso se crea después del último plan, PC-16); al abrirlo, Órbita propone un reparto (PC-18) que el admin confirma o cambia. Mientras tanto, todo el curso se ve en %: libro de notas, vista del estudiante y estado aprobado/reprobado (que se calcula en %, equivalente a PC-55: el % se compara exacto y se muestra entero, PC-35). Su acumulado es obtenido % / posible % (PC-33). Exportar o importar sus notas en puntos se rechaza con esta regla (DN-CAL-38, DN-19, DN-CAL-67, DN-CAL-68). Una tarea que entra por la plantilla de tareas nunca queda "sin ponderar": trae su peso (PC-86, DN-CAL-86). |
| PC-18 | **Ajuste del plan.** Al agregar, quitar o editar una tarea calificable de un curso en marcha, Órbita abre el plan con una **propuesta precargada** y **siempre pide confirmar** los pesos nuevos. Solo se guarda si cumple PC-12 y PC-15 (DN-CAL-11). **Cómo se propone** (también para los cursos del programa): un elemento nuevo recibe 100/(n+1) redondeado; los demás se reducen en proporción a su peso actual, en enteros, y el resto del redondeo va al de mayor peso. Con varios elementos nuevos, cada uno recibe 100/N redondeado (N = total tras agregarlos). Al quitar uno, su peso se reparte en proporción entre los que quedan. Si hay empate en "mayor peso", gana el primero en el orden del plan (DN-CAL-59, DN-CAL-73). **Editar** una tarea es cambiar su tipo: de material a calificable cuenta como agregar y al revés como quitar; los demás cambios no abren el plan (DN-CAL-74). **Quitar una tarea** es atómico: se quita solo al confirmar el plan nuevo; si se cancela, la tarea sigue. Si tiene notas, aplica PC-19 y sus notas se conservan auditadas (DN-CAL-39). |
| PC-19 | **Cambios que mueven puntos.** Todo cambio que mueve puntos ya calculados (plan del curso o del programa, CONF-A1, reglas de ponderación) **recalcula** las notas ponderadas, exige **motivo**, queda **auditado** y se **avisa a los estudiantes** afectados. Sin motivo, se rechaza. Antes de guardar, Órbita indica cuántas notas se recalcularán. Con el curso activo (o antes de su inicio), el plan lo guardan el profesor o el admin; con el curso **inactivo** (terminado su periodo), el plan, la nota mínima del curso (CONF-P3), las reglas del curso (CONF-P6) y la asistencia los cambia **solo el admin**, con motivo y auditoría, tengan o no notas. La asistencia con el curso activo (o antes del inicio) es carga de datos: se audita y recalcula sin motivo ni aviso; esta regla le aplica solo con el curso inactivo. Una importación que exige motivo lo pide una sola vez por archivo (PC-85, DN-CAL-12, DN-CAL-13, DN-CAL-32, DN-14, DN-CAL-37, DN-16, DN-CAL-58, DN-CAL-75, DN-CAL-76). |

**Ciclo del plan de un curso**

::block-diagram
```mermaid
flowchart TD
  I["Plan inicial completo<br/>Σ = 100 %"] --> M["Curso en marcha"]
  M --> N["Se agrega o se quita una tarea calificable,<br/>o una tarea cambia de tipo"]
  N --> PR["Órbita propone el reparto"]
  PR --> CF["Profesor o admin confirma<br/>o cambia los pesos"]
  CF -.->|"cancela: nada cambia"| M
  CF --> V{"¿Σ = 100 %<br/>y pesos enteros?"}
  V -->|"no"| RE["Rechazo con la regla explicada"]
  RE --> CF
  V -->|"sí"| H{"¿Hay notas?"}
  H -->|"no"| G["Guarda el plan"]
  H -->|"sí"| G2["Pide motivo, guarda,<br/>recalcula, audita y avisa"]
  G --> M
  G2 --> M
  class RE rechazo
  classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
```
::
