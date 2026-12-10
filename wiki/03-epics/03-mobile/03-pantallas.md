# 03. Pantallas

| Pantalla | Lo esencial |
|----------|-------------|
| Inicio | Próximas fechas límite, avisos nuevos y progreso del programa (tareas entregadas / publicadas, sin las "No aplica", DN-MOB-06, DN-MOB-08). *Regla: en 5 segundos el estudiante sabe qué tiene que entregar y cuándo.* |
| Tareas | Lista con estado (pendiente, entregada, calificada, tardía); checkpoints destacados |
| Entregar | **Pegar el enlace de un Dot o un Byte en 3 toques.** Botones "Sube tu Dot" y "Graba tu Byte" y un campo que valida el enlace. Una guía breve recuerda compartir el enlace como "cualquiera con el enlace puede comentar" (DN-10). Avisa de la tolerancia y la penalización si la entrega será tardía |
| Notas | Por tarea, **% y puntos** (solo % si el curso está pendiente de ponderar, PC-17, con su acumulado obtenido % / posible %, DN-CAL-68), feedback (texto o Byte) y rúbrica con el nivel resaltado (PC-27). Acumulado del curso y del programa en puntos (PC-33). "No entregada" con 0 % cuando se publica (PC-44) |
| Notificaciones | Muro agrupado por curso, con opción de marcar como leídas |
| Profesor (ligero) | Pendientes por calificar, recordatorios, reentregas tras calificar y solicitudes de cambio de nota resueltas. Botón "Publicar lote" cuando corresponde |
| Auxiliar (ligero) | Avisos y pedidos de revisión pendientes de su curso. Sin notas ni acciones de calificación |

**Recibir y abrir una notificación** (el flujo a prototipar):

::block-diagram
```mermaid
sequenceDiagram
  participant O as Órbita
  actor E as Estudiante
  O-->>E: Aviso en el teléfono: nota publicada
  E->>O: Toca el aviso
  O-->>E: Abre directo la nota, con el feedback<br/>y la rúbrica con el nivel resaltado
```
::
