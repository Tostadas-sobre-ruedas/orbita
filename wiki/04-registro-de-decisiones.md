# 04. Registro de decisiones

Aquí está todo lo que el equipo ya decidió sobre el negocio de Órbita: cómo funciona, qué se permite y qué se rechaza. Cada decisión responde una pregunta que las reglas no cerraban y **está vigente** mientras otra no la reemplace. Las reglas de [Negocio y dominio](02-negocio-y-dominio.md) y de cada epic ya incorporan estas decisiones y las citan por su código.

Hay una hoja por ámbito, cada una con su propia numeración, para que cada epic registre sus decisiones sin chocar con las de los demás:

| Hoja | Prefijo | Qué decide |
|------|---------|------------|
| [Decisiones transversales](04-registro-de-decisiones/01-transversales.md) | DN | Lo que afecta a todo Órbita |
| [Decisiones de Calificaciones](04-registro-de-decisiones/02-calificaciones.md) | DN-CAL | Lo que solo afecta al epic Calificaciones |
| [Decisiones de Mobile](04-registro-de-decisiones/03-mobile.md) | DN-MOB | Lo que solo afecta al epic Mobile |

Una decisión se cita con su prefijo y su número: DN-01, DN-CAL-05, DN-MOB-02. "DN" quiere decir decisión de negocio.

> [!NOTE]
> Aquí solo hay decisiones de negocio y de dominio. Las decisiones técnicas (con qué se construye Órbita) no se registran en esta wiki.

## Cómo agregar o cambiar una decisión

1. Elige la hoja: la transversal si la decisión afecta a más de un epic; si no, la de tu epic.
2. Agrega una fila al final de esa hoja con el siguiente número libre de su prefijo (por ejemplo, `DN-CAL-89`), el tema, la pregunta que responde y la decisión.
3. Para cambiar una decisión vigente no edites la fila vieja: agrega una nueva que diga "Reemplaza a DN-CAL-xx" y marca la vieja con "Reemplazada por DN-CAL-yy" al inicio de su columna Decisión. Si la nueva cambia de ámbito, va en la hoja que le corresponde.
4. Si la decisión cierra una pregunta abierta, quítala de [Preguntas abiertas](02-negocio-y-dominio/07-preguntas-abiertas.md) o de la página de preguntas de su epic.
5. Actualiza las páginas de reglas que la decisión cambia y cítala ahí.

## Hoja para un epic nuevo

Cuando tu epic tome su primera decisión:

1. Elige un prefijo `DN-` más tres letras mayúsculas que no use otra hoja de la tabla de arriba (por ejemplo, `DN-ENT` para Entregas).
2. Crea la hoja `Decisiones de Nombre` (el mismo nombre que va tras "Epic" en la página índice de tu epic), con la tabla `| ID | Tema | Pregunta | Decisión |` numerada desde 01.
3. Suma tu hoja a la tabla de arriba.
