# Wiki.js de la wiki de Órbita

La wiki es la carpeta `wiki/` del monorepo de Órbita: cada página es un archivo `.md` y la rama `main` es la única fuente de verdad. Wiki.js 3 lee y escribe en el monorepo: su almacenamiento Git en modo *Sync* toma cada commit de `main` en menos de un minuto, con altas, cambios y borrados, y empuja a `main` un commit por cada página que se guarde o borre en Wiki.js. Wiki.js ignora esta carpeta (y todo lo que empiece por punto); las demás carpetas del monorepo no tienen páginas, así que no aparecen en la wiki. Como la raíz del repositorio es el monorepo, en Wiki.js las direcciones de las páginas empiezan por `/wiki` (por ejemplo, `/wiki/03-epics`). Wiki.js toma como portada (`/`) la página `home` de la raíz del repositorio: por eso la raíz del monorepo tiene `home.json`, una redirección a la portada de la wiki (`wiki/README.md`, que en Wiki.js es `/wiki/readme`).

## Levantar

Requisitos: Docker con Docker Compose y el puerto 3200 libre. Desde esta carpeta (`.wikijs/`):

```
docker compose up -d
```

- **Dirección:** http://localhost:3200
- **Usuario:** admin@orbita.local
- **Contraseña:** admin1234

El contenedor monta el monorepo (dos carpetas arriba de esta) en `/repos/orbita`, con escritura. Funciona igual en Linux, Windows y Mac, sin pasos previos: el compose monta `configuracion/gitconfig` como configuración de Git del contenedor, que marca el repositorio como seguro (`safe.directory`) sea quien sea su dueño en cada computadora, y `.gitattributes` hace que todo archivo de texto se escriba con LF también en Windows, así que el Git del contenedor no ve cambios que no existen.

En una copia clonada antes de este `.gitattributes`, reescribe una vez los archivos con LF, desde la raíz del monorepo y con la copia limpia (`git status` sin cambios: el `reset --hard` descarta lo que no tenga commit):

```
git rm -r --cached -q . && git reset -q --hard
```

Wiki.js lee de `main` y escribe en `main`. Para revisar otra rama antes de fusionarla, indícala en `WIKI_BRANCH` al levantar (vacía o sin indicar, es `main`):

```
WIKI_BRANCH=<rama> docker compose up -d
```

La rama tiene que existir en esta copia del monorepo: si no existe, `docker compose up` se detiene antes de levantar nada, con `service "verificar-rama" didn't complete successfully`. `docker compose logs verificar-rama` dice qué rama falta y cuáles hay; si solo está en el remoto, créala en local con `git switch <rama>`. Al arrancar, la wiki trae sola las páginas de esa rama (ver *Configuración*). Mientras tanto, lo que se guarde en Wiki.js se empuja a esa rama. Para volver, levanta otra vez sin `WIKI_BRANCH`. Las páginas que solo existen en la otra rama siguen en la wiki, porque traer una rama no borra nada; para quitarlas, levanta desde cero (`docker compose down -v` y `docker compose up -d`).

Para que Wiki.js pueda empujar a `main`, que es la rama que el monorepo tiene abierta, el repositorio acepta pushes sobre ella y actualiza los archivos en el acto. Es configuración local de Git, no viaja con el repositorio: hazlo una vez, en la raíz del monorepo, en cada copia que monte Wiki.js.

```
git config receive.denyCurrentBranch updateInstead
```

## Configuración

Wiki.js guarda su configuración en su base de datos, no en el repositorio. La parte fija vive en `configuracion/`, que se monta en el contenedor de la base de datos: en cada arranque, `aplicar.sh` espera a que Wiki.js esté arriba (en una base nueva, a que cree sus tablas), aplica los `.sql` de la carpeta en orden y en una sola transacción, y le avisa a Wiki.js que recargue, sin reiniciarlo. Después trae las páginas de la rama: ejecuta *Force Sync* e *Import Everything* del destino Git con la cuenta de administración, como se haría desde **Administration → Storage → Git**. Si eso falla, el log dice por qué. Queda en el log del contenedor (`docker compose logs db`, líneas `configuracion-wikijs:`).

- `01-sitio.sql`: título `Órbita`; *Storage → Configuration* sin *Add Locale Prefix*, con *Strip Leading H1 and Use as Page Title*, sin *Map README to Home* (si estuviera activo, la portada sería el `README.md` de la raíz del monorepo y Wiki.js ignoraría `home.json`), y *Sync Interval* `1m`; en *General → Features*, desactivados *Allow Comments*, *Allow Live Notes*, *Glossary* y *Link Glossary Terms*: la wiki solo guarda lo que vive como archivo en este repositorio, y los comentarios, las notas en vivo y el glosario de Wiki.js solo se guardan en su base de datos. (El glosario de Órbita es una página de la wiki.)
- `02-almacenamiento-git.sql`: destino *Git* activo, *Authentication Type* `Basic` (sin usuario ni contraseña), *Repository URI* `/repos/orbita`, *Branch* `WIKI_BRANCH` (`main` por defecto; ver *Levantar*) y *Sync Direction* `Sync`.
- `gitconfig`: no es de la base de datos; se monta en el contenedor de Wiki.js como su `/etc/gitconfig`. Marca el monorepo como seguro para Git. Tiene que ser un archivo: Wiki.js trabaja sobre su propia copia y usa el monorepo como remoto, y Git no pasa sus variables de entorno de configuración al proceso que lee y escribe ese remoto.

El idioma es el inglés por defecto de Wiki.js. Estos ajustes son fijos: si se cambian desde *Administration*, vuelven a estos valores en el siguiente arranque de la base de datos. Para cambiarlos de verdad, edita el `.sql` y reinicia la base (`docker compose restart db`). Solo pisan las claves que nombran; lo demás de la configuración no se toca. Al cambiar *Map README to Home* en una instancia que ya existe, la portada queda mal: Wiki.js reemplaza el contenido de la `home` anterior pero no su tipo, y `/` muestra el JSON de `home.json` como texto. Levanta desde cero (`docker compose down -v` y `docker compose up -d`).

Lo que cambia con el contenido no está en `configuracion/` y se hace a mano en una instancia nueva:

1. En el gestor de archivos, renombra cada carpeta con el título de su página índice (solo el título, no el nombre): Wiki.js no guarda los títulos de carpeta en el repositorio.
2. En **Administration → Navigation**, abre el menú principal con *Edit Menu Items* y deja el orden de la portada: *Inicio*, *Negocio y dominio*, *Epics* y *Registro de decisiones*. Guarda: Wiki.js ordena el menú alfabéticamente.

Si el equipo comparte el monorepo en un remoto (por ejemplo, GitHub), cada integrante clona ese remoto y levanta Wiki.js desde su clon; o se apunta *Repository URI* al remoto, con sus credenciales.

## Editar

Se puede editar de los dos lados; cada cambio termina como un commit en `main`.

- **En el repositorio:** edita los `.md` de `wiki/` y haz commit en `main` (en un clon, `git pull` antes y `git push` después). Wiki.js lo toma en menos de un minuto.
- **En Wiki.js:** al guardar, Wiki.js hace un commit con el nombre de quien editó y lo empuja en la siguiente sincronización (cada minuto). Le agrega al archivo un encabezado `---` con título y fechas.

Reglas del modo *Sync*:

- Si los dos lados cambiaron las mismas líneas, **gana el repositorio**: Wiki.js rebasa sus commits sobre `main` y, en las líneas en conflicto, se queda con lo que había en `main` (lo que no choca se conserva). La versión de Wiki.js sigue en el historial de la página.
- Wiki.js **no empuja mientras esta copia tenga cambios sin commit** en archivos ya versionados (Git lo rechaza para no pisarlos). No se pierde nada: lo guardado en Wiki.js espera en cola y entra en la primera sincronización con la copia limpia. Si una edición de Wiki.js no aparece, revisa `git status`.
- Las páginas y carpetas nuevas se crean en el repositorio, para respetar las reglas de nombres de [CONVENCIONES.md](CONVENCIONES.md).

## Apagar

```
docker compose down      # apaga; conserva los datos
docker compose down -v   # apaga y borra la base de datos de Wiki.js; el repositorio no se toca
```

Después de un `down -v`, la configuración fija se aplica sola al levantar; repite los pasos a mano de *Configuración*: las páginas vuelven desde el repositorio.
