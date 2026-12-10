# 12. Formatos de archivo, con ejemplos

Esta sección muestra, con un ejemplo, **cada tabla y cada archivo de texto** que admite el protocolo. No agrega reglas: aplica las de las secciones 3, 9 y 10 y las de la [carga masiva](../../../02-negocio-y-dominio/06-carga-masiva.md). Cada formato se ve en pestañas: cómo se ve la tabla (XLSX) y cómo queda escrita como texto (CSV o TXT).

## Datos de todos los ejemplos

| Nivel | Elementos | Peso | Máximo |
|-------|-----------|------|--------|
| Programa *Talento DEV* | CONF-A1 | 100 % | 1.000 pts |
| Cursos | Frontend, Backend, IA | 25 %, 25 %, 50 % | 250, 250, 500 pts |
| Tareas de Backend | TP1, TP2 (grupal), Proyecto | 20 %, 30 %, 50 % | 50, 75, 125 pts |
| Criterios de Proyecto | Funciona, Código limpio, Tests | 50 %, 30 %, 20 % | 62,50, 37,50, 25 pts |

Personas: `mortiz` (admin), `lvega` (profesora de Backend) y los estudiantes `ana.rios`, `bruno.paz`, `carla.mendez` y `elena.soto`. Backend va del 01/09/2026 al 30/11/2026, aprueba con 60 % (CONF-P3) y tiene la regla "Asistencia: −2 % del curso por cada falta después de la 3ª". Proyecto tiene una penalización tardía de 10 % (CONF-P5). En TP2, elena entró al Equipo A después de su primera entrega: para ella TP2 es "No aplica" (PC-64).

## Resumen de los formatos

| Formato | Se exporta | Se importa | XLSX | CSV | TXT | Si una fila falla |
|---------|:----------:|:----------:|:----:|:---:|:---:|-------------------|
| Rúbrica | Sí (en el libro) | Sí | Sí | Sí | Sí | Rechazo total |
| Notas de una tarea | Sí | Sí | Sí | Sí | No | Va a la plantilla de errores |
| Notas de un curso | Sí | Sí | Sí | Sí | No | Va a la plantilla de errores |
| Notas del programa | Sí | No | Sí | Sí | No | — |
| Mis notas (estudiante) | Sí | No | Sí | Sí | No | — |
| Pesos de los cursos | — | Sí | Sí | Sí | No | Rechazo total |
| Asistencia | Sí (en el libro) | Sí | Sí | Sí | No | Va a la plantilla de errores |
| Grupos | Sí | Sí | Sí | Sí | No | Todo su grupo va a la plantilla de errores |
| Tareas y libro del curso | Sí | Sí (Tareas y rúbricas) | Sí | No | No | Rechazo total, con informe de errores |
| Seguimiento de entregas | Sí | No | Sí | No | No | — |
| Plantilla de errores | Sí | Se corrige y se vuelve a subir | Sí | Sí | No | — |

---

## Lo común a todos los formatos

| Tema | Cómo es | Regla |
|------|---------|-------|
| Formatos | **XLSX** y **CSV**. La rúbrica acepta además **TXT** con el mismo contenido que el CSV | PC-87, DN-CAL-84 |
| CSV que exporta Órbita | Separador **punto y coma**, **coma decimal**, sin separador de miles: `1000` y no `1.000` | PC-87, DN-25 |
| CSV que se importa | Separador `;` o `,`; decimal `,` o `.` | DN-25 |
| Comillas | Un campo con el separador, comillas o un salto de línea va entre comillas dobles: con separador coma, `"56,25"` o `"Corre, con errores"`. Una comilla dentro se escribe doble | DN-28 |
| Fechas | `dd/mm/aaaa hh:mm`, en la zona horaria de la organización: `24/11/2026 23:59` | PC-87 |
| Nombre del archivo exportado | `usuario-tipo-AAAAMMDD.ext`: `lvega-notas_curso-20261208.csv`. Una plantilla vacía usa el mismo tipo. El de un archivo que se importa es libre | PC-87, DN-CAL-90 |
| Hoja Info | Todo XLSX la lleva; el CSV no (ejemplo) | PC-87 |
| Encabezado de un elemento ponderado | `nombre - peso % - máximo pts`: `TP2 - 30 % - 75 pts`. Máximo entero sin ",00"; celdas de puntos siempre con 2 decimales | PC-88 |
| Clave del estudiante | Columna **Usuario** (nombre de usuario). **Nombre completo** es informativa | PC-84 |
| Celda vacía al importar | No cambia nada. Una fila sin ningún valor se omite | PC-84 |
| Columnas informativas | Nombre completo, Nota final, Resultado, Estado, Observaciones, Penalización tardía, reglas, Faltas, Equivale a, Motivo: se exportan, **se ignoran al importar** y pueden faltar en el archivo (salvo en la rúbrica) | PC-84, DN-CAL-89 |
| Unidad de las notas | Siempre **puntos**; Órbita las convierte a % entero al importar | PC-31, PC-35 |

### Cómo se lee un encabezado al importar

El encabezado se lee **de derecha a izquierda**: lo último es el máximo, antes el peso y lo que queda es el nombre. Así un nombre con guion (`Pre-entrega`) no se rompe.

| Encabezado en el archivo | Plan actual de TP2 | Columna con valores | Resultado |
|--------------------------|--------------------|:-------------------:|-----------|
| `TP2 - 30 % - 75 pts` | 30 %, 75 pts | Sí | Se acepta |
| `TP2` (el usuario borró peso y máximo) | 30 %, 75 pts | Sí | Se acepta y se valida contra 75 pts |
| `TP2 - 30 % - 75 pts` | 40 %, 100 pts | Sí | **Rechazo total**: el plan cambió desde que se descargó |
| `TP2 - 30 % - 75 pts` | 40 %, 100 pts | No | Se acepta: la columna vacía no cambia nada |
| `tp2 - 30 % - 75 pts` | 30 %, 75 pts | Sí | **Rechazo total**: el nombre se compara exacto |
| `TP 2 - 30 % - 75 pts` | — | Sí | **Rechazo total**: no hay ninguna tarea "TP 2" |
| (falta la columna de TP2) | 30 %, 75 pts | — | Se acepta: equivale a una columna vacía |
| `TP2` dos veces | 30 %, 75 pts | — | **Rechazo total**: columna repetida |
| (falta la columna Nombre completo o Nota final) | — | — | Se acepta: son informativas |
| (falta la columna Usuario) | — | — | **Rechazo total**: es la clave |

### Hoja Info

Primera hoja de todo XLSX exportado. No se importa.

| Dato | Valor |
|------|-------|
| Tipo | Notas del curso |
| Programa | Talento DEV |
| Curso | Backend |
| Exportado por | lvega |
| Fecha y hora | 08/12/2026 15:30:12 |
| Zona horaria | UTC−03:00 |
| Opciones | Detalle por tarea: visible. Estado: no. Observaciones: sí. Configuración completa de las reglas: no |

---

## Rúbrica

Define los criterios, sus pesos y los niveles de una tarea (sección 3). **Una sola importación** acepta XLSX, CSV o TXT. La generación con IA produce el mismo formato. Todo o nada: un solo error rechaza el archivo.

- El encabezado ocupa **2 filas**: la primera dice CRITERIO, NIVELES, PESO (%) y NOTA (%); la segunda numera los niveles.
- La fila de niveles acepta `0`, `Nivel 0` o `Nivel 0 - nombre`, desde 0 y con al menos 2 niveles.
- PESO (%) es un entero y la columna suma 100. NOTA (%) se ignora al importar una rúbrica.
- En CSV y TXT, las celdas combinadas se escriben vacías.

:::block-tabs
::block-tab{label="XLSX"}
| CRITERIO | NIVELES ||| PESO (%) | NOTA (%) |
| ^^ | Nivel 0 - Falta | Nivel 1 - Parcial | Nivel 2 - Logra | ^^ | ^^ |
|---------------|-----------------|-------------------|-----------------|:--:|:--:|
| Funciona | No corre | Corre con errores | Corre bien | 50 | |
| Código limpio | Desordenado | Aceptable | Prolijo | 30 | |
| Tests | Sin tests | Algunos casos | Cobertura total | 20 | |
::

::block-tab{label="CSV o TXT con punto y coma"}
Es la forma en que Órbita lo escribe. Un `.txt` con este mismo contenido se lee igual.

```csv
CRITERIO;NIVELES;;;PESO (%);NOTA (%)
;Nivel 0 - Falta;Nivel 1 - Parcial;Nivel 2 - Logra;;
Funciona;No corre;Corre con errores;Corre bien;50;
Código limpio;Desordenado;Aceptable;Prolijo;30;
Tests;Sin tests;Algunos casos;Cobertura total;20;
```
::

::block-tab{label="CSV o TXT con coma"}
Al importar también se acepta la coma como separador.

```csv
CRITERIO,NIVELES,,,PESO (%),NOTA (%)
,Nivel 0 - Falta,Nivel 1 - Parcial,Nivel 2 - Logra,,
Funciona,No corre,Corre con errores,Corre bien,50,
Código limpio,Desordenado,Aceptable,Prolijo,30,
Tests,Sin tests,Algunos casos,Cobertura total,20,
```
::

::block-tab{label="Textos con coma"}
Con la coma como separador, una descripción que lleva coma va entre comillas dobles. Con punto y coma no hacen falta:

```csv
CRITERIO,NIVELES,,,PESO (%),NOTA (%)
,0,1,2,,
Funciona,No corre,"Corre, pero con errores",Corre bien,50,
Código limpio,Desordenado,Aceptable,"Prolijo, sin duplicación",30,
Tests,Sin tests,Algunos casos,Cobertura total,20,
```
::

::block-tab{label="Fila de niveles"}
Las tres formas de la segunda fila son equivalentes:

```csv
;0;1;2;;
;Nivel 0;Nivel 1;Nivel 2;;
;Nivel 0 - Falta;Nivel 1 - Parcial;Nivel 2 - Logra;;
```
::
:::

Archivos que se rechazan enteros (el mensaje no muestra el código):

| El archivo trae | Mensaje |
|-----------------|---------|
| Pesos 50, 30 y 30 | Los pesos de los criterios suman 110 %: deben sumar 100 % (sobran 10). |
| Un peso `30,5` | Código limpio pesa 30,5 %: los pesos van sin decimales. |
| Tests con una celda de nivel vacía | Falta la descripción de Tests en el Nivel 2: cada nivel necesita un texto. |
| Un solo nivel (`Nivel 0`) | La rúbrica necesita al menos 2 niveles (0 y 1). |
| Una fila con una celda más que las otras | Tests tiene 4 niveles y los demás criterios 3: todos deben tener la misma cantidad. |
| La rúbrica de una tarea con entregas calificadas | Proyecto ya tiene entregas calificadas: su rúbrica no se puede reemplazar. Puedes corregir los textos en pantalla. |

---

## Notas de una tarea

Exportación de la tarea y plantilla para **importar notas por criterio** (PC-82). Una fila por estudiante, una columna por criterio en puntos. Archivo: `lvega-notas_tarea-20261208.csv`.

:::block-tabs
::block-tab{label="XLSX"}
| Usuario | Nombre completo | Funciona - 50 % - 62,50 pts | Código limpio - 30 % - 37,50 pts | Tests - 20 % - 25 pts | Penalización tardía (pts) | Nota final - 100 % - 125 pts | Observaciones |
|---------|-----------------|------:|------:|------:|------:|------:|---------------|
| ana.rios | Ana Ríos | 56,25 | 30,00 | 22,50 | 0,00 | 108,75 | |
| bruno.paz | Bruno Paz | 50,00 | 26,25 | 12,50 | -8,75 | 80,00 | Tardía |
| carla.mendez | Carla Méndez | 62,50 | 37,50 | 25,00 | 0,00 | 125,00 | |
| elena.soto | Elena Soto | 56,25 | 31,25 | 25,00 | 0,00 | 112,50 | |
::

::block-tab{label="CSV"}
```csv
Usuario;Nombre completo;Funciona - 50 % - 62,50 pts;Código limpio - 30 % - 37,50 pts;Tests - 20 % - 25 pts;Penalización tardía (pts);Nota final - 100 % - 125 pts;Observaciones
ana.rios;Ana Ríos;56,25;30,00;22,50;0,00;108,75;
bruno.paz;Bruno Paz;50,00;26,25;12,50;-8,75;80,00;Tardía
carla.mendez;Carla Méndez;62,50;37,50;25,00;0,00;125,00;
elena.soto;Elena Soto;56,25;31,25;25,00;0,00;112,50;
```
::

::block-tab{label="Archivo mínimo"}
Las columnas informativas pueden faltar: basta con Usuario y los criterios que se cargan. Con punto y coma:

```csv
Usuario;Funciona - 50 % - 62,50 pts;Tests - 20 % - 25 pts
ana.rios;56,25;22,50
bruno.paz;50;12,5
```

Lo mismo con coma de separador: todo lo que lleva coma va entre comillas, también el encabezado `62,50 pts`.

```csv
Usuario,"Funciona - 50 % - 62,50 pts",Tests - 20 % - 25 pts
ana.rios,"56,25","22,50"
bruno.paz,50,12.5
```
::

::block-tab{label="Celdas vacías"}
Una celda vacía no cambia nada y una fila sin valores se omite. Aquí solo cambian ana y bruno; bruno conserva su nota de Tests y carla no cambia. Los puntos se pueden escribir sin los dos decimales:

```csv
Usuario;Nombre completo;Funciona - 50 % - 62,50 pts;Código limpio - 30 % - 37,50 pts;Tests - 20 % - 25 pts;Penalización tardía (pts);Nota final - 100 % - 125 pts
ana.rios;Ana Ríos;56,25;30;22,5;;
bruno.paz;Bruno Paz;50;26,25;;;
carla.mendez;Carla Méndez;;;;;
```
::
:::

- **Penalización tardía (pts)** aparece solo si la tarea tiene CONF-P5 > 0. Bruno sacó 71 %, con −10 % queda en 64 %: 88,75 − 8,75 = 80,00 pts. Al importar no se lee: Órbita la recalcula.
- Cada celda se valida entre 0 y el máximo **del encabezado** (62,50 para Funciona) y se convierte a % entero de la tarea: 56,25 de 62,50 en una tarea de 125 pts es 45 %.
- Una nota importada queda sin nivel elegido, con la marca "Nota importada" (PC-83).

---

## Notas de un curso

Exportación del curso y plantilla para **importar notas finales de tarea** (PC-81). Una columna por tarea, en puntos. Archivo: `lvega-notas_curso-20261208.csv`.

:::block-tabs
::block-tab{label="XLSX"}
| Usuario | Nombre completo | Estado | TP1 - 20 % - 50 pts | TP2 - 30 % - 75 pts | Proyecto - 50 % - 125 pts | Asistencia: −2 % por falta después de la 3ª | Nota final - 100 % - 250 pts | Resultado | Observaciones |
|---------|-----------------|--------|------:|------:|-------:|-------:|-------:|-----------|---------------|
| ana.rios | Ana Ríos | Activo | 45,00 | 60,00 | 108,75 | 0,00 | 213,75 | Aprobado | |
| bruno.paz | Bruno Paz | Activo | 35,00 | 0,00 | 80,00 | -10,00 | 105,00 | Reprobado | TP2: no entregada. Proyecto: tardía |
| carla.mendez | Carla Méndez | Activo | 50,00 | 69,75 | 125,00 | 0,00 | 244,75 | Aprobado | |
| elena.soto | Elena Soto | Activo | 40,00 | | 112,50 | 0,00 | 152,50 | Aprobado | TP2: no aplica |
::

::block-tab{label="CSV"}
```csv
Usuario;Nombre completo;Estado;TP1 - 20 % - 50 pts;TP2 - 30 % - 75 pts;Proyecto - 50 % - 125 pts;Asistencia: −2 % por falta después de la 3ª;Nota final - 100 % - 250 pts;Resultado;Observaciones
ana.rios;Ana Ríos;Activo;45,00;60,00;108,75;0,00;213,75;Aprobado;
bruno.paz;Bruno Paz;Activo;35,00;0,00;80,00;-10,00;105,00;Reprobado;TP2: no entregada. Proyecto: tardía
carla.mendez;Carla Méndez;Activo;50,00;69,75;125,00;0,00;244,75;Aprobado;
elena.soto;Elena Soto;Activo;40,00;;112,50;0,00;152,50;Aprobado;TP2: no aplica
```
::

::block-tab{label="CSV con coma"}
Al importar también vale la coma como separador, con punto decimal:

```csv
Usuario,Nombre completo,TP1 - 20 % - 50 pts,TP2 - 30 % - 75 pts,Proyecto - 50 % - 125 pts,Asistencia: −2 % por falta después de la 3ª,Nota final - 100 % - 250 pts,Resultado
ana.rios,Ana Ríos,45.00,60.00,108.75,0.00,213.75,Aprobado
bruno.paz,Bruno Paz,35.00,0.00,80.00,-10.00,105.00,Reprobado
```
::
:::

- La columna de cada **regla** activa lleva su título y muestra los puntos descontados o "Reprobado por la regla". Bruno tiene 5 faltas: 2 después de la 3ª, −4 % de 250 = −10,00.
- **Estado** y **Observaciones** son opcionales al exportar. Las columnas de tarea son ocultables: sin ellas queda Usuario, Nombre completo, Nota final y Resultado.
- La celda de TP2 de elena va **vacía** (No aplica); la de bruno, **0,00** (No entregada). Escribir un valor en la de elena manda la fila a la plantilla de errores.
- En una tarea grupal, las filas de un mismo grupo deben traer el mismo valor.
- El valor importado es la nota final: no se le vuelve a aplicar la penalización.

---

## Notas del programa

Solo exportación. Una columna por curso. Archivo: `mortiz-notas_programa-20261208.xlsx`. La opción "Incluir dados de baja" viene marcada.

:::block-tabs
::block-tab{label="XLSX"}
| Usuario | Nombre completo | Frontend - 25 % - 250 pts | Backend - 25 % - 250 pts | IA - 50 % - 500 pts | Nota final - 100 % - 1.000 pts | Resultado |
|---------|-----------------|-------:|-------:|-------:|-------:|-----------|
| ana.rios | Ana Ríos | 212,50 | 213,75 | 430,00 | 856,25 | Aprobado |
| bruno.paz | Bruno Paz | 180,50 | 105,00 | 310,00 | 595,50 | Reprobado |
| carla.mendez | Carla Méndez | 240,00 | 244,75 | 472,50 | 957,25 | Aprobado |
::

::block-tab{label="CSV"}
El CSV escribe `1000 pts`, sin punto de miles.

```csv
Usuario;Nombre completo;Frontend - 25 % - 250 pts;Backend - 25 % - 250 pts;IA - 50 % - 500 pts;Nota final - 100 % - 1000 pts;Resultado
ana.rios;Ana Ríos;212,50;213,75;430,00;856,25;Aprobado
bruno.paz;Bruno Paz;180,50;105,00;310,00;595,50;Reprobado
carla.mendez;Carla Méndez;240,00;244,75;472,50;957,25;Aprobado
```
::

::block-tab{label="Con un curso pendiente de ponderar"}
Si el curso *Datos* se creó después del último plan del programa, aparece sin peso ni puntos y no suma a la nota final:

```csv
Usuario;Nombre completo;Frontend - 25 % - 250 pts;Backend - 25 % - 250 pts;IA - 50 % - 500 pts;Datos - pendiente de ponderar;Nota final - 100 % - 1000 pts;Resultado
ana.rios;Ana Ríos;212,50;213,75;430,00;;856,25;Aprobado
```
::
:::

---

## Mis notas (del estudiante)

El estudiante exporta solo su fila y solo notas publicadas. En lugar de "Nota final" termina con su acumulado (PC-33). Archivo: `ana.rios-mis_notas-20261208.csv`. Aquí Proyecto todavía no está publicado.

:::block-tabs
::block-tab{label="XLSX"}
| Usuario | Nombre completo | TP1 - 20 % - 50 pts | TP2 - 30 % - 75 pts | Proyecto - 50 % - 125 pts | Acumulado (pts) | Posibles hasta hoy (pts) | Máximo del curso (pts) |
|---------|-----------------|------:|------:|---|-------:|-------:|----:|
| ana.rios | Ana Ríos | 45,00 | 60,00 | | 105,00 | 125,00 | 250 |
::

::block-tab{label="CSV"}
```csv
Usuario;Nombre completo;TP1 - 20 % - 50 pts;TP2 - 30 % - 75 pts;Proyecto - 50 % - 125 pts;Acumulado (pts);Posibles hasta hoy (pts);Máximo del curso (pts)
ana.rios;Ana Ríos;45,00;60,00;;105,00;125,00;250
```
::
:::

Para elena, TP2 no aplica: sus posibles hasta hoy son 50,00 y su máximo del curso, 175.

---

## Pesos de los cursos del programa

Plantilla de ponderación del programa (`mortiz-pesos_programa-20261208.xlsx`): la importa **solo el admin**. Debe incluir **todos** los cursos y sumar exactamente 100, con enteros. Todo o nada. Los pesos de las tareas no van aquí: viajan en la plantilla de tareas.

:::block-tabs
::block-tab{label="XLSX"}
| Curso | Peso (%) | Equivale a (pts) |
|-------|---------:|-----------------:|
| Frontend | 25 | 250 |
| Backend | 25 | 250 |
| IA | 50 | 500 |
::

::block-tab{label="CSV"}
```csv
Curso;Peso (%);Equivale a (pts)
Frontend;25;250
Backend;25;250
IA;50;500
```
::
:::

- **Equivale a (pts)** es informativa: muestra cuántos puntos da cada peso con CONF-A1 = 1.000 y no se importa.
- No lleva fila de total: se leería como un curso más.
- Si el programa ya tiene notas, la revisión dice cuántas se recalculan y pide un motivo único.

| El archivo trae | Mensaje |
|-----------------|---------|
| 25, 25 y 45 | Los pesos de los cursos suman 95 %: deben sumar 100 % (faltan 5). |
| Solo Frontend y Backend | Falta IA: el plan del programa debe incluir todos sus cursos. |
| `25,5` | Frontend pesa 25,5 %: los pesos van sin decimales. |
| Lo sube la profesora | Solo el admin puede importar los pesos de los cursos del programa. |

---

## Asistencia

Una fila por estudiante y una columna por sesión. La sesión se identifica por su número de orden (`S1`, `S2`…); la fecha que sigue al guion es informativa. Valores: `P`, `A`, `Presente` o `Ausente`, sin distinguir mayúsculas. Celda vacía: sin cambios. La importan el profesor del curso y el admin; el auxiliar no. Plantilla: `lvega-asistencia-20261208.xlsx`.

:::block-tabs
::block-tab{label="XLSX"}
| Usuario | Nombre completo | S1 - 01/09 | S2 - 08/09 | S3 - 15/09 | S4 - 22/09 | S5 - 29/09 | S6 - 06/10 | S7 - 13/10 | S8 - 20/10 | Faltas |
|---------|-----------------|:--:|:--:|:--:|:--:|:--:|:--:|:--:|:--:|--:|
| ana.rios | Ana Ríos | P | P | A | P | P | P | P | P | 1 |
| bruno.paz | Bruno Paz | A | P | A | A | P | A | P | A | 5 |
| carla.mendez | Carla Méndez | P | P | P | P | P | P | P | P | 0 |
::

::block-tab{label="CSV"}
```csv
Usuario;Nombre completo;S1 - 01/09;S2 - 08/09;S3 - 15/09;S4 - 22/09;S5 - 29/09;S6 - 06/10;S7 - 13/10;S8 - 20/10;Faltas
ana.rios;Ana Ríos;P;P;A;P;P;P;P;P;1
bruno.paz;Bruno Paz;A;P;A;A;P;A;P;A;5
carla.mendez;Carla Méndez;P;P;P;P;P;P;P;P;0
```
::

::block-tab{label="Valores aceptados"}
Estas filas cargan lo mismo; en la última, la sesión 8 queda como estaba:

```csv
Usuario;Nombre completo;S1 - 01/09;S2 - 08/09;S3 - 15/09;S4 - 22/09;S5 - 29/09;S6 - 06/10;S7 - 13/10;S8 - 20/10;Faltas
bruno.paz;Bruno Paz;A;P;A;A;P;A;P;A;5
bruno.paz;Bruno Paz;Ausente;Presente;Ausente;Ausente;Presente;Ausente;Presente;Ausente;5
bruno.paz;Bruno Paz;a;p;ausente;AUSENTE;P;A;presente;;
```
(Son tres ejemplos: en un archivo real, bruno va en una sola fila.)
::
:::

- **Faltas** es informativa: es el dato que leen las reglas y no se importa.
- Con el curso inactivo, solo el admin importa asistencia, con un motivo único.
- Un valor como `X` manda la fila a la plantilla de errores: `Fila 3 - S3: trae «X». Escribe P (presente) o A (ausente).`

---

## Grupos

La misma plantilla para grupos de **curso** (profesor del curso) y de **programa** (solo admin). Una fila por integrante. Cada grupo del archivo queda exactamente con esos integrantes; los grupos que no aparecen no cambian. Si una fila falla, todo su grupo va a la plantilla de errores.

:::block-tabs
::block-tab{label="XLSX"}
| Grupo | Usuario | Nombre completo | Tareas asignadas | Observaciones |
|-------|---------|-----------------|------------------|---------------|
| Equipo A | ana.rios | Ana Ríos | TP2 | |
| Equipo A | elena.soto | Elena Soto | TP2 | TP2 no aplica |
| Equipo B | carla.mendez | Carla Méndez | TP2 | |
| Equipo C | bruno.paz | Bruno Paz | TP2 | |
::

::block-tab{label="CSV"}
```csv
Grupo;Usuario;Nombre completo;Tareas asignadas;Observaciones
Equipo A;ana.rios;Ana Ríos;TP2;
Equipo A;elena.soto;Elena Soto;TP2;TP2 no aplica
Equipo B;carla.mendez;Carla Méndez;TP2;
Equipo C;bruno.paz;Bruno Paz;TP2;
```
::

::block-tab{label="Del programa"}
En los grupos del programa, las tareas asignadas se escriben `Curso: tarea`:

```csv
Grupo;Usuario;Nombre completo;Tareas asignadas;Observaciones
Comisión Mañana;ana.rios;Ana Ríos;Frontend: Landing;
Comisión Mañana;bruno.paz;Bruno Paz;Frontend: Landing;
Comisión Tarde;carla.mendez;Carla Méndez;Frontend: Landing;
```
::
:::

- Solo se importan **Grupo** y **Usuario**. Sacar a alguien de un grupo es borrar su fila.
- Un estudiante no puede quedar en dos grupos que tengan la misma tarea: `Fila 3 - Usuario: carla.mendez quedaría en Equipo A y en Equipo B, y los dos tienen TP2. Un estudiante solo puede estar en un grupo por tarea.`

---

## Tareas y libro del curso

### Hoja Tareas

Crea las tareas de un curso y fija su plan. Las calificables del archivo forman el **plan completo** (suman 100 %), así que es **todo o nada**. Solo XLSX: cada rúbrica va en una hoja con el nombre de su tarea. Archivo exportado: `lvega-tareas-20261208.xlsx`.

| Tarea | Tipo | Modalidad | Grupos | Entrega | Fecha límite | Tolerancia (horas) | Penalización tardía (%) | Checkpoint | Peso en el curso (%) | Equivale a (pts) | Publicación de notas | Estado |
|-------|------|-----------|--------|---------|--------------|---:|---:|----|---:|---:|----|----|
| Lectura: APIs REST | Material | | | | | | | No | | | | Publicada |
| TP1 | Calificable | Individual | | Repo | 22/09/2026 23:59 | 24 | 20 | No | 20 | 50 | En lote | Publicada |
| TP2 | Calificable | Grupal | Equipo A, Equipo B, Equipo C | Dot | 20/10/2026 23:59 | 0 | 0 | No | 30 | 75 | En lote | Publicada |
| Proyecto | Calificable | Individual | | Repo | 24/11/2026 23:59 | 48 | 10 | Sí | 50 | 125 | En lote | Publicada |

| Columna | Valores | Si va vacía |
|---------|---------|-------------|
| Tarea | Único en el curso, hasta 31 caracteres, sin `: \ / ? * [ ]` | Error |
| Tipo | `Calificable` o `Material` | Error |
| Modalidad | `Individual` o `Grupal` | Individual |
| Grupos | Nombres separados por coma, o `Todos` | Una grupal queda "Sin grupos" y no se publica |
| Entrega | `Dot`, `Byte` o `Repo` | Error en una calificable |
| Fecha límite | `dd/mm/aaaa hh:mm`, futura y dentro del periodo del curso | Error en una calificable |
| Tolerancia (horas) | Entero; `0` = no acepta tardías | La del curso |
| Penalización tardía (%) | Entero de 0 a 100; mayor que 0 exige tolerancia | La del curso |
| Checkpoint | `Sí` o `No` | No |
| Peso en el curso (%) | Entero; obligatorio en una calificable; vacío en un material | Error en una calificable |
| Publicación de notas | `A medida` o `En lote` | La del curso |
| Comentarios de auxiliares | `Sí` o `No` | La del curso |
| Recordatorio al profesor (horas antes) | Entero | La del curso |
| Instrucciones | Texto | Sin instrucciones |
| Equivale a (pts), Estado | Informativas | No se importan |

- Un nombre que ya existe en el curso solo aporta su peso; sus demás columnas deben coincidir o ir vacías.
- Una calificable sin hoja de rúbrica queda "Sin rúbrica" y no se publica.
- Ante cualquier error no se crea nada y se descarga un informe con todas las filas erróneas y su Motivo, por ejemplo: `Fila 4 - Penalización tardía: 10 % con tolerancia 0. Sin tolerancia no hay entregas tardías: deja la penalización en 0 o vacía.`

### Hojas de rúbrica

Una hoja por tarea calificable, con el nombre exacto de la tarea (`TP1`, `TP2`, `Proyecto`) y el formato de la rúbrica. Una hoja que no corresponde a ninguna tarea del archivo lo rechaza entero.

### Libro del curso

Exportación XLSX (`lvega-libro_curso-20261208.xlsx`) que reúne todo el curso. Se suma a las exportaciones sueltas.

| Hoja | Contenido | ¿Se lee al importar el libro? |
|------|-----------|:-----------------------------:|
| Info | Hoja Info | No |
| Tareas | Hoja Tareas | Sí |
| TP1, TP2, Proyecto | Una rúbrica por hoja | Sí |
| Notas | Como las notas de un curso | No (se importan con su plantilla) |
| Asistencia | Como la asistencia | No (se importa con su plantilla) |
| Grupos | Como los grupos | No (se importan con su plantilla) |

Importar el libro en otro curso lo **clona**: la revisión propone mover todas las fechas N semanas enteras según el inicio del curso nuevo y el profesor confirma.

---

## Seguimiento de entregas

Solo exportación, por tarea, **sin notas**: la exportan profesor, admin y auxiliar. Lleva además una hoja **Resumen** con los totales. Archivo: `lvega-seguimiento_entregas-20261126.xlsx`, exportado el 26/11/2026 a las 09:00, con la tolerancia de Proyecto vigente hasta las 23:59.

| Usuario | Nombre completo | Grupo | Entrega | Fecha y hora de entrega | Versiones | Calificación | Observaciones |
|---------|-----------------|-------|---------|-------------------------|----:|--------------|---------------|
| ana.rios | Ana Ríos | | A tiempo | 24/11/2026 20:05 | 2 | Calificada, sin publicar | |
| bruno.paz | Bruno Paz | | Tardía | 25/11/2026 10:30 | 1 | Falta calificar | |
| carla.mendez | Carla Méndez | | A tiempo | 23/11/2026 18:40 | 1 | Falta calificar | |
| elena.soto | Elena Soto | | Sin entrega todavía | | 0 | | Si no entrega antes de las 23:59, quedará "No entregada" |

Valores de **Entrega**: A tiempo, Tardía, Sin entrega todavía, No entregada, No aplica, Reentregada tras calificar. Valores de **Calificación**: Falta calificar, Calificada, sin publicar, Publicada. En una tarea grupal, la columna Grupo se llena y la entrega se repite en cada integrante.

---

## Plantilla de errores

Cuando una importación tiene filas con errores, las filas correctas se suben y las erróneas se descargan en `errores_<tipo>`: el **mismo formato** que se subió, solo con esas filas, y una última columna **Motivo**. Se corrige y se vuelve a subir; Motivo se ignora. Archivo: `lvega-errores_notas_curso-20261208.csv`.

:::block-tabs
::block-tab{label="XLSX"}
| Usuario | Nombre completo | TP1 - 20 % - 50 pts | TP2 - 30 % - 75 pts | Proyecto - 50 % - 125 pts | Motivo |
|---------|-----------------|------:|------:|------:|--------|
| bruno.pas | Bruno Paz | 35,00 | | | Fila 3 - Usuario: «bruno.pas» no está inscrito en Backend. Revisa cómo está escrito. |
| carla.mendez | Carla Méndez | 50,00 | 80,00 | | Fila 4 - TP2: admite hasta 75 pts y trae 80. Escribe un valor entre 0 y 75. |
| elena.soto | Elena Soto | | 60,00 | 112,50 | Fila 5 - TP2: esta tarea no cuenta para elena.soto porque entró al Equipo A después de la primera entrega. Deja la celda vacía. |
::

::block-tab{label="CSV"}
```csv
Usuario;Nombre completo;TP1 - 20 % - 50 pts;TP2 - 30 % - 75 pts;Proyecto - 50 % - 125 pts;Motivo
bruno.pas;Bruno Paz;35,00;;;Fila 3 - Usuario: «bruno.pas» no está inscrito en Backend. Revisa cómo está escrito.
carla.mendez;Carla Méndez;50,00;80,00;;Fila 4 - TP2: admite hasta 75 pts y trae 80. Escribe un valor entre 0 y 75.
elena.soto;Elena Soto;;60,00;112,50;Fila 5 - TP2: esta tarea no cuenta para elena.soto porque entró al Equipo A después de la primera entrega. Deja la celda vacía.
```
::
:::

- El Motivo sigue el formato `Fila n - columna: qué pasa. Cómo arreglarlo.`, con todos los errores de la fila juntos y sin códigos de regla.
- "Fila n" es la fila del archivo que se subió.
- Un usuario repetido manda **todas** sus filas aquí.
- Los errores del archivo entero (cabecera, sumas ≠ 100 %, curso inactivo o "pendiente de ponderar") no generan esta plantilla: rechazan todo y se explican en pantalla.
