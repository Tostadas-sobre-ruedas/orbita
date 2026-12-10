---
title: >-
  05. Gestionar el estado en Angular usando Signals para estado global y Query
  para estado de servidor
description: ''
published: true
date: '2026-12-10T19:23:03.543Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T03:25:01.762Z'
---

# 05. Gestionar el estado en Angular usando Signals para estado global y Query para estado de servidor

Fecha: 2026-12-09 · Estado: Aceptado

## Contexto
En Órbita conviven dos tipos de estado: datos que vienen del backend (cursos, tareas, versiones de entregas, rúbricas, libro de notas y notificaciones) y estado propio de la sesión y la interfaz (usuario autenticado, rol activo por programa, contador de no leídas y estados de carga/error).
El equipo es de 4-5 personas y necesita una solución clara, mantenible y con poco código repetitivo para sincronizar datos tras crear entregas o calificar.

## Decisión
Usaremos **Angular Signals** para el estado global y de UI en el cliente, y **Query** (TanStack Query para Angular) para el estado de servidor, su caché e invalidación tras consultas o cambios.

## Alternativas consideradas
1. **NgRx Store completo** - Descartado porque exige escribir demasiado código repetitivo (acciones, reducers, efectos) para el tamaño del equipo y el tiempo del proyecto.
2. **Solo servicios con HttpClient y observables/variables manuales** - Descartado porque obliga a manejar a mano la caché, reintentos, estados de carga/error y actualización de listas cuando cambia una entrega o nota.

## Consecuencias
**Ventajas:**
+ Separa con claridad qué viene del servidor y qué es estado local/global de la app, facilitando el mantenimiento.
+ Reduce código repetitivo al manejar caché, estados de carga/error y refresco de datos tras mutaciones.
**Desventajas:**
- Añade la librería de Query como dependencia adicional en el frontend de Angular.
- El equipo debe acordar convenciones de claves de caché y señales para no duplicar la misma información en ambos lados.

## Cuando revisar esta decision
→ Revisar esta decisión si la app móvil necesita modo offline complejo con sincronización local avanzada que supere el manejo estándar de caché de consultas.

## Matriz de decisión

Puntuación de **1 (malo)** a **5 (excelente)** según las necesidades de Órbita (separación clara entre estado de servidor y estado global/UI, bajo código repetitivo para un equipo de 4 personas y sincronización tras mutaciones):

| Criterio (peso) | Angular Signals + Query | NgRx Store completo | Solo HttpClient y observables/variables manuales |
| :--- | :---: | :---: | :---: |
| **Bajo código repetitivo y productividad del equipo (30%)** | 5 | 2 | 3 |
| **Gestión de caché, sincronización y estados de carga/error (30%)** | 5 | 4 | 2 |
| **Separación clara de estado servidor vs. UI/sesión (25%)** | 5 | 4 | 2 |
| **Ligereza de dependencias y simplicidad inicial (15%)** | 4 | 2 | 5 |
| **Puntuación ponderada** | **4,85** | **3,10** | **2,75** |

