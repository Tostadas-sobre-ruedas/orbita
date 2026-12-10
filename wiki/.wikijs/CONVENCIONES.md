# Convenciones de los archivos de la wiki

La wiki solo habla del negocio y del dominio de Órbita. Lo que sigue es cómo se escriben sus archivos; vive aquí, fuera de las páginas, porque no es contenido de negocio. Cómo se levanta y se sincroniza Wiki.js está en [LEEME.md](LEEME.md).

## Crear un epic

Cada epic es una página índice y una carpeta con sus páginas hijas, dentro de `03-epics/`. La plantilla `03-epics/99-plantilla-de-epic.md` (con su carpeta) tiene la estructura lista para copiar.

1. Copia la plantilla con el siguiente número libre antes del 99. Por ejemplo, para un epic "Entregas":

   ```
   cd 03-epics
   cp 99-plantilla-de-epic.md 04-entregas.md
   cp -r 99-plantilla-de-epic 04-entregas
   ```

2. En `04-entregas.md` cambia el título a `# 04. Epic Entregas`, escribe el resumen y corrige los enlaces a las hijas para que apunten a `04-entregas/…`.
3. Completa cada página hija según la página "Cómo agregar un epic" de la wiki. Borra las que no uses y agrega las que necesites.
4. Suma tu epic a la tabla de `03-epics.md`.
5. Si el epic toma decisiones, crea su hoja `04-registro-de-decisiones/NN-tu-epic.md` con el siguiente número libre y súmala a la tabla de `04-registro-de-decisiones.md`.
6. Haz commit desde la raíz del repositorio (si trabajas en un clon, haz también `git push`):

   ```
   git add -A
   git commit -m "Epic Entregas"
   ```

7. Wiki.js toma el commit en menos de un minuto. Revisa en la wiki que las páginas y los diagramas se vean bien. En Wiki.js, ponle a la carpeta nueva el título de su página índice (gestor de archivos → la carpeta → Renombrar, cambiando solo el título): Wiki.js no guarda los títulos de carpeta en el repositorio.

Crea las páginas y carpetas nuevas en el repositorio, no en Wiki.js: Wiki.js no sigue las reglas de nombres de abajo. Corregir una página existente en Wiki.js sí está bien: guarda el cambio como un commit en `main` y le agrega al archivo un encabezado `---` con título y fechas. Antes de seguir editando en tu copia, trae ese commit con `git pull` (en un clon) o con nada (en la copia que monta Wiki.js, que se actualiza sola).

## Reglas de los archivos

- Nombres en minúsculas, sin tildes ni espacios y con dos cifras delante: `04-entregas.md`, `04-entregas/02-pantallas-y-flujos.md`. El número fija el orden de los archivos y es parte de la dirección de la página en Wiki.js (`/wiki/03-epics/04-entregas`). La única excepción es `README.md`, la portada.
- Una carpeta siempre va acompañada de su página índice con el mismo nombre (`04-entregas/` ↔ `04-entregas.md`).
- La primera línea de cada página es su título: `# Título`. Wiki.js la usa como nombre de la página. Si el archivo empieza con un bloque de metadatos entre `---`, el título va justo después y debe coincidir con el `title` de ese bloque.
- El título empieza con el mismo número de dos cifras que el archivo, seguido de punto y espacio: `04-entregas.md` se titula `# 04. Epic Entregas` y `03-epics/02-calificaciones/02-protocolo-de-calificaciones/03-rubrica.md`, `# 03. Rúbrica`. Wiki.js ordena las páginas y las carpetas por su título, como texto: con el número delante, el orden de la wiki es el de los archivos y no hay que reordenarlo a mano. Siempre dos cifras: `10.` va antes que `2.`, pero después de `02.`. Vale para todo tipo de página (`.md`, `.adoc`, el `title` de un `.json`); la única sin número es la portada, `README.md`.
- Enlaces relativos al `.md` (`[Epics](../03-epics.md)`), sin `#sección`: funcionan en Wiki.js y en cualquier visor del repositorio. Si necesitas enlazar una sección concreta, hazla página propia.
- Un párrafo o un ítem por línea, sin cortes en medio.
- Los avisos se escriben como cita con su tipo: `> [!NOTE]`, `> [!TIP]` o `> [!WARNING]` en la primera línea y el texto en las siguientes, cada una empezando por `>`.
- La página índice de un epic se titula `# NN. Epic Nombre`, y ninguna página de tu epic puede enlazar a las hijas de la plantilla: así se detecta una copia a medio ajustar.
- Nada de tecnología en las páginas: ni productos, ni lenguajes, ni servicios, ni nombres de componentes del código. Las decisiones técnicas van en los ADR del equipo.

## Diagramas

Los diagramas usan el bloque de diagrama de Wiki.js con Mermaid dentro: el diagrama viaja con la página, se revisa como texto en el repositorio y Wiki.js lo dibuja. Abre el bloque con `::block-diagram` (o `::block-diagram{caption="Texto bajo el diagrama"}`), escribe el bloque de código `mermaid` y ciérralo con `::`.

````
::block-diagram{caption="Ejemplo de diagrama"}
```mermaid
flowchart LR
  A["Paso"] --> B{"¿Decisión?"}
  B -->|"sí"| C["Resultado"]
  B -->|"no"| D["Rechazo con la regla explicada"]
```
::
````

- Un bloque `mermaid` suelto, fuera de `::block-diagram`, Wiki.js lo muestra como código sin dibujar.
- Elige el tipo según lo que muestres: `flowchart` para flujos y decisiones, `stateDiagram-v2` para estados, `sequenceDiagram` para el intercambio entre roles, `erDiagram` para entidades, `mindmap` para estructuras. Hay ejemplos en Negocio y dominio y en el epic Calificaciones.
- Escribe el texto de cada nodo entre comillas (`A["Curso activo"]`) para que las tildes, los paréntesis y los signos no rompan el diagrama.
- Nadie revisa la sintaxis de Mermaid antes de publicar: después del commit, abre la página y comprueba que el diagrama se dibuja.
