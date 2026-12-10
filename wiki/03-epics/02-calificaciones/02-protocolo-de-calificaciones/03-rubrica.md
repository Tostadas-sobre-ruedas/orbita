# 03. Rúbrica

## 3.1 Estructura

| ID | Regla |
|----|-------|
| PC-20 | Una rúbrica tiene **uno o más criterios**. |
| PC-21 | Cada criterio tiene un **peso %** entero, y la suma de todos los pesos es 100 % (PC-13, PC-15). |
| PC-22 | La rúbrica define **niveles**, y **todos los criterios tienen la misma cantidad**. Los niveles se numeran 0..n, con **al menos 2** (0 y 1; DN-CAL-51). |
| PC-23 | Cada celda criterio × nivel tiene un **texto descriptivo**. |
| PC-24 | La rúbrica es **visible para el estudiante** desde que se publica la tarea. |
| PC-29 | **Rúbrica en uso.** Con al menos una entrega calificada, solo se pueden corregir **textos** (criterio y descripciones de nivel), con auditoría. **Criterios, pesos y niveles quedan bloqueados**: intentarlo se rechaza con la regla explicada (DN-CAL-21). |

## 3.2 Formato de tabla (plantilla oficial)

Decisiones: DN-CAL-78 y DN-CAL-84.

El encabezado ocupa **2 filas**. Cada fila siguiente es un criterio.

```
┌───────────────┬────────────────────────────────────────────────────────┬──────────┬──────────┐
│               │                        NIVELES                         │          │          │
│ CRITERIO      ├──────────────────┬───────────────────┬─────────────────┤ PESO (%) │ NOTA (%) │
│               │ Nivel 0 - Falta  │ Nivel 1 - Parcial │ Nivel 2 - Logra │          │          │
├───────────────┼──────────────────┼───────────────────┼─────────────────┼──────────┼──────────┤
│ Funciona      │ No corre         │ Corre con errores │ Corre bien      │    50    │          │
│ Código limpio │ Desordenado      │ Aceptable         │ Prolijo         │    30    │          │
│ Tests         │ Sin tests        │ Algunos casos     │ Cobertura total │    20    │          │
└───────────────┴──────────────────┴───────────────────┴─────────────────┴──────────┴──────────┘
```

- **CRITERIO:** el texto del criterio.
- **NIVELES:** una columna por nivel (0..n), con la descripción del nivel para ese criterio. La segunda fila acepta `0`, `Nivel 0` o `Nivel 0 - nombre`; el nombre del nivel es opcional (DN-CAL-84).
- **PESO (%):** el % entero del criterio sobre la rúbrica.
- **NOTA (%):** el % que alcanzó la entrega, entre 0 y el peso del criterio. Al **importar una rúbrica** esta columna se ignora.

## 3.3 Formato textual (CSV y TXT)

Decisiones: DN-CAL-26, DN-25 y DN-CAL-84.

Es la misma plantilla escrita como **CSV separado por punto y coma**, con las **mismas 2 filas de encabezado**. Las celdas combinadas se escriben vacías. Un TXT con ese contenido se lee igual. Al importar también se acepta la coma como separador; una descripción que lleva el separador va entre comillas dobles (DN-28). Lo usan la importación de rúbricas (una sola, para XLSX, CSV o TXT) y la generación con IA (que produce exactamente este formato).

```csv
CRITERIO;NIVELES;;;PESO (%);NOTA (%)
;Nivel 0;Nivel 1;Nivel 2;;
Funciona;No corre;Corre con errores;Corre bien;50;
Código limpio;Desordenado;Aceptable;Prolijo;30;
Tests;Sin tests;Algunos casos;Cobertura total;20;
```

Se valida con las mismas reglas que la plantilla: PC-13, PC-15, PC-20, PC-22 y PC-23. Un archivo que no cumple se rechaza completo (PC-80). Las variantes que se aceptan (coma como separador, fila de niveles) y los mensajes de rechazo están en [Formatos de archivo](12-formatos-de-archivo.md).

## 3.4 Cómo se califica un criterio

| ID | Regla |
|----|-------|
| PC-25 | El profesor elige el **nivel** que mejor describe la entrega. El nivel **orienta, pero no fija** la nota. Guardar una calificación exige nivel y nota en cada criterio; si falta alguno, se rechaza. Las notas importadas son la excepción (PC-83, DN-16). |
| PC-26 | El profesor escribe la nota del criterio como **un % entero libre dentro de [0, peso del criterio]**. Un valor fuera del rango se rechaza con esta regla; uno con decimales, con PC-35 (DN-CAL-63, DN-CAL-77). |
| PC-27 | **Señal visual:** la celda del nivel elegido **se resalta**. Las demás celdas se ven planas: solo texto, fondo blanco. Esto forma parte del protocolo, así que se ve igual en pantalla, en la vista del estudiante y en la exportación. |
| PC-28 | **Nota de la tarea (%)** = Σ notas de los criterios. Va de 0 a 100 %. |

::block-diagram
```mermaid
flowchart LR
  N["Elige el nivel que mejor<br/>describe la entrega"] --> P["Escribe la nota del criterio<br/>% entero entre 0 y su peso"]
  P --> V{"¿Entero y<br/>en rango?"}
  V -->|"no"| R["Rechazo con la regla explicada"]
  R --> P
  V -->|"sí"| S["Se resalta la celda<br/>del nivel elegido"]
  S --> T["Nota de la tarea = Σ criterios"]
  class R rechazo
  classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
```
::
