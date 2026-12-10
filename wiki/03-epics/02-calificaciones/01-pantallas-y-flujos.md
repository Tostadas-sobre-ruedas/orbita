# 01. Pantallas y flujos

- **Bandeja de calificación** (profesor). Lista filtrable a la izquierda. Al elegir una entrega aparece el botón para abrir su Dot o Byte, y la rúbrica y la nota a la derecha.
- **Pantalla dividida**. Un lado muestra la entrega (el Dot, el Byte, el enlace o el video, dentro de la pantalla si se puede; si no, el botón "Abrir en DOT/Byte", DN-09). El otro muestra el **panel de calificación**, que se puede plegar. Regla: *un profesor califica una entrega sin salir de una sola pantalla.*
- **Flujo a prototipar y probar:** calificar **10 entregas seguidas**.
- **Notas** (estudiante): nota por actividad, feedback (texto o Byte) y promedio ponderado.
- **Libro de notas** (profesor y admin): por curso y por programa.

**Calificar entregas seguidas** (profesor, web):

::block-diagram
```mermaid
flowchart TD
  B["Bandeja: filtrar por estado"] --> S["Elegir la siguiente entrega"]
  S --> V{"¿El Dot o el Byte se puede<br/>mostrar dentro de Órbita?"}
  V -->|"sí"| IF["El Dot o el Byte se ve a un lado"]
  V -->|"no"| AB["Botón 'Abrir en DOT/Byte'"]
  IF --> R["Panel de calificación:<br/>nivel y % por criterio"]
  AB --> R
  R --> F["Feedback en texto o con un Byte"]
  F --> G["Guardar"]
  G --> Q{"¿Quedan entregas?"}
  Q -->|"sí"| S
  Q -->|"no"| P{"CONF-P2"}
  P -->|"a medida que califica"| PUB["Publicadas al guardar"]
  P -->|"en lote"| L["Publicar lote, cuando vence la tolerancia<br/>y todo lo recibido está calificado"]
```
::
