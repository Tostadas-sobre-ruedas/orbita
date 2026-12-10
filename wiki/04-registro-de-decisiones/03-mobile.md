# 03. Decisiones de Mobile

Las decisiones de negocio que solo afectan al [epic Mobile](../03-epics/03-mobile.md). Se citan como DN-MOB-xx.

Cómo agregar o cambiar una decisión: ver el [Registro de decisiones](../04-registro-de-decisiones.md).

| ID | Tema | Pregunta | Decisión |
|----|------|----------|----------|
| DN-MOB-01 | Roles en la app | ¿Qué roles cubre? | **Estudiante completo y profesor ligero** (califica en web) |
| DN-MOB-02 | Auxiliar y admin en la app | DN-MOB-01 solo cubría estudiante y profesor | **Auxiliar ligero** (como el profesor ligero, en su curso). **Admin solo web**; en la app solo recibe avisos (con otros roles: DN-MOB-07) |
| DN-MOB-03 | Profesor ligero | ¿Solo ver? | **Ver y publicar lote**: bandeja, pendientes, solicitudes resueltas y el botón "Publicar lote" (DN-CAL-24). No califica ni edita notas |
| DN-MOB-04 | Sin conexión | La hora de entrega la fija Órbita; guardar una entrega para enviarla más tarde ocultaría que llega tarde | **Solo lectura de lo último consultado** (tareas, fechas y notas, marcadas como desactualizadas). **Entregar exige conexión**: sin conexión, rechazo inmediato con mensaje y el enlace pegado se conserva |
| DN-MOB-05 | Abrir un Dot o un Byte en la app | ¿Dentro de la app o fuera? | **Siempre fuera:** la tarjeta del enlace abre el Dot o el Byte en su propia app o en el navegador. Verlo dentro de Órbita queda solo para la pantalla dividida web (DN-09) |
| DN-MOB-06 | Progreso del programa en la app | No era medible | **Tareas entregadas / tareas publicadas** del programa (sin las "No aplica": DN-MOB-08) |
| DN-MOB-07 | Admin con otros roles en la app (DN-MOB-02) | Multirol: el admin puede ser también profesor, auxiliar o estudiante | La app muestra las **pantallas de sus otros roles**, con su muro de avisos y sus preferencias. Lo propio del admin solo llega como aviso y redirige a la web. Con solo el rol admin, ve únicamente el aviso de redirección |
| DN-MOB-08 | Progreso del programa con tareas "No aplica" (DN-MOB-06) | Quien tiene una tarea "No aplica" nunca llegaría al 100 % | **Se excluye:** una tarea "No aplica" no entra en el numerador ni en el denominador del progreso (como en "posibles", DN-CAL-57) ni aparece en las próximas fechas límite |
