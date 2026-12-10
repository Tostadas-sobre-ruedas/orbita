# 06. Reglas de ponderación

Factores externos a las tareas (por ejemplo, la asistencia) que afectan a la nota ponderada del curso o del programa.

Son factores que **no** son tareas y no se califican con rúbrica, pero que el protocolo **lee** para decidir cómo afectan a la nota ponderada final. El caso típico es la **asistencia**.

| ID | Regla |
|----|-------|
| PC-50 | Una regla de ponderación se configura en el **curso** (CONF-P6) o en el **programa** (CONF-A3). La del curso afecta a `puntos_curso`; la del programa, a `puntos_programa`. |
| PC-51 | Cada regla tiene un **título**, un **dato de entrada**, una **condición** y un **efecto**; una regla incompleta o con valores inválidos se rechaza. Los umbrales y los % de deducción son enteros (PC-35); el % de asistencia se compara exacto con el umbral (PC-35). Por ahora, el único dato de entrada es la **asistencia**: faltas (cantidad) o % de asistencia. En el programa se suman las sesiones de todos sus cursos (DN-CAL-48). |
| PC-52 | Si una regla está activa, la exportación incluye **una columna extra con su título**. Una opción permite mostrar además su **configuración completa**. |
| PC-53 | Una regla nunca modifica la nota de una tarea concreta. Actúa sobre el total del curso o del programa. |
| PC-54 | **Dato de asistencia.** Se registra **por sesión** en Órbita (pasar lista) y también se puede **importar** con la plantilla de asistencia por la [carga masiva](../../../02-negocio-y-dominio/06-carga-masiva.md). Solo lo registran o importan el **profesor** del curso y el **admin**; el auxiliar no. Los valores son **Presente** o **Ausente** (en la plantilla: P, A, Presente o Ausente, sin distinguir mayúsculas; vacío = sin cambios, DN-CAL-85). Todo cambio queda auditado. Con el curso activo es carga de datos, sin motivo ni aviso; con el curso inactivo, solo el admin, y si mueve puntos aplica PC-19 (DN-CAL-15, DN-CAL-16, DN-CAL-49, DN-CAL-58, DN-CAL-75). |
| PC-55 | **Nota mínima de aprobación.** El programa define **CONF-A2** (% entero). Cada curso lo copia al crearse como **CONF-P3**, editable por el profesor. Un curso está aprobado si `puntos_curso ≥ máx_curso × CONF-P3`; el programa, si `puntos_programa ≥ CONF-A1 × CONF-A2`. Para un estudiante con tareas "No aplica" (PC-64), máx_curso se reduce en el máx_tarea de esas tareas. CONF-A1 y CONF-A2 son obligatorios al crear el programa (DN-CAL-18, DN-CAL-57, DN-20). |
| PC-56 | **Orden y combinación.** Primero se aplican las reglas del **curso** sobre su total; luego las del **programa** sobre la suma de los cursos. Las reglas del programa **no se heredan** a los cursos. En un mismo nivel, las **deducciones se suman** (el total nunca baja de 0) y la **condición de reprobación** se evalúa aparte y **prevalece** sobre PC-55. Una deducción es un **% del máximo del nivel** (máx_curso o CONF-A1): resta puntos fijos (DN-CAL-19, DN-CAL-47). |

**Tipos de efecto:**

| Tipo | Ejemplo | Efecto |
|------|---------|--------|
| Condición de reprobación | "Con 5 faltas o más, el curso queda reprobado" | El resultado pasa a reprobado, sea cual sea la suma (prevalece sobre PC-55) |
| Deducción | "−2 % del curso por cada falta después de la 3ª" | Resta 2 % de máx_curso por falta (ej. máx 250, 5 faltas → −4 % = −10 puntos), con piso 0 |
| Informativa | "Asistencia: solo se muestra" | Sin efecto en el cálculo; se exporta como dato |
| Sin regla | "Las faltas no importan, solo las tareas" | El factor no existe para ese curso |

**Orden de aplicación** (PC-55 y PC-56):

::block-diagram
```mermaid
  flowchart TD
    PT["Σ puntos_tarea del curso"] --> RC["Reglas del curso, CONF-P6<br/>deducciones sumadas, % de máx_curso, piso 0"]
    RC --> PC["puntos_curso"]
    PC --> X1{"¿Se cumple una condición<br/>de reprobación del curso?"}
    X1 -->|"sí, prevalece"| REP1["Curso reprobado"]
    X1 -->|"no"| AP1{"puntos_curso ≥<br/>máx_curso × CONF-P3"}
    AP1 -->|"sí"| APR1["Curso aprobado"]
    AP1 -->|"no"| REP1
    PC --> SU["Σ puntos_curso de todos los cursos"]
    SU --> RP["Reglas del programa, CONF-A3<br/>deducciones sumadas, % de CONF-A1, piso 0"]
    RP --> PP["puntos_programa"]
    PP --> X2{"¿Se cumple una condición<br/>de reprobación del programa?"}
    X2 -->|"sí, prevalece"| REP2["Programa reprobado"]
    X2 -->|"no"| AP2{"puntos_programa ≥<br/>CONF-A1 × CONF-A2"}
    AP2 -->|"sí"| APR2["Programa aprobado"]
    AP2 -->|"no"| REP2
    class REP1,REP2 rechazo
    class APR1,APR2 ok
    classDef rechazo fill:#fdecea,stroke:#c62828,color:#8e1b1b
classDef ok fill:#e8f5e9,stroke:#2e7d32,color:#1b5e20
```
::
