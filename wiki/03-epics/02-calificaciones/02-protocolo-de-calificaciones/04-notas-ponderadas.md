# 04. Notas ponderadas

Son los **valores numéricos exactos en puntos** que resultan de repartir CONF-A1 por la jerarquía.

```
máx_curso     = CONF-A1   × peso_curso
máx_tarea     = máx_curso × peso_tarea
puntos_tarea  = máx_tarea × nota_tarea%     (después de penalizaciones, sección 5)
puntos_curso  = Σ puntos_tarea              (después de las reglas de ponderación del curso)
puntos_prog.  = Σ puntos_curso              (después de las reglas de ponderación del programa)
```

**Ejemplo.** CONF-A1 = 1.000 puntos. El curso *Backend* pesa 25 %, así que vale 250 puntos. La tarea *Proyecto* pesa 40 % del curso, así que vale 100 puntos. La rúbrica da C1 = 24/30, C2 = 30/30 y C3 = 28/40, o sea **82 %**. La tarea suma **82 puntos** hacia el curso. Si la entrega fue tardía con una penalización de 20 %, la nota da 65,6 %, se redondea a **66 %** (PC-35) y suma **66 puntos**.

::block-diagram
```mermaid
flowchart LR
  A1["CONF-A1<br/>1.000 pts"] -->|"Backend pesa 25 %"| C["máx_curso<br/>250 pts"]
  C -->|"Proyecto pesa 40 %"| T["máx_tarea<br/>100 pts"]
  T -->|"rúbrica: 24 + 30 + 28 = 82 %"| PT["82 pts"]
  PT -.->|"tardía con −20 %:<br/>65,6 % → 66 %"| PP["66 pts"]
```
::

| ID | Regla |
|----|-------|
| PC-30 | El cálculo de las notas ponderadas es **automático**. Nadie las escribe a mano. |
| PC-31 | Las **notas** se exportan **solo como notas ponderadas** (puntos), nunca en %. Los **encabezados** informan el peso % y el máximo en puntos de cada elemento (`Backend - 25 % - 250 pts`, `Nota final - 100 % - 1.000 pts`): el peso es estructura, no una nota (DN-CAL-78). |
| PC-32 | **Precisión y redondeo.** Los puntos se calculan con decimales exactos y se redondean **solo al mostrar y al exportar**, a 2 decimales (PC-34). Los % son enteros (PC-35); pesos y CONF-A1 también (DN-CAL-17, DN-CAL-63). |
| PC-33 | **Vista del estudiante.** Por cada tarea ve su **% y sus puntos**, la rúbrica con el nivel resaltado (PC-27) y el feedback. Además ve su **acumulado del curso y del programa** en puntos (obtenidos / posibles hasta hoy, donde *posibles* = Σ máx_tarea de sus tareas con nota publicada, incluidas las "No entregada"). Todo, solo con notas publicadas; una tarea "No aplica" (PC-64) no entra. Si el curso está "pendiente de ponderar", lo ve en %: por tarea, y como acumulado obtenido % / posible % (obtenido = Σ nota × peso / 100, posible = Σ peso de las mismas tareas), en enteros (PC-17, PC-35). Puede exportar sus notas con las plantillas de la sección 9, solo con su fila y con su acumulado al final (DN-CAL-82, DN-CAL-28, DN-CAL-40, DN-CAL-55, DN-19, DN-CAL-57, DN-CAL-68). |
| PC-34 | **Las partes suman el total.** Al mostrar o exportar, los máximos (máx_curso, máx_tarea) y los puntos se redondean a 2 decimales repartiendo las centésimas por **mayor resto**, para que las partes de un nivel sumen exactamente su total (Σ máx_curso = CONF-A1, Σ máx_tarea = máx_curso, Σ puntos_tarea = puntos_curso antes de reglas). El cálculo interno sigue exacto. **En cascada:** cada total se redondea una sola vez, como parte de su nivel superior (primero CONF-A1 y puntos_programa), y esa cifra es la que se reparte entre sus partes; así un número se ve igual en todas las vistas y exportaciones. **Empate** de restos: gana el primero en el orden del plan o de la rúbrica (DN-CAL-65, DN-CAL-72). |
| PC-35 | **Porcentajes enteros.** Todo % que se escribe o se guarda es entero: pesos, notas de criterio y de tarea, CONF-A2, CONF-P3, CONF-P5, % de deducción y umbrales de las reglas. Un % escrito con decimales se rechaza con esta regla (los pesos, con PC-15). Un % **calculado** (nota tras penalización, puntos importados convertidos a %) se redondea al **entero más cercano, ,5 hacia arriba**, y los puntos salen de ese entero. Un % **derivado** que solo se muestra o se compara (nota del curso en %, % de asistencia, acumulado en %) se muestra redondeado igual, pero se compara **exacto** con CONF-P3 y con los umbrales. Solo las notas ponderadas (puntos) llevan decimales (DN-CAL-63, DN-CAL-64, DN-CAL-67, DN-CAL-77). |

**Ejemplo de mayor resto (PC-34).** CONF-A1 = 1.000 puntos, un curso pesa 33 % (330 puntos) y una tarea 33 % del curso: máx_tarea = 108,90. Su rúbrica tiene tres criterios de 33 %, 33 % y 34 %. Redondear cada uno por separado daría 35,94 + 35,94 + 37,03 = 108,91, una centésima de más. Con mayor resto, primero se truncan (35,93 + 35,93 + 37,02 = 108,88) y las 2 centésimas que faltan van a los restos más grandes (0,7 y 0,7 frente a 0,6):

::block-diagram
```mermaid
flowchart TD
  T["máx_tarea = 108,90 pts<br/>cifra ya redondeada en su nivel superior"]
  T --> C1["Criterio 1 - 33 %<br/>exacto 35,937 → 35,94"]
  T --> C2["Criterio 2 - 33 %<br/>exacto 35,937 → 35,94"]
  T --> C3["Criterio 3 - 34 %<br/>exacto 37,026 → 37,02"]
  C1 --> S["35,94 + 35,94 + 37,02 = 108,90"]
  C2 --> S
  C3 --> S
  class S ok
  classDef ok fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20
```
::
