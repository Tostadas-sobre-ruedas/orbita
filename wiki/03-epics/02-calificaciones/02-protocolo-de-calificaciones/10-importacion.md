# 10. Importación

La importación usa el proceso de [carga masiva](../../../02-negocio-y-dominio/06-carga-masiva.md): revisión y subida en dos fases.

Todo se importa con el proceso de **revisión y subida**, sobre plantillas que Órbita entrega.

Qué pasa con cada celda de una importación de notas:

::block-diagram
```mermaid
  flowchart TD
    AR["Archivo de notas"] --> GL{"¿Cabecera ok, curso activo<br/>y no pendiente de ponderar?"}
    GL -->|"no"| RT["Rechazo total"]
    GL -->|"sí"| FI{"¿Usuario inscrito<br/>y no repetido?"}
    FI -->|"no"| ER["La fila va a la plantilla de errores"]
    FI -->|"sí"| CE{"¿Celda vacía?"}
    CE -->|"sí"| SC["Sin cambios"]
    CE -->|"no"| NA{"¿Tarea No aplica<br/>para ese estudiante?"}
    NA -->|"sí"| ER
    NA -->|"no"| RG{"¿Puntos entre 0 y<br/>el máximo mostrado?"}
    RG -->|"no"| ER
    RG -->|"sí"| CV["Convierte a % entero,<br/>,5 hacia arriba"]
    CV --> PU{"¿Pisa una nota publicada<br/>con otro valor?"}
    PU -->|"no"| OK["Se importa"]
    PU -->|"sí"| MO["Cuenta para el motivo único<br/>y el aviso al estudiante"]
    MO --> OK
    class RT,ER rechazo
    class OK ok
    classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
classDef ok fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20
```
::

| Qué se importa | Plantilla | Validaciones del protocolo |
|----------------|-----------|----------------------------|
| **Rúbricas** | Formato de rúbrica en XLSX, CSV o TXT (secciones 3.2 y 3.3; una sola importación, DN-CAL-84) | PC-13, PC-15, PC-20, PC-22, PC-23 (globales) |
| **Tareas** de un curso, con sus rúbricas y su plan | Plantilla de tareas: hoja `Tareas` y una hoja por rúbrica (también el libro del curso) | PC-86 (todo o nada) |
| **Notas por criterio** (una tarea) | Igual que la exportación de tarea, **en puntos** (PC-82) | Puntos en [0, máximo del criterio mostrado] por celda (PC-82); % redondeado al entero (PC-35); estudiante inscrito; celda vacía sin cambios (PC-84) |
| **Notas finales de tarea** (un curso) | Igual que la exportación de curso | Puntos en [0, máx_tarea mostrado] por celda (PC-81); % redondeado al entero (PC-35); estudiante inscrito; celda vacía sin cambios (PC-84) |
| **Pesos de los cursos** de un programa (solo admin) | Plantilla de ponderación del programa. Los pesos de las tareas viajan en la plantilla de tareas (DN-CAL-86) | PC-11 y PC-15 (globales); PC-16 para quién importa; con notas, PC-19 y motivo único (PC-85) |
| **Asistencia** (un curso) | Una fila por estudiante, una columna por sesión | Sesión existente; estudiante inscrito; valor P, A, Presente o Ausente (DN-CAL-85); PC-54 para quién importa; con el curso inactivo, motivo único (PC-85) |
| **Grupos** de curso o de programa | Una fila por integrante: grupo y usuario | PC-63, PC-64; error de una fila = todo el grupo a la plantilla de errores (DN-26) |

| ID | Regla |
|----|-------|
| PC-80 | **Validaciones por fila y globales.** Un error **por fila** (nota fuera de rango, estudiante no inscrito) permite una carga parcial con plantilla de errores. Un error **global del archivo** (sumas ≠ 100 %, pesos no enteros, criterios con distinta cantidad de niveles, curso inactivo para notas, PC-72, también para entregas sin nota, curso "pendiente de ponderar", PC-17) **rechaza el archivo completo**, igual que una cabecera mala. La plantilla de errores (`errores_<tipo>`) lleva una última columna **"Motivo"** con el formato `Fila n - columna: qué pasa. Cómo arreglarlo.` (todos los errores de la fila juntos, sin códigos de regla, PC-02); se ignora al volver a importar (DN-08, DN-18, DN-CAL-69, DN-23). |
| PC-81 | **Notas finales en puntos.** Se importan en **puntos (0 – máx_tarea)** con la misma plantilla que la exportación del curso, y Órbita las convierte a % entero (PC-35). El rango se valida contra el máx_tarea **mostrado** (el del encabezado, 2 decimales, PC-34, PC-88); se aceptan valores con más de 2 decimales (DN-CAL-83); la conversión usa el exacto y el % resultante no pasa de 100. El valor es la **nota final**: no se le vuelve a aplicar penalización (DN-CAL-20, DN-CAL-71). |
| PC-82 | **Notas por criterio en puntos.** Se importan en **puntos (0 – máx_tarea × peso_criterio)** con la misma plantilla que la exportación de la tarea, y Órbita las convierte a % entero de la tarea, en la escala de PC-26 (PC-35); tras redondear se valida PC-26 y que la suma de los criterios no pase de 100 %. El rango se valida contra el máximo **mostrado** del criterio (el del encabezado: máx_tarea × peso repartido en cascada, PC-34, PC-88); la conversión usa el exacto (DN-CAL-35, DN-CAL-64, DN-CAL-71, DN-CAL-79). |
| PC-83 | **Notas importadas sin nivel.** Una nota importada es válida sin nivel elegido: la rúbrica se ve sin celda resaltada y con la marca "Nota importada". Una nota final importada no tiene detalle por criterio (DN-CAL-36). |
| PC-84 | **Columnas de las plantillas.** La clave es "Usuario" (nombre de usuario). "Nombre completo", la "Nota final", las columnas de reglas y las informativas (Estado, Observaciones, Resultado, Penalización tardía) se ignoran al importar: Órbita las recalcula (PC-30). Por eso pueden faltar en el archivo; las que se importan son obligatorias (DN-CAL-89). Un usuario **repetido** en el archivo manda todas sus filas a la plantilla de errores (DN-CAL-83). En una tarea grupal, las filas de un mismo grupo deben tener valores idénticos; si no, todas van a la plantilla de errores con PC-61. **Celda vacía:** no cambia nada (no crea ni borra la nota); una fila sin ninguna celda con valor se omite y no cuenta como error. Un valor en la celda de una tarea "No aplica" (PC-64) manda la fila a la plantilla de errores con PC-64 (DN-CAL-50, DN-CAL-70). |
| PC-85 | **Motivo único por archivo.** Si un archivo pisa notas ya publicadas (un valor **igual** al publicado no cuenta: no pide motivo ni avisa, DN-CAL-83), la revisión indica cuántas y pide **un motivo único** para todo el archivo; sin motivo, se rechaza con PC-73. Cada estudiante afectado recibe el aviso del cambio y cada nota afectada guarda ese motivo en la auditoría. Igual con una importación de pesos sobre un curso o programa con notas, o de asistencia con el curso inactivo: indica cuántas notas se recalculan, pide un motivo único y, sin él, se rechaza con PC-19 (DN-CAL-62, DN-CAL-76). |
| PC-86 | **Importación de tareas.** Cada fila de la hoja `Tareas` trae nombre, tipo (Calificable o Material), modalidad (Individual o Grupal) y grupos, tipo de entrega (Dot, Byte o Repo), fecha límite, tolerancia en **horas** (`0` = no acepta tardías), penalización tardía (%), checkpoint, **peso en el curso (%)** y, opcionales, publicación de notas, comentarios de auxiliares, recordatorio al profesor e instrucciones; una celda vacía copia la configuración del curso (DN-11). Clave: el nombre, único en el curso, hasta 31 caracteres y sin `: \ / ? * [ ]`; la rúbrica de cada calificable va en la hoja con su nombre. Un nombre que ya existe solo aporta su peso y sus demás campos deben coincidir. El archivo es **todo o nada**, porque las calificables forman el plan completo del curso (PC-12, PC-16): ante cualquier error no se crea nada y se descarga un informe con todas las filas erróneas y su motivo. Son errores: fecha límite pasada o fuera del periodo del curso (la tolerancia puede pasar el fin), penalización > 0 con tolerancia 0, un material con datos de tarea (peso, fecha, tolerancia, checkpoint), un grupo inexistente o que rompe PC-63, % con decimales (PC-35) y pesos que no suman 100 %. Una grupal sin grupos queda "Sin grupos" y una calificable sin hoja de rúbrica, "Sin rúbrica": ninguna se publica hasta completarse. Las tareas se crean en **borrador**; al publicarlas, el estudiante recibe **un solo aviso** resumido. Al **clonar** un curso (exportar el libro e importarlo en otro), la revisión propone desplazar las fechas N semanas enteras según el inicio del curso nuevo y el profesor confirma. Importan el profesor del curso y el admin; con el curso terminado, solo el admin y con motivo (PC-19, DN-CAL-86, DN-CAL-87, DN-CAL-88). |

> Las plantillas de exportación **son también** las de importación: el formato es uno solo (PC-01). Cada plantilla, con su ejemplo, está en [Formatos de archivo](12-formatos-de-archivo.md).
