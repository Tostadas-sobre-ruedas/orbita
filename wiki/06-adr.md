# ¿Qué es un ADR?

Un **ADR** (*Architecture Decision Record*, o Registro de Decisión de Arquitectura) es un documento breve que registra una decisión técnica o de diseño relevante tomada durante el desarrollo de un proyecto, junto con el contexto y las razones que la motivaron.

## ¿Para qué sirve?

* **Conservar la memoria del proyecto:** Evita que el equipo olvide por qué se eligió una solución en el pasado o repita discusiones ya resueltas.
* **Alinear al equipo:** Facilita que integrantes actuales y futuros entiendan los criterios técnicos detrás del sistema.
* **Hacer visibles los trade-offs:** Documenta no solo la opción elegida, sino también las alternativas descartadas y sus ventajas o desventajas.
* **Trazabilidad en Git:** Al guardarse como archivos Markdown en el repositorio, cada decisión queda versionada junto con la evolución del proyecto.

## Estructura habitual de un ADR

* **Título / Identificador:** Nombre claro y corto de la decisión (por ejemplo, `que-es-un-adr` o el tema específico).
* **Estado:** Indica si la decisión está *Propuesta*, *Aceptada*, *Reemplazada* o *Obsoleta*.
* **Contexto:** Explica el problema, necesidad o restricción técnica que motivó la decisión.
* **Decisión:** Describe de forma concreta qué se decidió hacer.
* **Alternativas consideradas:** Resume otras opciones evaluadas y por qué no se eligieron.
* **Consecuencias:** Detalla los impactos positivos, riesgos o costos de mantener esa decisión.

## Uso en este repositorio y Wiki.js

* Los archivos `.md` de esta carpeta documentan decisiones y explicaciones asociadas a la arquitectura del proyecto.
* Trabajar en una rama de desarrollo y sincronizar con Wiki.js permite revisar los cambios antes de integrarlos a la rama principal (`main`).