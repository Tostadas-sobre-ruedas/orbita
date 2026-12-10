# 08. Glosario

| Término | Definición |
|---------|-----------|
| **Órbita** | Plataforma de gestión de aprendizaje: programas, cursos, sesiones, tareas, entregas, calificaciones y notificaciones |
| **DOT / Dot** | Producto de Business Media para documentos y slides con anotaciones. Un "Dot" es un documento ahí |
| **Byte** | Producto de Business Media para videos cortos. Un "Byte" es un video ahí |
| **Organización** | Raíz del modelo. Cada organización tiene su propia Órbita |
| **Programa** | Conjunto de cursos (ej. "Talento DEV v10"). Tiene CONF-A1 |
| **Curso** | Espacio con un periodo activo donde se crean sesiones y tareas. Lo que en DH se llama "módulo" es un curso (DN-01) |
| **Sesión** | Clase o encuentro del curso en el calendario. No pondera |
| **Tarea / Actividad** | Trabajo a entregar (individual o grupal) con rúbrica y peso en el curso. Un material también es una actividad, pero no se califica |
| **Checkpoint** | Tarea marcada como importante y destacada en la línea de tiempo |
| **Entrega** | Enlace a un Dot, un Byte o un repo para una tarea, con versiones |
| **Entrega tardía** | Entrega después de la fecha límite pero dentro de la tolerancia. Lleva penalización |
| **No entregada** | Estado de quien no entregó al vencer la tolerancia (o la fecha límite si no hay tolerancia). Vale 0 % (PC-44) |
| **Penalización tardía** | % fijo que se descuenta de la nota obtenida en una entrega tardía, con piso 0 (CONF-P5) |
| **Tolerancia** | Tiempo extra configurable después de la fecha límite |
| **Rúbrica** | Tabla de criterios × niveles, con peso y nota. Es la identidad de la calificación |
| **Criterio** | Fila de la rúbrica, con su peso % |
| **Nivel** | Columna de la rúbrica (0..n) que describe un grado de logro. Orienta, pero no fija la nota |
| **Peso** | % entero que aporta un elemento a su nivel superior (criterio → rúbrica, tarea → curso, curso → programa) |
| **Nota ponderada** | Puntos exactos que resultan de repartir CONF-A1 por la jerarquía. Es lo único que se exporta y lo único con decimales: todo % es entero (PC-35). Se redondea a 2 decimales por mayor resto (PC-34) |
| **Mayor resto** | Forma de redondear los puntos que se muestran o exportan para que las partes de un nivel sumen exactamente su total. Se aplica en cascada, de arriba hacia abajo, así cada cifra se ve igual en todas las vistas (PC-34) |
| **Regla de ponderación** | Factor externo a las tareas (ej. asistencia) que afecta a la nota ponderada del curso o del programa |
| **Asistencia** | Registro por sesión (o importado) de presencia de cada estudiante. Es dato de entrada de las reglas de ponderación |
| **Nota mínima de aprobación** | % del máximo que hay que alcanzar para aprobar el programa (CONF-A2) o el curso (CONF-P3) |
| **Plan de ponderación** | Reparto completo de pesos de un nivel (cursos del programa o tareas del curso), en enteros, que debe sumar 100 %. Se guarda entero o se rechaza |
| **Sin ponderar** | Estado de una tarea calificable que todavía no está en el plan del curso. No se puede publicar |
| **Pendiente de ponderar** | Estado de un curso creado después del último plan del programa. Funciona y se ve en % (acumulado: obtenido % / posible %); sus puntos no suman al programa y no se exporta ni importa en puntos (PC-17) |
| **No aplica** | Tarea grupal que no cuenta para quien entró al grupo después de la primera entrega: no suma, no entra en "posibles" ni en la aprobación (PC-64) |
| **Curso activo / inactivo** | Activo hasta que termina su periodo; inactivo después. Antes del inicio se prepara libremente (DN-14) |
| **Nota importada** | Nota cargada desde una plantilla. No tiene nivel elegido y se marca así en la rúbrica (PC-83) |
| **Pedido de revisión** | Aviso del profesor a uno o varios auxiliares sobre una tarea (sus entregas recibidas al pedir) o una entrega. Queda pendiente hasta que el auxiliar deja su feedback o el profesor lo cancela; desactivar CONF-P1 lo cancela (DN-CAL-46, DN-CAL-66) |
| **Publicación de notas** | Momento en que el estudiante puede ver su nota (inmediata o en lote, CONF-P2) |
| **Publicar lote** | Botón que publica todas las notas de una tarea cuando venció la tolerancia (o la fecha límite, si no hay tolerancia) y todo lo recibido está calificado |
| **Solicitud de cambio de nota** | Pedido del profesor al admin para editar una nota ya guardada con el curso inactivo. Una sola pendiente por nota; concedida, habilita una edición (PC-72) |
| **Reentregada tras calificar** | Marca de una entrega reemplazada después de que el profesor guardó su nota, con CONF-A4 en "Permitir y mantener la nota" (PC-47) |
| **Grupo de programa / de curso** | Agrupación de estudiantes: centralizada y editada por el admin, o local y editada por el profesor |
| **Baja** | Estudiante dado de baja. Sus notas se conservan y se pueden ocultar |
| **Herencia** | Copia de valores de configuración de programa a curso y de curso a tarea al crear o clonar. Siempre editable y sin propagación posterior, salvo CONF-A4 con el candado cerrado (DN-CAL-30) |
| **Papelera** | Destino de un curso o programa borrado. El admin lo restaura, lo archiva o, si no tiene notas, lo borra definitivamente |
| **Carga masiva** | Importación desde una plantilla en dos fases: revisión y subida |
| **Plantilla de tareas** | Libro XLSX con la hoja `Tareas` (datos, configuración y peso de cada tarea) y una hoja por rúbrica. Crea las tareas de un curso y su plan de una vez (PC-86) |
| **Libro del curso** | Exportación XLSX de un curso con hojas Info, Tareas, rúbricas, Notas, Asistencia y Grupos. Sirve de respaldo y para clonar el curso a otra edición (DN-CAL-88) |
| **Hoja Info** | Hoja de todo XLSX exportado con el tipo, el programa, el curso o la tarea, quién y cuándo exportó (con segundos) y las opciones elegidas (PC-87) |
| **Seguimiento de entregas** | Exportación por tarea con el estado de cada estudiante o grupo, sin notas (DN-27) |
| **Sin rúbrica / Sin grupos** | Estados de una tarea importada a la que le falta la rúbrica o los grupos. No se publica hasta completarse (PC-86) |
| **Motivo** | Última columna de la plantilla de errores: `Fila n - columna: qué pasa. Cómo arreglarlo.`, sin códigos de regla (DN-23) |
| **Admin / Profesor / Auxiliar / Estudiante** | Roles. Ver [Roles y permisos](03-roles-y-permisos.md) |
| **CONF-A1…A4 / CONF-P1…P8** | Configuraciones oficiales. Ver [Configuraciones y herencia](04-configuraciones-y-herencia.md) |
| **PC-xx** | Reglas del protocolo de calificaciones. Ver [Protocolo de calificaciones](../03-epics/02-calificaciones/02-protocolo-de-calificaciones.md). Son para el equipo: el usuario nunca ve el código (DN-23) |
| **DN-xx / DN-CAL-xx / DN-MOB-xx** | Decisiones de negocio. Ver [Registro de decisiones](../04-registro-de-decisiones.md). Como los PC-xx, son para el equipo |
