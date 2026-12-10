# 01. Cómo agregar un epic

Cada epic documenta una parte del negocio de Órbita: para quién es, qué permite, cómo se ve y con qué reglas funciona. Parte de la [plantilla de epic](99-plantilla-de-epic.md), que tiene las páginas listas para completar.

## Qué escribir

1. **Página índice** (`NN. Epic Nombre`): en un párrafo, qué parte de Órbita cubre, para quién y qué problema resuelve.
2. **Alcance y capacidades:** qué hace cada rol en el epic y la lista de capacidades (verbo + objeto), cada una con las reglas y decisiones que aplica. Las historias de usuario se escriben a partir de aquí.
3. **Pantallas y flujos:** lo esencial de cada pantalla, su regla de oro y el paso a paso de los flujos, con quién hace cada paso. El flujo con más riesgo de usabilidad se marca como el flujo a prototipar y probar.
4. **Reglas de negocio:** las reglas propias del epic, una por fila, con un código del prefijo del epic: qué se valida y qué pasa si no se cumple.
5. **Preguntas abiertas del epic:** lo que falta definir, con el siguiente P-xx libre de [Preguntas abiertas](../02-negocio-y-dominio/07-preguntas-abiertas.md).

Borra las páginas que no uses y agrega las que necesites (por ejemplo, una por flujo largo). Suma tu epic a la tabla de la página [Epics](../03-epics.md).

## Reglas de contenido

- **Solo negocio y dominio.** Ninguna página nombra una tecnología: ni productos, ni lenguajes, ni servicios, ni nombres de componentes. Se describe qué hace Órbita y con qué reglas, no con qué se construye.
- **Sin fuentes externas.** La wiki es la referencia: una regla no cita un documento de origen, sino otras reglas y decisiones de la wiki.
- **Cita, no repitas.** Lo que ya está en [Negocio y dominio](../02-negocio-y-dominio.md) o en otro epic se cita por su código (CONF-P2, PC-44, DN-11).
- **Las decisiones van al registro.** Cada decisión del epic va en su hoja del [registro de decisiones](../04-registro-de-decisiones.md), con el prefijo `DN-` más tres letras (`DN-ENT-01`, `DN-ENT-02`…). Las que afectan a todo Órbita van en las [decisiones transversales](../04-registro-de-decisiones/01-transversales.md).
- **Las preguntas de todos, aparte.** Solo las preguntas que afectan a todo Órbita van en [Preguntas abiertas](../02-negocio-y-dominio/07-preguntas-abiertas.md).
- **Diagramas de negocio.** Si un flujo tiene decisiones o estados, dibújalo con los roles y los pasos del negocio, como los del [epic Calificaciones](02-calificaciones.md).
