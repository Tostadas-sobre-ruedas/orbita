# 09. Exportación

Decisiones que la definen: DN-CAL-78 a DN-CAL-83 y DN-22 a DN-25. Cada exportación, con su ejemplo en XLSX y en CSV, está en [Formatos de archivo](12-formatos-de-archivo.md).

En las tres plantillas de notas, cada fila es un estudiante y la última columna de notas es la nota ponderada en puntos. Las columnas de detalle están **ocultas por defecto** y se muestran con una opción al exportar.

Cada nivel exporta el detalle del nivel de abajo:

::block-diagram
```mermaid
flowchart LR
  PR["Exportación del programa<br/>una columna por curso"] -->|"Backend - 25 % - 250 pts"| CU["Exportación del curso<br/>una columna por tarea"]
  CU -->|"TP2 - 30 % - 75 pts"| TA["Exportación de la tarea<br/>una columna por criterio"]
```
::

El mismo archivo sirve para volver a importar (PC-01):

::block-diagram
```mermaid
flowchart LR
  EX["Exportar notas<br/>usuario-tipo-AAAAMMDD.xlsx"] --> ED["Editar las celdas<br/>vacía = sin cambios"]
  ED --> IM["Importar el mismo archivo"]
  IM --> RV["Revisión y subida<br/>de la carga masiva"]
```
::

| Exportación desde | Columnas de detalle (ocultables) | Nota final |
|-------------------|----------------------------------|------------|
| **Tarea** | Una por criterio: `Funciona - 50 % - 62,50 pts` | `Nota final - 100 % - 125 pts` (el máximo de la tarea) |
| **Curso** | Una por tarea: `TP2 - 30 % - 75 pts` | `Nota final - 100 % - 250 pts` (el máximo del curso) |
| **Programa** | Una por curso: `Backend - 25 % - 250 pts` | `Nota final - 100 % - 1.000 pts` (CONF-A1) |

Ejemplo, notas del programa (archivo `mortiz-notas_programa-20261208.xlsx`):

| Usuario | Nombre completo | Frontend - 25 % - 250 pts | Backend - 25 % - 250 pts | IA - 50 % - 500 pts | Nota final - 100 % - 1.000 pts | Resultado |
|---------|-----------------|--------:|--------:|--------:|--------:|-----------|
| ana.rios | Ana Ríos | 212,50 | 213,75 | 430,00 | 856,25 | Aprobado |
| bruno.paz | Bruno Paz | 180,50 | 105,00 | 310,00 | 595,50 | Reprobado |
| carla.mendez | Carla Méndez | 240,00 | 244,75 | 472,50 | 957,25 | Aprobado |

| ID | Regla |
|----|-------|
| PC-87 | **Archivos exportados.** El nombre sigue el formato `usuario-tipo-AAAAMMDD.ext`: usuario que exporta, tipo en minúsculas con `_` (`notas_tarea`, `notas_curso`, `notas_programa`, `mis_notas`, `libro_curso`, `tareas`, `rubrica`, `asistencia`, `pesos_programa`, `grupos`, `seguimiento_entregas`, `errores_<tipo>`; una plantilla vacía usa el tipo de su exportación) y fecha del día en la zona horaria de la organización. Todo XLSX lleva una hoja **Info** con el tipo, el programa, el curso o la tarea, quién exportó, fecha y hora con segundos, zona horaria y las opciones elegidas; el CSV no la lleva. El CSV se escribe con **punto y coma**, **coma decimal** y sin separador de miles; un campo con el separador, comillas o un salto de línea va entre comillas dobles (DN-28). Las fechas se escriben `dd/mm/aaaa hh:mm` en la zona de la organización. El nombre de un archivo que se **importa** es libre (DN-24, DN-25, DN-28, DN-CAL-90). |
| PC-88 | **Encabezados legibles.** Cada columna de un elemento ponderado dice `nombre - peso % - máximo pts`, separados por un guion con espacios, y la nota final `Nota final - 100 % - máximo pts`. Los máximos enteros se escriben sin ",00"; las celdas de puntos siempre con 2 decimales. Al importar, el encabezado se lee de derecha a izquierda: el **nombre** identifica la columna y se compara **exacto**; lo que sigue se compara con el plan actual y, si difiere en una columna con valores, se rechaza el archivo (PC-80); si el usuario lo borró, se acepta. Una columna de tarea o criterio que falta equivale a una columna vacía; una columna que se ignora al importar (PC-84) puede faltar; una desconocida o repetida se rechaza (DN-CAL-78 a DN-CAL-80, DN-CAL-89 y DN-22). |

Además:
- Una columna por cada **regla de ponderación** activa, con su título: muestra los puntos descontados (`-10,00`) o "Reprobado por la regla"; opción de mostrar su configuración completa (PC-52, DN-CAL-81).
- En curso y programa, una columna **Resultado** (Aprobado o Reprobado, PC-55). En la tarea, **Penalización tardía (pts)** si CONF-P5 > 0 (DN-CAL-81).
- Columnas opcionales al exportar, ocultables: **Estado** (Activo o Baja) y **Observaciones** (no aplica, no entregada, tardía, sin publicar). Ninguna columna informativa se importa (PC-84, DN-CAL-81).
- La primera columna es la clave **"Usuario"** (nombre de usuario) y la segunda, **"Nombre completo"**, informativa (PC-84).
- Los **estudiantes dados de baja** se conservan. En tarea y curso, según CONF-P7, se ocultan o se muestran con Estado "Baja". En el programa, cada exportación ofrece la opción "Incluir dados de baja", marcada por defecto (DN-CAL-43).
- El **estudiante** exporta sus propias notas (`mis_notas`), solo con su fila y solo notas publicadas; en lugar de "Nota final" termina con **Acumulado**, **Posibles hasta hoy** y **Máximo** (PC-33, DN-CAL-55, DN-CAL-82).
- Los puntos se redondean a 2 decimales por mayor resto en cascada, así las partes suman el total y cada cifra coincide con la de las demás vistas (PC-32, PC-34).
- Un curso "pendiente de ponderar" no se exporta en puntos: la exportación de la tarea o del curso se rechaza con PC-17; en la del programa aparece como `Curso X - pendiente de ponderar`, sin puntos (DN-19).
- Una nota final importada no tiene detalle por criterio (PC-83): sus columnas de criterio van vacías.
- La celda de una tarea "No aplica" (PC-64) va vacía (DN-CAL-70).
- Formatos: **XLSX** (con hoja Info) y **CSV**.
- **Libro del curso** (`libro_curso`, solo XLSX): hojas Info, Tareas, una por rúbrica, Notas, Asistencia y Grupos. Se suma a las exportaciones sueltas; al importarlo solo se leen Tareas y las rúbricas (PC-86, DN-CAL-88).
- **Seguimiento de entregas** (`seguimiento_entregas`, por tarea): estado de cada estudiante o grupo (entregada, tardía, no entregada, falta calificar, calificada), **sin notas**, con hoja Resumen. Lo exportan profesor, admin y auxiliar (DN-27).
