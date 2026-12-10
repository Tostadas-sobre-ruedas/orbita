# 06. Carga masiva

Proceso único en **dos fases** para cualquier importación: usuarios, inscripciones, tareas (con sus rúbricas y su plan), rúbricas, notas por criterio, notas finales, pesos de los cursos, asistencia y grupos (DN-CAL-86 a DN-CAL-88 y DN-26 a DN-27).

> **Lenguaje para el usuario.** Ningún mensaje ni archivo muestra códigos de regla (PC-xx, DN-xx): solo qué pasa y cómo corregirlo (DN-23). El nombre del archivo que se importa es libre; los exportados siguen `usuario-tipo-AAAAMMDD.ext` (PC-87).

## Fase 0: plantilla
Órbita ofrece descargar una **plantilla con el encabezado completo** (XLSX, o CSV con punto y coma y coma decimal, PC-87). Los encabezados dicen nombre, peso y máximo (`TP2 - 30 % - 75 pts`, PC-88). El usuario completa las filas. Hay un ejemplo de cada plantilla de calificaciones en [Formatos de archivo](../03-epics/02-calificaciones/02-protocolo-de-calificaciones/12-formatos-de-archivo.md).

## Fase 1: revisión
1. **Cabecera.** Si el encabezado no coincide con la plantilla, se **rechaza todo el documento**. El nombre de cada columna se compara exacto; si el peso o el máximo que trae no coincide con el plan actual en una columna con valores, también se rechaza; una columna de tarea o criterio que falta cuenta como vacía y una columna que se ignora al importar puede faltar (PC-88, DN-CAL-89).
2. **Validaciones globales del archivo.** Si el archivo incumple una regla que abarca varias filas (sumas ≠ 100 %, pesos no enteros, criterios con distinta cantidad de niveles, un curso o una tarea que falta en un plan, notas de un curso inactivo o "pendiente de ponderar"), se **rechaza todo el documento** y el mensaje explica qué regla se incumple, sin código (DN-08, DN-19, DN-CAL-60, DN-23, PC-80).
3. **Filas.** Cada fila se valida contra el protocolo (ver [protocolo §10](../03-epics/02-calificaciones/02-protocolo-de-calificaciones/10-importacion.md)).
4. Las filas con errores se juntan en una **plantilla de errores**: el mismo formato, con solo las filas erróneas y una última columna **"Motivo"** con el formato `Fila n - columna: qué pasa. Cómo arreglarlo.`, que se ignora al volver a importar. Ejemplo: `Fila 3 - TP2: admite hasta 75 pts y trae 80. Escribe un valor entre 0 y 75.` Un usuario repetido manda todas sus filas aquí (DN-18, DN-CAL-83, DN-23).
5. En las plantillas de notas y asistencia, la clave del estudiante es la columna **"Usuario"**; "Nombre completo", las columnas calculadas y las informativas se ignoran (PC-84, DN-CAL-50, DN-CAL-81).
6. Las notas en puntos se validan contra el máximo **mostrado** (PC-34) y se convierten a **% entero**, redondeado al más cercano (PC-35). Una **celda vacía** no cambia nada y una fila sin valores se omite (PC-84). Se aceptan puntos con más de 2 decimales (DN-CAL-64, DN-CAL-70, DN-CAL-71, DN-CAL-83).
7. Si el archivo pisa notas ya publicadas, la revisión dice cuántas y pide **un motivo único**; sin motivo, se rechaza (PC-85). Un valor igual al ya publicado no cuenta como pisarlo (DN-CAL-83). Lo mismo al importar pesos sobre un curso o programa con notas, o asistencia con el curso inactivo (DN-CAL-62, DN-CAL-76).

## Fase 2: subida
1. Las filas correctas se suben a la plataforma.
2. Si hubo filas incorrectas, Órbita avisa que algunas no se aceptaron y ofrece **descargar la plantilla de errores** para corregirlas y volver a subirlas.

::block-diagram
```mermaid
  flowchart TD
    F0["Fase 0: descargar la plantilla"] --> CO["Completar las filas"] --> SU["Subir el archivo"]
    subgraph F1["Fase 1: revisión"]
      H{"¿Cabecera ok?"}
      G{"¿Reglas globales ok?"}
      FI["Validación fila a fila"]
      MO{"¿Pisa notas publicadas<br/>o recalcula notas?"}
      MU{"¿Hay motivo único?"}
    end
    SU --> H
    H -->|"no"| R1["Rechazo total"]
    H -->|"sí"| G
    G -->|"no"| R2["Rechazo total,<br/>con la regla explicada"]
    G -->|"sí"| FI
    FI --> MO
    MO -->|"sí"| MU
    MU -->|"no"| R3["Rechazo total"]
    MU -->|"sí"| F2
    MO -->|"no"| F2
    subgraph F2["Fase 2: subida"]
      OK["Filas correctas: se importan"]
      ER["Filas erróneas: plantilla de errores<br/>con la columna Motivo"]
    end
    ER -.->|"corregir y volver a subir"| SU
    class R1,R2,R3,ER rechazo
    class OK ok
    classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
classDef ok fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20
```
::

## Convivencia con el protocolo de calificaciones (DN-08)

La carga masiva acepta **parcialmente** solo cuando el error es **de una fila** (una nota fuera de rango, un estudiante no inscrito). Las reglas **globales** del protocolo se tratan como un error de cabecera: **rechazo total**. En la práctica, las plantillas de **rúbricas** y de **pesos** son todo o nada, porque cada fila forma parte de una suma que debe dar 100 %.

## Usos

| Plantilla | Rol | Epic | Carga parcial |
|-----------|-----|------|:-------------:|
| Usuarios | Admin | Transversal | Sí |
| Inscripciones a cursos (usuario, curso, rol) | **Solo admin** (DN-27) | Transversal | Sí |
| Tareas de un curso, con rúbricas y pesos (también el libro del curso) | Profesor o admin; curso terminado, solo admin (DN-CAL-86) | Calificaciones | No (global, PC-86) |
| Rúbricas (XLSX, CSV o TXT, [protocolo §3.3](../03-epics/02-calificaciones/02-protocolo-de-calificaciones/03-rubrica.md); una sola importación, DN-CAL-84) | Profesor o admin | Calificaciones | No (global) |
| Notas por criterio (una tarea), **en puntos** (PC-82) | Profesor o admin | Calificaciones | Sí |
| Notas finales de tarea (un curso), **en puntos** (PC-81) | Profesor o admin | Calificaciones | Sí |
| Pesos de los cursos de un programa | **Solo admin** (DN-CAL-27) | Calificaciones | No (global) |
| Asistencia (un curso) | **Profesor o admin**; el auxiliar no (DN-CAL-16) | Calificaciones | Sí |
| Grupos de curso / de programa | Profesor del curso / **solo admin** (DN-26) | Transversal | Por grupo: un error manda todo el grupo a la plantilla de errores |

> Importar pesos sobre un curso con notas sigue PC-19: recalcula, exige un motivo único (PC-85), audita y avisa; con el curso inactivo, solo el admin. La asistencia de un curso inactivo también la importa solo el admin, con motivo único (DN-CAL-58, DN-CAL-76). Con el curso inactivo no se importan notas, ni siquiera de entregas sin nota (DN-CAL-69).

> Por qué existe: calcular y cargar notas a mano es lo que más tiempo les quita a profesores y admins. La carga masiva lo reemplaza por planillas que Órbita revisa antes de aceptar.
