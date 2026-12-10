# 02. Epic Calificaciones

Calificaciones cubre todo lo que toca una nota: rúbricas, planes de ponderación, la bandeja y la pantalla de calificación, publicación, libro de notas, reglas de ponderación (asistencia), importación y exportación. Todo funciona bajo el [protocolo de calificaciones](02-calificaciones/02-protocolo-de-calificaciones.md): un único conjunto de reglas que rechaza al instante lo que no lo cumple.

- [Pantallas y flujos](02-calificaciones/01-pantallas-y-flujos.md): bandeja, pantalla dividida, vistas del estudiante y libro de notas.
- [Protocolo de calificaciones](02-calificaciones/02-protocolo-de-calificaciones.md): las reglas PC-xx, divididas por sección.

## Capacidades del epic

Lo que el epic tiene que permitir. Cada capacidad cita las reglas del protocolo y las decisiones que aplica; las historias de usuario se escriben a partir de aquí.

| # | Capacidad | Reglas y decisiones |
|---|-----------|---------------------|
| C-01 | Configurar CONF-A1 y CONF-A2 (nota mínima de aprobación) en el programa | PC-10, PC-55 |
| C-02 | Guardar el plan de ponderación completo: cursos en el programa (solo admin) y tareas en el curso | PC-11, PC-12, PC-14 a PC-17 |
| C-03 | Crear o editar la rúbrica de una tarea en el formato oficial; solo textos si ya hay entregas calificadas | PC-13, PC-15, PC-20 a PC-24, PC-29 |
| C-04 | Importar una rúbrica desde una plantilla (XLSX, CSV o TXT, una sola importación) | PC-01, PC-80, sección 3.3, DN-CAL-84 |
| C-05 | Bandeja de entregas por estado (incluida "No entregada"), con filtros y opción de ocultar bajas (CONF-P7) | PC-44 |
| C-06 | Pantalla dividida con el Dot o el Byte a un lado (o "Abrir en DOT/Byte" si no se puede mostrar) y panel de calificación plegable | DN-09 |
| C-07 | Calificar: elegir nivel, escribir % y ver el nivel resaltado | PC-25 a PC-28, PC-35 |
| C-08 | Feedback en texto o con un Byte | — |
| C-09 | Feedback del auxiliar (si CONF-P1) | — |
| C-10 | Calificar una tarea grupal y propagar la nota; rechazar un estudiante en dos grupos de la misma tarea | PC-60 a PC-63 |
| C-11 | Aplicar la penalización por entrega tardía (% fijo, piso 0), también a grupos | PC-40 a PC-43, PC-45 |
| C-12 | Publicar notas, inmediata o con el botón "Publicar lote" cuando se cumple la condición | PC-70, PC-74, PC-75 |
| C-13 | Editar una nota con el curso activo | PC-71, PC-73 |
| C-14 | Pedir, aprobar y ejecutar un cambio de nota con el curso inactivo | PC-72 |
| C-15 | Libro de notas con notas ponderadas en puntos (o en % si el curso está pendiente de ponderar) y estado aprobado/reprobado | PC-17, PC-30 a PC-35, PC-55 |
| C-16 | Configurar reglas de ponderación en el curso (CONF-P6) o el programa (CONF-A3) | PC-50 a PC-53, PC-56 |
| C-17 | Exportar notas desde una tarea, un curso o el programa, con columnas ocultables | PC-31, PC-32, PC-52 |
| C-18 | Importar notas por criterio y notas finales de tarea (en puntos, convertidas a % entero) | PC-35, PC-80 a PC-85 |
| C-19 | Importar los pesos de los cursos del programa (los de las tareas van en C-32) | PC-11, PC-15, PC-80, DN-CAL-86 |
| C-20 | Vista del estudiante: rúbrica antes de entregar; % y puntos por tarea y acumulado del curso y del programa después | PC-24, PC-33; un estudiante nunca ve notas de otro |
| C-21 | Herencia de la configuración de calificación (copia curso → tarea) al crear y al clonar | DN-11 |
| C-22 | Auditoría de cambios de nota, de plan y de asistencia | PC-06, PC-19, PC-54 |
| C-23 | Ajustar el plan de un curso en marcha: Órbita propone el reparto y el profesor confirma; recálculo y aviso si hay notas | PC-18, PC-19 |
| C-24 | Marcar "No entregada" con 0 % al vencer la tolerancia | PC-44 |
| C-25 | Pasar lista por sesión (profesor o admin) | PC-54 |
| C-26 | Importar asistencia con plantilla | PC-54, PC-80 |
| C-27 | Cambiar el plan de un curso inactivo (solo admin) | PC-19 |
| C-28 | Avisar al profesor de las entregas pendientes antes de la fecha límite (CONF-P8) y al alcanzarla | DN-CAL-53, DN-17 |
| C-29 | Exportar mis notas como estudiante (solo mi fila, notas publicadas) | PC-31, PC-33, DN-CAL-55 |
| C-30 | Configurar la reentrega tras calificar (CONF-A4, con candado) y atender una reentrega en la bandeja | PC-46, PC-47, DN-CAL-30, DN-CAL-34, DN-CAL-42 |
| C-31 | Pedir revisión a los auxiliares y seguir sus pedidos | DN-CAL-31, DN-CAL-46, DN-CAL-66 |
| C-32 | Importar y exportar las tareas de un curso con sus rúbricas y su plan; clonar un curso a otra edición | PC-86, DN-CAL-86, DN-CAL-87 |
| C-33 | Exportar el libro del curso en un XLSX | PC-87, DN-CAL-88 |
| C-34 | Importar y exportar grupos de curso y de programa | PC-63, PC-64, DN-26 |
| C-35 | Exportar el seguimiento de entregas de una tarea | PC-44, DN-27 |
| C-36 | Importar inscripciones a cursos (admin) | DN-27 |
| C-37 | Encabezados legibles, nombre de archivo, hoja Info y mensajes sin códigos en todas las plantillas | PC-02, PC-87, PC-88, DN-CAL-78 a DN-CAL-83, DN-22 a DN-25 |

## Ideas a futuro

| Idea | Condición |
|------|-----------|
| Generar rúbricas con ayuda de IA a partir del protocolo | La IA produce el formato de la [sección 3.3](02-calificaciones/02-protocolo-de-calificaciones/03-rubrica.md) y el profesor la revisa: la IA sugiere, nunca califica (PC-05) |
| Convertir los PDF entregados en Dots | Necesita la integración automática con DOT, fuera del alcance |
