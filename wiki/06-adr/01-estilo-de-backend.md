---
title: '01. Backend: Monolito Modular'
description: ''
published: true
date: '2026-12-11T00:18:58.223Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T12:00:00.000Z'
---

# 01. Backend: Monolito Modular

# 01. Construir el backend como un monolito modular organizado en capas por módulo
Fecha: 2026-12-10 · Estado: Aceptado

## Contexto

Órbita reúne varias áreas de negocio con reglas propias (cursos, entregas, calificaciones, notificaciones, etc.), y muchas operaciones cruzan esas áreas; por ejemplo, publicar una nota toca la entrega y los avisos al estudiante.

El equipo es de 4 personas, con un tiempo de desarrollo acotado, y necesita una estructura que permita trabajar en paralelo por área y que sea sencilla de desplegar.

## Decisión

Construiremos el backend en **Spring Boot como un monolito modular**: una sola aplicación desplegable, dividida en módulos alineados con las áreas de negocio.

- Cada módulo se organiza **en capas**: controlador (API REST) → servicio (reglas de negocio) → repositorio (acceso a datos).
- Un módulo solo usa a otro a través de su **interfaz pública** (servicios expuestos); nunca accede a sus clases internas ni a sus tablas.
- `shared/` contiene solo lo transversal (seguridad, manejo de errores, utilidades), nunca reglas de negocio.

::block-diagram{caption="Módulos del backend y dependencias permitidas"}
```mermaid
flowchart TB
  CLI["Web y app móvil"]
  subgraph CAL["Módulo Calificaciones"]
    direction TB
    C1["Controlador"] --> C2["Servicio"] --> C3["Repositorio"]
  end
  subgraph ENT["Módulo Entregas"]
    direction TB
    E1["Controlador"] --> E2["Servicio"] --> E3["Repositorio"]
  end
  subgraph NOT["Módulo Notificaciones"]
    direction TB
    N1["Controlador"] --> N2["Servicio"] --> N3["Repositorio"]
  end
  SH["shared/<br/>seguridad, errores, utilidades"]
  CLI -->|"REST"| C1
  CLI -->|"REST"| E1
  CLI -->|"REST"| N1
  C2 -->|"interfaz pública"| E2
  C2 -->|"interfaz pública"| N2
  CAL -.-> SH
  ENT -.-> SH
  NOT -.-> SH
```
::

Ejemplo de una operación que cruza módulos, publicar una nota:

::block-diagram{caption="Publicar una nota: llamadas en memoria dentro de una misma transacción"}
```mermaid
sequenceDiagram
  actor P as Profesor
  participant CAL as Calificaciones
  participant ENT as Entregas
  participant NOT as Notificaciones
  P->>CAL: Publicar nota (REST)
  activate CAL
  CAL->>ENT: Consultar la última versión de la entrega
  ENT-->>CAL: Versión vigente
  CAL->>CAL: Guardar y publicar la nota
  CAL->>NOT: Registrar el aviso al estudiante
  Note over CAL,NOT: Una sola transacción: si algo falla, no se guarda nada
  CAL-->>P: Nota publicada
  deactivate CAL
  Note over NOT: El envío del aviso es asíncrono (ADR 02)
```
::

## Alternativas consideradas

1. **Microservicios** — Descartado porque exige despliegue, monitoreo y comunicación por red entre servicios y transacciones distribuidas, un costo operativo que el equipo no puede asumir en el MVP.
2. **Monolito tradicional en capas globales** (un único paquete de controladores, servicios y repositorios) — Descartado porque mezcla las áreas de negocio, dificulta repartir el trabajo y tiende a generar dependencias cruzadas difíciles de deshacer.

## Consecuencias

**Ventajas:**
+ Un solo artefacto que compilar, probar y desplegar.
+ Las operaciones que cruzan módulos se resuelven con llamadas en memoria y en una misma transacción.

**Desventajas:**
- Los límites entre módulos dependen de la disciplina del equipo.
- Todo el backend escala en conjunto, aunque la carga se concentre en un solo módulo.

## Cuando revisar esta decisión

→ Si un módulo necesita escalar o desplegarse con un ritmo muy distinto al resto.

→ Si los límites entre módulos se rompen con frecuencia.

## Matriz de decisión

Puntuación de **1 (malo)** a **5 (excelente)** según las prioridades actuales del proyecto (equipo de 4 personas, tiempo acotado y operaciones transaccionales entre áreas):

| Criterio (peso) | Monolito tradicional | Monolito modular | Microservicios |
| :--- | :---: | :---: | :---: |
| **Simplicidad operativa y de despliegue (25%)** | 5 | 5 | 1 |
| **Trabajo en paralelo y separación por área (25%)** | 2 | 4 | 5 |
| **Consistencia transaccional entre áreas (20%)** | 5 | 5 | 2 |
| **Velocidad de entrega en tiempo acotado (20%)** | 5 | 5 | 2 |
| **Escalabilidad independiente por módulo (10%)** | 1 | 2 | 5 |
| **Puntuación ponderada** | **3,85** | **4,45** | **2,75** |
<<<<<<< HEAD
=======


>>>>>>> 32c2b11 (docs:06-adr/01-estilo-backend decision matrix added)
