# 02. Reglas de la app

- **Compartir hacia Órbita:** desde la app de DOT o Byte, el estudiante comparte el enlace de su Dot o su Byte con Órbita para entregarlo, sin copiarlo y pegarlo.
- **Sin conexión, solo lectura** (DN-MOB-04): sin conexión se ven las tareas, las fechas y las notas consultadas por última vez, marcadas como desactualizadas.
- **Entregar exige conexión** (DN-MOB-04): sin conexión, la entrega se rechaza al instante con un mensaje y el enlace pegado se conserva en el campo. Órbita no guarda entregas para enviarlas más tarde: la hora de entrega la fija Órbita al recibirla, y una entrega enviada después podría quedar tardía sin que el estudiante lo sepa.
- **Dots y Bytes se abren fuera de la app** (DN-MOB-05): la tarjeta del enlace abre el Dot o el Byte en su propia app o en el navegador. Verlo dentro de Órbita es solo de la pantalla dividida web.
- **Avisos que llevan al lugar:** tocar un aviso abre directamente la tarea o la nota de la que habla.

**Entregar desde el teléfono** (DN-MOB-04):

::block-diagram
```mermaid
  flowchart TD
    E["Pegar el enlace o compartirlo<br/>desde la app de DOT o Byte"] --> V{"¿Enlace válido?"}
    V -->|"no"| X["Rechazo con mensaje"]
    V -->|"sí"| N{"¿Hay conexión?"}
    N -->|"no"| R["Rechazo inmediato con mensaje<br/>el enlace queda en el campo"]
    N -->|"sí"| S["Se envía<br/>la hora la fija Órbita al recibirla"]
    class X,R rechazo
    class S ok
    classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
classDef ok fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20
```
::
