---
title: '03. Persistencia: PostgreSQL'
description: ''
published: true
date: '2026-12-10T23:49:05.785Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T12:00:00.000Z'
---

# 03. Persistencia: PostgreSQL

## 03. Persistir los datos en PostgreSQL
Fecha: 2026-12-10 · Estado: Aceptado

## Contexto

El dominio de Órbita es fuertemente relacional: programas que contienen cursos, cursos con sesiones y tareas, tareas con rúbricas y entregas, entregas con versiones y calificaciones. Varias reglas exigen consistencia estricta; por ejemplo, un cambio en el plan de ponderación recalcula notas ya publicadas y debe quedar registrado en la auditoría.

## Decisión

Usaremos **PostgreSQL** como base de datos relacional del backend.

## Alternativas consideradas

1. **MySQL / MariaDB** — Descartado porque PostgreSQL ofrece un soporte más completo de tipos de datos, restricciones y extensiones, con el mismo costo de operación.
2. **Base de datos documental (NoSQL, como MongoDB)** — Descartada porque el dominio es relacional y necesita transacciones y restricciones de integridad entre entidades.

## Consecuencias

**Ventajas:**
+ Transacciones ACID e integridad referencial para las reglas que exigen consistencia.
+ El mismo motor en desarrollo local (Docker) y en producción (Amazon RDS, ADR 08).

**Desventajas:**
- Los cambios de esquema deben planificarse y aplicarse de forma controlada en cada entorno.
- Queda pendiente definir cómo accede el backend a la base y cómo se versiona el esquema.

## Cuando revisar esta decisión

→ Si aparecen datos que no encajan en el modelo relacional y su volumen justifique un almacenamiento especializado.

## Matriz de decisión

Puntuación de **1 (malo)** a **5 (excelente)** según las necesidades del dominio de Órbita (modelo fuertemente relacional, consistencia estricta, auditoría y paridad entre entornos local y producción):

| Criterio (peso) | PostgreSQL | MySQL / MariaDB | Base de datos documental (NoSQL, ej. MongoDB) |
| :--- | :---: | :---: | :---: |
| **Consistencia estricta, ACID e integridad relacional (35%)** | 5 | 4 | 2 |
| **Adecuación al dominio relacional y auditoría (25%)** | 5 | 4 | 2 |
| **Tipos de datos, restricciones y extensiones (20%)** | 5 | 3 | 3 |
| **Costo operativo y paridad entre entornos (20%)** | 5 | 5 | 3 |
| **Puntuación ponderada** | **5,00** | **4,00** | **2,40** |
