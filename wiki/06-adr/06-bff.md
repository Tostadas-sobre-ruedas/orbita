---
title: 06. No Backend for Frontend (BFF)
description: ''
published: true
date: '2026-12-10T23:49:41.398Z'
tags: []
editor: markdown
dateCreated: '2026-12-09T23:15:00.000Z'
---

# 06. No Backend for Frontend (BFF)

## 06. No implementar un Backend for Frontend (BFF)
Fecha: 2026-12-09 · Estado: Aceptado

## Contexto

Órbita es una plataforma educativa que contará con diferentes roles de usuario, como estudiantes, profesores, mentores y administradores. Cada rol tendrá acceso a funcionalidades e información específicas.

Se consideró implementar un patrón Backend for Frontend (BFF) como una capa intermedia entre el frontend y el backend, con el propósito de adaptar y consolidar las respuestas de los distintos módulos según las necesidades de cada experiencia de usuario.

Sin embargo, considerando el alcance del proyecto, el tiempo disponible para su desarrollo y la arquitectura de monolito modular seleccionada, implementar esta capa representaría un esfuerzo adicional de desarrollo y mantenimiento.

## Decisión

**No implementaremos el patrón Backend for Frontend (BFF) en el proyecto Órbita.**

El frontend consumirá directamente las APIs REST expuestas por el backend modular.

La adaptación de la información y la organización de las solicitudes se resolverán mediante los endpoints y contratos definidos en el backend, evitando incorporar una capa adicional que incremente la complejidad de la solución sin aportar un beneficio proporcional a las necesidades actuales del proyecto.

## Alternativas consideradas

1. **Implementar un BFF único para el frontend** — Descartado porque agrega una capa adicional de desarrollo y mantenimiento, cuyo beneficio no justifica el esfuerzo para el alcance actual.
2. **Implementar un BFF independiente por cada rol de usuario** — Descartado porque incrementaría la cantidad de componentes que desarrollar y mantener, generando complejidad adicional.
3. **Consumo directo de APIs REST desde el frontend** — Seleccionada porque permite aprovechar los endpoints del backend modular sin introducir una capa intermedia adicional.

## Consecuencias

**Ventajas:**
+ Menor complejidad arquitectónica.
+ Reducción del esfuerzo y tiempo de desarrollo.
+ Menor cantidad de componentes que mantener y desplegar.
+ Comunicación directa entre el frontend y las APIs del backend.
+ Se aprovecha la separación de responsabilidades establecida en el monolito modular.

**Desventajas:**
- El frontend podría necesitar realizar varias solicitudes para construir una misma vista.
- Algunas respuestas podrían contener información que no sea necesaria para todos los roles.
- Si las necesidades de cada interfaz aumentan, podría ser necesario adaptar o ampliar los endpoints existentes.

## Cuando revisar esta decisión

→ Si se incorporan nuevos frontends o clientes que requieran respuestas y funcionalidades significativamente diferentes.

→ Si la cantidad de solicitudes desde el frontend afecta considerablemente el rendimiento de la aplicación.

→ Si la adaptación y consolidación de información desde el frontend genera una complejidad que justifique incorporar una capa BFF.

## Matriz de decisión

Puntuación de **1 (malo)** a **5 (excelente)** según las necesidades de Órbita (alcance actual, tiempo de desarrollo acotado, monolito modular y simplicidad de componentes frente a agregación de datos por rol):

| Criterio (peso) | Consumo directo de APIs REST | BFF único para el frontend | BFF independiente por cada rol |
| :--- | :---: | :---: | :---: |
| **Menor esfuerzo, tiempo y complejidad de componentes (35%)** | 5 | 3 | 1 |
| **Adecuación al alcance actual y monolito modular (30%)** | 5 | 3 | 2 |
| **Adaptación y consolidación de datos por rol (20%)** | 2 | 4 | 5 |
| **Eficiencia de solicitudes desde el frontend (15%)** | 3 | 4 | 4 |
| **Puntuación ponderada** | **4,30** | **3,35** | **2,35** |
