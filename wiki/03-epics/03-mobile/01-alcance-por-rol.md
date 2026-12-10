# 01. Alcance por rol

| Rol | En la app |
|-----|-----------|
| **Estudiante** | Completo para su día a día: inicio, tareas, entregar, notas, notificaciones e hilos |
| **Profesor (ligero)** | Recibe notificaciones y ve su bandeja, sus pendientes y las solicitudes resueltas. Puede pulsar **"Publicar lote"** cuando se cumple la condición (PC-75). **No califica ni edita notas: eso es en web.** (DN-MOB-03) |
| **Auxiliar (ligero)** | Una vista ligera como la del profesor, en su curso: notificaciones y pendientes, que para él son los pedidos de revisión sin su feedback (no las entregas por calificar). No publica notas ni ve sus valores; deja el feedback en la web (DN-MOB-02, DN-CAL-44, DN-CAL-46). |
| **Admin** | **Solo web.** En la app solo recibe avisos: sin muro ni preferencias. Si además tiene otro rol, ve las pantallas de ese rol (DN-MOB-02, DN-MOB-07). |

Qué ve cada persona al abrir la app:

::block-diagram
```mermaid
flowchart TD
  L["Entra a la app con su usuario"] --> R{"Roles de la persona"}
  R -->|"estudiante"| E["App completa: inicio, tareas, entregar,<br/>notas, notificaciones e hilos"]
  R -->|"profesor"| P["Vista ligera: bandeja, pendientes,<br/>avisos y Publicar lote"]
  R -->|"auxiliar"| A["Vista ligera: avisos y pedidos<br/>de revisión sin su feedback"]
  R -->|"solo admin"| AD["Solo el aviso de redirección a la web"]
  PU["Aviso de lo que pide una decisión del admin"] -.->|"redirige"| W["Se resuelve en la web"]
```
::

Un admin que además tiene otro rol ve las pantallas de ese rol (DN-MOB-07).
