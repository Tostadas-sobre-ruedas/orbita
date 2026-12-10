# 02. Protocolo de calificaciones

> **Por qué existe.** En Órbita, todo lo que toca una nota (calificar en pantalla, importar, exportar, generar una rúbrica con IA, aplicar asistencia, notificar) funciona bajo **un único protocolo**: un conjunto de conceptos y reglas compartidos. No son piezas independientes. Si algo no cumple el protocolo, **Órbita lo rechaza al instante y explica por qué**. No se permite trabajar sobre un borrador mal formado.

Las reglas llevan un ID `PC-xx` para que las US y los criterios de aceptación puedan citarlas. Todas están validadas por el equipo (ver el [Registro de decisiones](../../04-registro-de-decisiones.md)). Los códigos son para el equipo: **el usuario nunca los ve** (DN-23).

## Secciones

Cada sección del protocolo es una página propia; cuando la wiki dice "§n" o "sección n", se refiere a la página con ese número.

1. [Principios](02-protocolo-de-calificaciones/01-principios.md)
2. [Jerarquía de ponderación](02-protocolo-de-calificaciones/02-jerarquia-de-ponderacion.md)
3. [Rúbrica](02-protocolo-de-calificaciones/03-rubrica.md)
4. [Notas ponderadas](02-protocolo-de-calificaciones/04-notas-ponderadas.md)
5. [Entrega tardía, penalización y no entrega](02-protocolo-de-calificaciones/05-entrega-tardia-y-no-entrega.md)
6. [Reglas de ponderación](02-protocolo-de-calificaciones/06-reglas-de-ponderacion.md)
7. [Notas grupales](02-protocolo-de-calificaciones/07-notas-grupales.md)
8. [Ciclo de vida de una nota](02-protocolo-de-calificaciones/08-ciclo-de-vida-de-una-nota.md)
9. [Exportación](02-protocolo-de-calificaciones/09-exportacion.md)
10. [Importación](02-protocolo-de-calificaciones/10-importacion.md)
11. [Usos del protocolo](02-protocolo-de-calificaciones/11-usos-del-protocolo.md)
12. [Formatos de archivo, con ejemplos](02-protocolo-de-calificaciones/12-formatos-de-archivo.md)

::block-diagram
```mermaid
mindmap
  root((Protocolo de calificaciones))
    1 Principios
      Un solo protocolo
      Rechazo inmediato
      La IA sugiere, nunca califica
    2 Jerarquía de ponderación
      Programa, curso, tarea y criterio
      Pesos enteros que suman 100 %
    3 Rúbrica
      Criterios × niveles
      El nivel orienta, el % es libre
    4 Notas ponderadas
      Puntos desde CONF-A1
      Mayor resto
    5 Entrega tardía
      Tolerancia y penalización
      No entregada vale 0 %
    6 Reglas de ponderación
      Asistencia
      Nota mínima de aprobación
    7 Notas grupales
      Nota idéntica para todos
    8 Ciclo de vida de una nota
      Borrador, publicada, edición
    9 Exportación
      Solo puntos
    10 Importación
      Revisión y subida
    11 Usos del protocolo
    12 Formatos de archivo
      Un ejemplo por plantilla
      XLSX, CSV y TXT
```
::
