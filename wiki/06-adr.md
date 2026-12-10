---
title: 06. ADRs
description: ''
published: true
date: '2026-12-10T04:31:23.454Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T03:07:01.927Z'
---

# 06. ADRs

# 06. ADRs

Un **ADR** (*Architecture Decision Record*, o Registro de Decisión de Arquitectura) es un documento breve que registra una decisión técnica o de diseño relevante tomada durante el desarrollo del proyecto, junto con el contexto y las razones que la motivaron.

## Para qué sirve

- Conservar la memoria del proyecto para evitar olvidar por qué se eligió una solución o repetir discusiones ya resueltas.
- Alinear al equipo para que integrantes actuales y futuros entiendan los criterios técnicos detrás del sistema.
- Hacer visibles los trade-offs documentando tanto la opción elegida como las alternativas descartadas y sus ventajas o desventajas.
- Mantener trazabilidad en Git al guardarse como archivos Markdown versionados junto con la evolución del proyecto.

## Estructura habitual de un ADR

- **Título e identificador:** Nombre claro y corto de la decisión en minúsculas, sin tildes ni espacios (por ejemplo, `01-renderizado-hibrido-ssg-csr.md`).
- **Estado:** Indica si la decisión está *Propuesta*, *Aceptada*, *Reemplazada* o *Obsoleta*.
- **Contexto:** Explica el problema, necesidad o restricción técnica que motivó la decisión.
- **Decisión:** Describe de forma concreta qué se decidió hacer.
- **Alternativas consideradas:** Resume otras opciones evaluadas y por qué no se eligieron.
- **Consecuencias:** Detalla los impactos positivos, riesgos o costos de mantener esa decisión.

## Uso en este repositorio y Wiki.js

- Los archivos `.md` de la carpeta `06-adr/` documentan decisiones técnicas y de arquitectura del proyecto.
- Trabajar en una rama de desarrollo y sincronizar con Wiki.js permite revisar los cambios antes de integrarlos a `main`.
