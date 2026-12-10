# 02. Modelo de dominio

## Jerarquía oficial

::block-diagram
```mermaid
flowchart TD
  ORG["Organización<br/>una por Órbita"] --> PROG["Programa<br/>ej. Talento DEV v10<br/>máximo de puntos CONF-A1"]
  PROG --> GP["Grupos de programa<br/>centralizados, solo los edita el admin"]
  PROG --> CUR["Curso<br/>ej. Backend<br/>periodo activo inicio–fin"]
  CUR --> GC["Grupos de curso<br/>los edita el profesor del curso"]
  CUR --> SES["Sesión<br/>clase o encuentro del calendario"]
  CUR --> TAR["Tarea / Actividad"]
  TAR --> RUB["Rúbrica<br/>identidad de la calificación"]
  TAR --> ENT["Entrega<br/>enlace a un Dot, un Byte o un repo,<br/>con versiones"]
  ENT --> CAL["Calificación"]
```
::

> **El nivel "Módulo" no existe en Órbita.** Lo que en DH se llama "módulo" (Backend, IA, etc.) es un **Curso**. Un curso es un espacio donde se crean tareas y, en paralelo, sesiones (DN-01).

## Entidades

Cómo se relacionan y cuántos de cada uno:

::block-diagram
```mermaid
erDiagram
  ORGANIZACION["Organización"]
  PROGRAMA["Programa"]
  CURSO["Curso"]
  SESION["Sesión"]
  ASISTENCIA["Asistencia"]
  TAREA["Tarea"]
  RUBRICA["Rúbrica"]
  CRITERIO["Criterio"]
  ENTREGA["Entrega"]
  VERSION["Versión"]
  CALIFICACION["Calificación"]
  ESTUDIANTE["Estudiante"]
  GRUPO_PROGRAMA["Grupo de programa"]
  GRUPO_CURSO["Grupo de curso"]
  ORGANIZACION ||--o{ PROGRAMA : "tiene"
  PROGRAMA ||--o{ CURSO : "reparte su 100 % entre"
  PROGRAMA ||--o{ GRUPO_PROGRAMA : "centraliza"
  CURSO ||--o{ GRUPO_CURSO : "tiene"
  CURSO ||--o{ SESION : "agenda"
  CURSO ||--o{ TAREA : "contiene"
  SESION ||--o{ ASISTENCIA : "registra"
  ESTUDIANTE ||--o{ ASISTENCIA : "tiene"
  TAREA ||--o| RUBRICA : "si es calificable, tiene una"
  RUBRICA ||--|{ CRITERIO : "tiene"
  TAREA ||--o{ ENTREGA : "recibe"
  ENTREGA ||--|{ VERSION : "guarda"
  ENTREGA ||--o| CALIFICACION : "recibe"
  ESTUDIANTE ||--o{ ENTREGA : "entrega"
  GRUPO_CURSO ||--o{ ENTREGA : "entrega si es grupal"
  GRUPO_PROGRAMA ||--o{ ENTREGA : "entrega si es grupal"
  GRUPO_CURSO }o--o{ ESTUDIANTE : "agrupa"
  GRUPO_PROGRAMA }o--o{ ESTUDIANTE : "agrupa"
```
::

### Organización
- Es la raíz de todo. Cada organización tiene su propia Órbita.

### Programa
- Se crea, edita y borra con fechas, responsable y estado: borrador, publicado o archivado.
- Define el **máximo de puntos del programa** (CONF-A1, entero entre 10 y 100.000), que equivale al 100 %. Es obligatorio al crearlo (DN-20).
- Define la **nota mínima de aprobación** (CONF-A2, obligatoria), que cada curso copia al crearse.
- Reparte el 100 % entre **todos** sus cursos con un **plan de ponderación** que guarda solo el admin (pesos enteros; DN-CAL-60).
- Todo % es **entero**; solo las notas ponderadas (puntos) llevan decimales. Un % derivado (nota del curso en %, % de asistencia) se muestra entero y se compara exacto (DN-CAL-63, DN-CAL-67).
- Puede tener **reglas de ponderación** propias, por ejemplo de asistencia global.
- Tiene calendario con sesiones, checkpoints y feriados.

### Curso
- Tiene un **periodo activo**. Mientras está activo, el profesor puede editar notas libremente. Antes del inicio lo prepara libremente; queda **inactivo** al terminar su periodo (DN-14).
- Si todavía no está en el plan del programa (se creó después del último plan), funciona y se ve en % (también su acumulado: obtenido % / posible %) y sus puntos quedan "pendientes de ponderar" (PC-17, DN-CAL-38, DN-19, DN-CAL-68).
- Con el curso **inactivo**, el plan, CONF-P3, las reglas del curso y la asistencia los cambia solo el admin (PC-19). Calificar por primera vez (en pantalla; no por importación) y publicar borradores sigue permitido (PC-72, DN-CAL-56, DN-CAL-58, DN-CAL-69).
- Tiene su peso (%) dentro del programa y reparte su 100 % entre sus tareas calificables con su **plan de ponderación** (ver [protocolo §2](../03-epics/02-calificaciones/02-protocolo-de-calificaciones/02-jerarquia-de-ponderacion.md)).
- Define la configuración que copian sus tareas al crearse (sin propagación posterior). Ver [Configuraciones y herencia](04-configuraciones-y-herencia.md).

### Sesión
- Clase o encuentro dentro del curso. Se crea junto con las tareas.
- No pondera en la calificación (PC-14).
- En cada sesión se registra la **asistencia** (profesor o admin), Presente o Ausente, que alimenta las reglas de ponderación (PC-54). Con el curso activo es carga de datos, sin motivo ni aviso (DN-CAL-49, DN-CAL-75).

### Tarea / Actividad
- Puede ser **material** o **tarea**.
- Es individual o grupal. Tiene instrucciones, fecha límite, tipo de entrega esperado (Dot, Byte o repo) y rúbrica.
- **Checkpoint:** tarea marcada como importante. Se destaca en la línea de tiempo, el calendario y las notificaciones, y se califica como cualquier otra.
- **Entrega tardía:** se configura si hay tolerancia, cuánto tiempo (CONF-P4) y qué penalización (CONF-P5: % fijo sobre la nota, con piso 0).
- **Sin peso no se publica:** una tarea calificable fuera del plan del curso queda "sin ponderar" (PC-17).
- **Clonado:** se puede clonar a otro curso o al mismo, con nueva fecha. Las configuraciones heredadas se pueden editar en el clon.
- Exposiciones, proyectos y foros también son tareas, porque se califican con rúbrica.
- Tiene un hilo de discusión propio con menciones.

### Entrega
- Es un enlace a un Dot, un Byte o un repo permitido, con el formato validado.
- Se puede reentregar hasta la fecha límite (más la tolerancia) y queda historial de versiones. Cuenta la última versión (PC-46). Si la entrega ya tiene nota (desde que el profesor la guarda), decide CONF-A4 (PC-47, DN-CAL-30, DN-CAL-33, DN-CAL-42).
- **La hora de entrega la fija Órbita**, no el dispositivo de quien entrega.
- Ninguna entrega aceptada puede perderse.
- En una tarea grupal, **cualquier integrante entrega en nombre del grupo**.
- El estudiante comparte su Dot o Byte como **"cualquiera con el enlace puede comentar"**. Órbita valida el formato del enlace, no los permisos.
- Sin entrega al vencer la tolerancia (o la fecha límite si no hay tolerancia), queda **"No entregada" con 0 %** (PC-44).

### Calificación
- Sale de aplicar la rúbrica. Se rige por el [protocolo de calificaciones](../03-epics/02-calificaciones/02-protocolo-de-calificaciones.md).
- Lleva feedback en texto o un enlace a un Byte.

## Grupos

| Aspecto | Grupo de programa | Grupo de curso |
|---------|-------------------|----------------|
| Quién lo edita | Solo el admin | El profesor de ese curso |
| Alcance | Centralizado: todos los cursos del programa lo usan | Interno del curso |
| Actualización | Un cambio se refleja en todos los cursos | Local |
| Clonado | — | Se puede clonar de un curso a otro |

- La pertenencia se puede editar. Para una tarea, los integrantes quedan **congelados desde su primera entrega** (PC-64): quien entra después no entrega esa tarea y la tiene como "No aplica" (DN-15, DN-CAL-57).
- Un estudiante puede estar en **varios grupos** dentro del mismo curso, pero **nunca en dos grupos asignados a la misma tarea**: esa asignación se rechaza (PC-63).
- Las tareas grupales se asignan directamente a un grupo.
- **La nota del grupo se copia a cada integrante y es siempre idéntica.** No hay ajuste individual.

## Bajas de estudiantes

- Las notas del estudiante dado de baja **se conservan**.
- Una configuración decide si aparece o no en la bandeja, el libro de notas y las exportaciones. Cuando aparece, va marcado como "baja". En la exportación del programa se elige al exportar (DN-CAL-43).
- No recibe "No entregada" en las tareas que vencen después de su baja (DN-CAL-52).

## Borrados

- Borrar un curso o un programa no lo elimina: va a una **papelera** y el admin lo puede restaurar (DN-12).
- Si tiene **notas publicadas**, no se puede vaciar de la papelera: solo se **archiva**, y las notas históricas se conservan (DN-12).
- Si no tiene notas, el **borrado definitivo** desde la papelera pide confirmación en varios pasos.
- Todo borrado queda en la auditoría.

::block-diagram
```mermaid
stateDiagram-v2
  state "Vigente" as V
  state "En la papelera" as P
  state "Archivado" as A
  state "Borrado definitivo" as B
  [*] --> V
  V --> P : se borra
  P --> V : el admin lo restaura
  P --> A : tiene notas publicadas, solo se archiva
  P --> B : sin notas, borrado definitivo con confirmación en varios pasos
  B --> [*]
  note right of P
    Todo borrado queda en la auditoría
  end note
```
::

## Línea de tiempo

Línea de tiempo basada en recordatorios, con marcadores en los momentos clave de las actividades (entregas, checkpoints, sesiones).
