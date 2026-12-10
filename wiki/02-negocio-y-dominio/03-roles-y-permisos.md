# 03. Roles y permisos

## Reglas generales

- **Multirol:** una persona puede tener más de un rol dentro de la organización.
- **Los roles se habilitan en un programa.** Dentro de cada curso, la persona tiene **un solo rol**. Ejemplo: es profesor en "Backend" y estudiante en "UI/UX" del mismo programa.
- **Los admins son globales** en toda la plataforma, no por programa.
- Lo que una persona puede hacer depende de su rol en cada programa y curso.
- Un estudiante **nunca** ve notas ni entregas de otro, salvo las de su propio grupo.

Ejemplo de multirol:

::block-diagram
```mermaid
flowchart LR
  PE(("Una persona")) --> PR["Programa Talento DEV v10<br/>roles habilitados: profesor y estudiante"]
  PR --> B["Curso Backend<br/>un solo rol: profesor"]
  PR --> U["Curso UI/UX<br/>un solo rol: estudiante"]
  AD(("Un admin")) -.->|"global, no depende del programa"| TODO["Toda la plataforma"]
```
::

## Matriz de roles

| Rol | Alcance | Qué hace |
|-----|---------|----------|
| **Admin** | Global | Crea, edita y borra usuarios (a mano o con una carga masiva), roles, programas, cursos, sesiones y tareas en cualquier nivel. Edita grupos de programa. Fija CONF-A1, CONF-A2, CONF-A3 y CONF-A4 (y decide si los profesores pueden cambiar CONF-A4), y el plan de ponderación del programa. Gestiona la papelera. Resuelve las solicitudes de cambio de nota y de credenciales. Ve reportes globales. |
| **Profesor** | Su curso | Crea, edita y borra las sesiones y tareas del curso. Publica material como Dots y Bytes. Revisa entregas en DOT. Califica con rúbrica. Pasa lista. Envía avisos y pedidos de revisión a los auxiliares. Edita los grupos del curso. Configura CONF-P1 a CONF-P8. |
| **Auxiliar** | Su curso | Accede a las tareas y deja feedback en las entregas (el estudiante lo ve al instante). **No califica ni pasa lista, y no ve los valores de las notas** ni el libro de notas. Comenta solo si el profesor activa CONF-P1 (DN-CAL-44, DN-CAL-45). |
| **Estudiante** | Su curso | Ve el programa y el material. Ve la rúbrica de cada tarea. Entrega enlaces a un Dot, un Byte o un repo. Ve y exporta sus notas y el feedback. Recibe notificaciones. |

> Al auxiliar a veces se le dice "mentor": es **el mismo rol**, y el nombre oficial es Auxiliar (DN-03).

## Permisos relacionados con calificaciones

| Acción | Admin | Profesor | Auxiliar | Estudiante |
|--------|:-----:|:--------:|:--------:|:----------:|
| Fijar el máximo de puntos del programa (CONF-A1) | ✔ | — | — | — |
| Fijar la nota mínima de aprobación del programa (CONF-A2) | ✔ | — | — | — |
| Ajustar la nota mínima de aprobación del curso (CONF-P3) (antes del inicio o con el curso activo) | ✔ | ✔ | — | — |
| Repartir los pesos de los cursos en el programa | ✔ | — | — | — |
| Repartir los pesos de las tareas en el curso (antes del inicio o con el curso activo) | ✔ | ✔ | — | — |
| Cambiar el plan, CONF-P3, las reglas o la asistencia de un curso inactivo (DN-CAL-13, DN-CAL-58) | ✔ | — | — | — |
| Crear o importar una rúbrica | ✔ | ✔ | — | ver |
| Calificar (también por primera vez con el curso inactivo, en pantalla: DN-CAL-56, DN-CAL-69) | ✔ | ✔ | — | — |
| Dejar feedback | ✔ | ✔ | ✔ (si CONF-P1) | — |
| Ver los valores de las notas y el libro de notas | ✔ | ✔ (su curso) | — (DN-CAL-44) | solo las propias publicadas |
| Editar una nota con el curso activo | ✔ | ✔ | — | — |
| Editar una nota ya guardada con el curso inactivo | concede | ejecuta una vez tras la aprobación (DN-CAL-61) | — | — |
| Publicar notas en lote | ✔ (solo web, DN-MOB-02) | ✔ (web o app) | — | — |
| Registrar o importar asistencia | ✔ | ✔ (curso activo) | — | — |
| Configurar reglas de ponderación del programa | ✔ | — | — | — |
| Configurar reglas de ponderación del curso | ✔ | ✔ (antes del inicio o con el curso activo) | — | — |
| Exportar notas de una tarea o un curso | ✔ | ✔ (su curso) | — | solo su fila, notas publicadas (DN-CAL-55) |
| Exportar notas del programa | ✔ | — | — | solo su fila, notas publicadas (DN-CAL-55) |
| Importar o exportar las tareas de un curso (con rúbricas y pesos) y el libro del curso | ✔ (también con el curso terminado, con motivo) | ✔ (su curso, antes del fin, DN-CAL-86, DN-CAL-88) | — | — |
| Importar o exportar grupos | ✔ (de curso y de programa) | ✔ (de su curso, DN-26) | — | — |
| Exportar el seguimiento de entregas de una tarea (sin notas) | ✔ | ✔ | ✔ (DN-27) | — |
| Importar inscripciones a cursos | ✔ (DN-27) | — | — | — |
| Ver el historial de auditoría | ✔ | ✔ (su curso) | — (DN-CAL-44) | — |

> El plan de ponderación del programa lo guarda **solo el admin** (DN-CAL-27). Con el curso inactivo, el plan del curso también lo cambia solo el admin (DN-CAL-13).

## Roles en la app

| Rol | En la app |
|-----|-----------|
| Estudiante | Completo (DN-MOB-01) |
| Profesor | Ligero: bandeja, pendientes, avisos y "Publicar lote" (DN-MOB-03) |
| Auxiliar | Ligero: avisos y pendientes de su curso, es decir, los pedidos de revisión sin su feedback (DN-MOB-02, DN-CAL-46). Deja el feedback en la web |
| Admin | Solo web; en la app solo recibe avisos, sin muro ni preferencias, que ajusta en la web (DN-MOB-02). Si además tiene otro rol, la app le muestra las pantallas de ese rol (DN-MOB-07) |

## Flujo de cambio de nota con el curso inactivo

1. El curso ya no está activo (terminó su periodo, DN-14) y el profesor quiere cambiar una nota ya guardada (calificar por primera vez no lo necesita, DN-CAL-56).
2. El profesor envía una **solicitud** al admin, con el motivo.
3. El admin la concede o la rechaza. El profesor recibe una notificación con la decisión.
4. Si se concede, **el profesor** hace el cambio, no el admin: una sola edición, con valor libre (DN-CAL-61). Hay una sola solicitud pendiente por nota (DN-16).
5. El cambio queda auditado con su motivo.

::block-diagram
```mermaid
sequenceDiagram
  actor P as Profesor
  participant O as Órbita
  actor A as Admin
  actor E as Estudiante
  Note over P,O: Curso inactivo y nota ya guardada
  P->>O: Solicitud de cambio con motivo
  O-->>A: Aviso de solicitud (una pendiente por nota)
  alt El admin concede
    A->>O: Concede
    O-->>P: Aviso de la decisión
    P->>O: Una sola edición, con valor libre
    O->>O: Audita con el motivo y deja la nota en solo lectura
    O-->>E: Aviso del cambio, si la nota estaba publicada (PC-73)
  else El admin rechaza
    A->>O: Rechaza
    O-->>P: Aviso de la decisión
  end
```
::

## Credenciales

- Cada usuario tiene **nombre de usuario, correo y contraseña**, y puede recuperar su contraseña si la olvida.
- El usuario solo puede cambiar su **contraseña**. Para cambiar otra credencial envía una solicitud y **el admin hace el cambio** (DN-13).
- El perfil tiene foto, bio y preferencias de notificación.
