# 01. Visión y alcance

## Qué es Órbita

Órbita es una plataforma de gestión de aprendizaje. Organiza programas, cursos, sesiones, tareas, entregas, calificaciones y notificaciones. Tiene los roles admin, profesor, auxiliar y estudiante.

Su valor está en tres ideas:

- **Todo gira alrededor de la entrega.** Una entrega es un documento o un video vivo, sobre el que el profesor y el auxiliar conversan y anotan.
- **Las notas se calculan solas y siempre cuadran**, bajo un [protocolo de calificaciones](../03-epics/02-calificaciones/02-protocolo-de-calificaciones.md) único que rechaza al instante lo que no lo cumple.
- **Los datos se pueden mover:** casi todo se importa y se exporta con plantillas legibles, para que nadie calcule ni cargue notas a mano.

**Órbita no guarda archivos.** Los documentos se suben a **DOT** y los videos a **Byte**, dos productos de Business Media / DH. Órbita guarda el enlace y guía a la persona hasta ahí. Esto incluye los PDF que entregan los estudiantes: van dentro de un Dot (DN-02).

## Flujo principal

1. El admin crea el programa.
2. El profesor publica una tarea con su material en un Dot y un Byte.
3. El estudiante entrega su Dot o Byte desde la web o desde la app.
4. El profesor lo revisa en DOT y lo califica.
5. El estudiante recibe la notificación y ve su nota.

::block-diagram
```mermaid
sequenceDiagram
  actor A as Admin
  actor P as Profesor
  actor E as Estudiante
  participant O as Órbita
  participant DB as DOT y Byte
  A->>O: Crea el programa
  P->>DB: Prepara el material como Dot y Byte
  P->>O: Publica la tarea con los enlaces
  O-->>E: Aviso de tarea nueva
  E->>DB: Prepara su Dot o Byte
  E->>O: Entrega el enlace desde la web o la app
  P->>DB: Revisa y anota la entrega
  P->>O: Califica con la rúbrica y publica
  O-->>E: Notificación de la nota
  E->>O: Ve su nota y el feedback
```
::

## Tamaño de una organización

Una organización típica, para dimensionar los flujos y las pantallas:

| Dato | Valor |
|------|-------|
| Usuarios registrados | 500 |
| Admins / Profesores / Estudiantes / Auxiliares | 2–5 / 20–40 / 400–460 / 5–10 |
| Programas activos | 20 |
| Entregas por semana | 2.000 |
| Momento de más uso | El cierre de las tareas: hasta 150 personas a la vez y 50 entregas por minuto |

## Público

- **Público cerrado:** nadie de fuera puede crearse una cuenta. Las cuentas las crean los admins, a mano o con una carga masiva.
- **Público abierto:** una página de presentación y, opcionalmente, una demo con pantallas simuladas.

## Alcance

**Dentro:** acceso con usuario y roles, estructura académica (programas, cursos, sesiones y tareas), materiales y entregas como enlaces a DOT y Byte, calificación con rúbrica, libro de notas, notificaciones, asistente con IA (que sugiere, nunca califica: PC-05), app para el teléfono y panel de métricas (promedios, estudiantes en riesgo).

**Fuera:** integración automática con DOT y Byte, guardar archivos propios, pagos, videoconferencia, foros públicos, varios idiomas y varias organizaciones dentro de una misma Órbita.

**Una Órbita por organización.** Cada organización tiene la suya, con sus usuarios, programas y configuración.

## DOT y Byte desde Órbita

Cómo se ve un Dot o un Byte desde Órbita (DN-09):

| Dónde | Qué pasa |
|-------|----------|
| En cualquier pantalla | Una **tarjeta** con el ícono de DOT o Byte y el título; el enlace está validado y abre en DOT o Byte |
| En la pantalla dividida web para calificar | Órbita intenta mostrar el Dot o el Byte **dentro de la pantalla**; si no puede, muestra el botón "Abrir en DOT/Byte" (ver [Epic Calificaciones](../03-epics/02-calificaciones.md)) |
| En la app | Siempre se abre en la app de DOT o Byte, o en el navegador (DN-MOB-05) |

Para que el profesor pueda abrir y anotar las entregas, el estudiante las comparte como **"cualquiera con el enlace puede comentar"**. Órbita lo indica al entregar, pero no verifica permisos (DN-10).

::block-diagram
```mermaid
flowchart TD
  L["Enlace validado a un Dot o un Byte<br/>tarjeta con ícono y título"] --> D{"¿Desde dónde<br/>se abre?"}
  D -->|"pantalla dividida web"| I{"¿Se puede mostrar<br/>dentro de Órbita?"}
  I -->|"sí"| IF["Se ve dentro de la pantalla"]
  I -->|"no"| BT["Botón 'Abrir en DOT/Byte'"]
  D -->|"resto de la web"| T["Se abre en DOT o Byte"]
  D -->|"app"| N["App de DOT o Byte, o navegador<br/>(DN-MOB-05)"]
```
::

## Ideas a futuro

- Convertir un PDF entregado en un Dot. Necesita la integración automática con DOT, que hoy está fuera del alcance.
- Clonar un programa completo como una nueva versión.
