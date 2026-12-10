---
title: >-
  03. Persistir los datos en PostgreSQL con un esquema por módulo, JPA/Hibernate
  y migraciones con Flyway
description: ''
published: true
date: '2026-12-10T12:00:00.000Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T12:00:00.000Z'
---

# 03. Persistir los datos en PostgreSQL con un esquema por módulo, JPA/Hibernate y migraciones con Flyway

Fecha: 2026-12-10 · Estado: Aceptado

## Contexto

El dominio de Órbita es fuertemente relacional: programas que contienen cursos, cursos con sesiones y tareas, tareas con rúbricas y entregas, entregas con versiones y calificaciones. Varias reglas exigen consistencia estricta; por ejemplo, un cambio en el plan de ponderación recalcula notas ya publicadas y debe quedar registrado en la auditoría junto con su motivo.

El backend es un monolito modular (ADR 01), por lo que hace falta definir cómo se reparten los datos entre los módulos sin acoplarlos, y cómo evoluciona el esquema de forma controlada.

## Decisión

Usaremos **PostgreSQL** como base de datos relacional única, con **un esquema por módulo** (`cursos`, `entregas`, `calificaciones`, etc.).

- Cada módulo es **dueño de su esquema**: solo él lee y escribe sus tablas. Si necesita datos de otro módulo, los pide por su interfaz pública, sin *joins* ni claves foráneas entre esquemas.
- El acceso a datos se hará con **Spring Data JPA (Hibernate)** desde la capa de repositorio de cada módulo.
- Los cambios de esquema se versionan con **Flyway**: migraciones SQL numeradas dentro de cada módulo, aplicadas al arrancar la aplicación.
- Hibernate no crea ni modifica tablas, solo valida el esquema: todo cambio pasa por una migración.
- Keycloak usa su propia base o esquema, separado de los datos de Órbita (ADR 07).

::block-diagram{caption="Una instancia de PostgreSQL, un esquema por módulo"}
```mermaid
flowchart LR
  subgraph APP["Backend (monolito modular)"]
    MC["Módulo Cursos"]
    ME["Módulo Entregas"]
    MK["Módulo Calificaciones"]
  end
  subgraph PG["PostgreSQL (una instancia)"]
    SC[("Esquema cursos")]
    SE[("Esquema entregas")]
    SK[("Esquema calificaciones")]
  end
  KC["Keycloak"] --> KDB[("Base o esquema de Keycloak")]
  MC --> SC
  ME --> SE
  MK --> SK
  MK -->|"interfaz pública"| ME
  MK -. "sin acceso directo ni joins" .-> SE
```
::

Cómo se aplica un cambio de esquema al arrancar:

::block-diagram{caption="Migraciones con Flyway al arrancar la aplicación"}
```mermaid
flowchart LR
  A["Arranque de la aplicación"] --> B["Flyway aplica las migraciones pendientes de cada esquema"]
  B --> C{"¿Alguna migración falla?"}
  C -->|"sí"| D["La aplicación no arranca"]
  C -->|"no"| E["Hibernate valida las entidades contra el esquema"]
  E --> F["Aplicación lista"]
```
::

## Alternativas consideradas

1. **Un único esquema compartido** — Descartado porque permite consultas cruzadas entre módulos que rompen sus límites y hacen difícil separarlos más adelante.
2. **Una base de datos por módulo** — Descartado porque multiplica instancias, costos y operación, y obliga a resolver la consistencia entre bases sin un beneficio claro para el MVP.
3. **Base de datos documental (NoSQL)** — Descartada porque el dominio es relacional y necesita transacciones y restricciones de integridad.

## Consecuencias

**Ventajas:**
+ Transacciones ACID e integridad referencial dentro de cada módulo.
+ Una sola instancia que administrar (Amazon RDS, ADR 08) y el mismo motor en local (Docker) y en producción.
+ El esquema por módulo hace visibles los límites del monolito modular también en la base.

**Desventajas:**
- Sin claves foráneas entre esquemas, la consistencia entre módulos debe cuidarse desde el código.
- Las vistas que combinan datos de varios módulos (como el libro de notas) requieren componer la información en el servicio.
- JPA puede generar consultas ineficientes (por ejemplo, el problema N+1) si no se revisan las relaciones y la carga de datos.

## Cuando revisar esta decisión

→ Si un módulo necesita escalar su almacenamiento de forma independiente o se extrae como servicio propio.

→ Si las consultas que combinan varios módulos se vuelven un problema de rendimiento que justifique vistas o réplicas de lectura.
