# 01. Página Markdown

El tipo de página por defecto. Se escribe con marcas sencillas (`#` para títulos, `**` para negrita, `|` para tablas) y se guarda como un archivo `.md` que se lee bien en el repositorio. Esta página muestra **todo** lo que admite, en dos grupos: lo que se ve sin conexión a internet y lo que necesita conexión para mostrarse.

*[DN]: Decisión de negocio

# Sin conexión a internet

Todo lo de este grupo lo dibuja la propia wiki: se ve igual con o sin internet y el contenido no sale del equipo.

## Texto

Párrafo con **negrita**, *cursiva*, ~~tachado~~, _subrayado_, ==resaltado==, H~2~O (subíndice), x^2^ (superíndice) y `código en línea`.
Este renglón empieza tras un salto de línea simple, que se respeta sin dejar una línea en blanco.

Enlaces: un [enlace a la portada de las demos](../05-demos-de-wikijs.md), un enlace por nombre de página como [[wiki/05-demos-de-wikijs/03-pagina-asciidoc|la página AsciiDoc]], y una dirección escrita tal cual, https://example.com, que se convierte sola en enlace.

Emoji con su nombre: :smile: :rocket: :white_check_mark:

Abreviaturas: al pasar el cursor sobre DN se ve su significado (se define una vez, en cualquier parte de la página).

HTML incrustado: <kbd>Ctrl</kbd> + <kbd>S</kbd> y <span style="color: #b91c1c">texto en rojo</span>.

## Listas

- Elemento de una lista
- Otro elemento
  - Uno anidado

1. Primer paso
2. Segundo paso

- [x] Tarea hecha
- [ ] Tarea pendiente

Rúbrica
: Criterios y niveles con que se califica una entrega.

Plan de ponderación
: Cuánto pesa cada tarea en la nota final.

## Tablas

Una tabla normal, con columnas alineadas:

| Rol | Puede calificar | Ve todas las notas |
|-----|:---------------:|:------------------:|
| Profesor | Sí | Sí |
| Auxiliar | Sí | No |
| Estudiante | No | No |

Una tabla con celdas combinadas (`||` une una celda con la siguiente) y título:

| Rol | Califica | Publica |
|-----|----------|---------|
| Profesor | Sí, las dos cosas ||
| Auxiliar | Sí | No |
[Quién califica y quién publica]

## Avisos

> [!NOTE]
> Un aviso informativo.

> [!TIP]
> Un consejo.

> [!IMPORTANT]
> Algo importante.

> [!WARNING]
> Una advertencia.

> [!CAUTION]
> Una precaución.

## Cita

> Si no está en la wiki, todavía no está definido.

## Código

```python
def promedio(notas):
    return sum(notas) / len(notas)
```

## Nota al pie

Una frase con nota al pie.[^1]

[^1]: El texto de la nota al pie.

## Fórmulas

Una fórmula en línea: $`\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i`$.

Una fórmula en bloque (KaTeX):

::block-katex{caption="Promedio ponderado"}
```latex
\bar{x}_w = \frac{\sum_{i=1}^{n} w_i x_i}{\sum_{i=1}^{n} w_i}
```
::

Otra con MathJax, que además escribe ecuaciones químicas:

::block-mathjax
```latex
\ce{2H2 + O2 -> 2H2O}
```
::

## Diagrama

::block-diagram{caption="Un diagrama escrito como texto dentro de la página"}
```mermaid
flowchart LR
  A["Borrador"] --> B{"¿Revisado?"}
  B -->|"sí"| C["Publicado"]
  B -->|"no"| A
```
::

## Organizar el contenido

**Pestañas:**

:::block-tabs
::block-tab{label="Profesor"}
Califica y publica las notas.
::

::block-tab{label="Estudiante"}
Ve sus propias notas una vez publicadas.
::
:::

**Pasos numerados:**

::block-steps
1. Crear la tarea

   Con su fecha de entrega y su rúbrica.

2. Calificar las entregas

3. Publicar las notas
::

**Contenido oculto hasta hacer clic:**

::block-spoiler{label="Ver la respuesta" hint="Clic para mostrar"}
La nota final es el promedio ponderado de las tareas.
::

**Ficha de datos al costado del texto:**

::block-infobox{name="Tarea de ejemplo"}
```yaml
Entrega: 15 de diciembre
Peso: 20 %
Rúbrica: Sí
```
::

**Tarjetas con enlaces:**

::block-links-grid
```yaml
- title: Página AsciiDoc
  url: /wiki/05-demos-de-wikijs/03-pagina-asciidoc
  description: La misma muestra, escrita en AsciiDoc.
  color: blue
- title: Recursos multimedia
  url: /wiki/05-demos-de-wikijs/07-recursos-multimedia
  description: Imágenes y archivos subidos a la wiki.
  color: amber
```
::

**Lista automática de las páginas de una carpeta:**

::block-index{path="wiki/05-demos-de-wikijs" columns="2"}
::

**Otra página insertada dentro de esta:**

::block-include{path="wiki/05-demos-de-wikijs/02-pagina-visual" showTitle="true"}
::

## Dentro de una línea de texto

- Etiqueta: :block-badge[Nuevo]{color="positive"} :block-badge[Obsoleto]{color="negative" variant="outline"}
- Barra de progreso: :block-progress[7/10]
- Atajo de teclado: :block-kbd[Ctrl+S]
- Color con su muestra: :block-color[#1976d2]
- Fecha en la zona horaria de quien lee: :block-timestamp[2026-12-15T13:00:00Z]{format="datetime"}
- Medida en las unidades de quien lee: :block-unit[10 km]

## Cuenta regresiva y código QR

::block-countdown{date="2027-03-01T00:00:00Z" label="Inicio del próximo ciclo"}
::

::block-qr-code{value="http://localhost:3200/wiki/05-demos-de-wikijs/01-pagina-markdown" caption="Lleva a esta página"}
::

## Archivos guardados en la wiki

Imagen:

![Imagen de ejemplo](ejemplo-imagen.svg)

Galería (cada imagen se abre en grande al hacer clic):

::block-gallery
/_files/wiki/05-demos-de-wikijs/ejemplo-imagen.svg
/_files/wiki/05-demos-de-wikijs/ejemplo-imagen-2.svg
::

Archivo para descargar: [Descargar el CSV de ejemplo](ejemplo-adjunto.csv)

Visor de PDF:

::block-pdf{src="/_files/wiki/05-demos-de-wikijs/ejemplo-documento.pdf" height="500"}
::

> [!NOTE]
> También existe un reproductor de video (bloque `media-player`), que solo acepta archivos MP4; esta demo no lo incluye porque no tiene un video de muestra.

Grabación de una terminal:

::block-asciinema{src="/_files/wiki/05-demos-de-wikijs/ejemplo-terminal.cast"}
::

# Con conexión a internet

> [!WARNING]
> Estos contenidos se dibujan o se cargan desde un servicio de internet. Sin conexión aparecen vacíos, y el texto de los diagramas se envía a ese servicio para dibujarlo. Cada bloque admite indicar un servidor propio en lugar del público.

## Diagrama PlantUML

::block-plantuml{caption="Se dibuja en el servidor público de PlantUML"}
```plantuml
@startuml
Profesor -> Wiki : publica las notas
Wiki --> Estudiante : aviso de nota publicada
@enduml
```
::

## Diagrama con Kroki

Kroki dibuja unos treinta lenguajes de diagramas (Graphviz, D2, BPMN, C4, DBML, Vega, WaveDrom…); se elige con `type`.

::block-kroki{type="graphviz" caption="Se dibuja en el servidor público de Kroki"}
```kroki
digraph G {
  rankdir=LR
  Borrador -> Revisado -> Publicado
}
```
::

## Diagrama de draw.io

El dibujo se guarda como texto (XML) dentro de este archivo; para verlo y editarlo se usa el servicio de draw.io.

::block-drawio{height="260" caption="Se muestra con el visor de diagrams.net"}
```xml
<mxfile>
  <diagram name="Página-1">
    <mxGraphModel dx="800" dy="600" grid="1" gridSize="10" page="1" pageWidth="850" pageHeight="1100">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />
        <mxCell id="2" value="Borrador" style="rounded=1;whiteSpace=wrap;fillColor=#fff2cc;" vertex="1" parent="1">
          <mxGeometry x="40" y="60" width="120" height="60" as="geometry" />
        </mxCell>
        <mxCell id="3" value="Publicado" style="rounded=1;whiteSpace=wrap;fillColor=#d5e8d4;" vertex="1" parent="1">
          <mxGeometry x="260" y="60" width="120" height="60" as="geometry" />
        </mxCell>
        <mxCell id="4" edge="1" parent="1" source="2" target="3" style="endArrow=classic;">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```
::

## Video de YouTube

::block-youtube{url="https://www.youtube.com/watch?v=jNQXAC9IVRw" label="Primer video subido a YouTube"}
::

## Mapa

::block-map{lat="-34.6037" lon="-58.3816" zoom="14" label="Obelisco de Buenos Aires"}
::

## Imágenes y enlaces de otros sitios

Una imagen o un enlace que apunte a otra web solo se ve con conexión, por ejemplo un [enlace a example.com](https://example.com).
