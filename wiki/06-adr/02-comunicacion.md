---
title: >-
  02. Definir REST como mecanismo de comunicación y establecer el procesamiento
  síncrono y asíncrono
description: ''
published: true
date: '2026-12-10T19:16:41.865Z'
tags: []
editor: markdown
dateCreated: '2026-12-09T23:10:00.000Z'
---

# 02. Definir REST como mecanismo de comunicación y establecer el procesamiento síncrono y asíncrono

Fecha: 2026-12-09 · Estado: Aceptado

## Contexto

El proyecto Órbita utiliza una arquitectura de monolito modular, por lo que es necesario establecer un mecanismo de comunicación que permita la interacción entre sus módulos y el consumo de servicios externos.

Se requiere definir un criterio para determinar qué operaciones deben ejecutarse de manera síncrona y cuáles de manera asíncrona, considerando la eficiencia, los tiempos de respuesta y la dependencia de servicios externos.

## Decisión

Utilizaremos **REST como mecanismo de comunicación** entre el frontend y el backend, así como para las interacciones que requieran comunicación mediante APIs.

Estableceremos el siguiente criterio para clasificar los procesos:

- **Síncronos:** operaciones que no dependen de la respuesta de un servicio externo para completar su ejecución. El sistema procesa la solicitud y devuelve el resultado al usuario.
- **Asíncronos:** operaciones que requieren la intervención o respuesta de un servicio externo. Se ejecutarán en segundo plano para evitar que el usuario tenga que esperar a que finalice dicho procesamiento.

Algunos ejemplos:

- Síncronos: autenticación, consultas, creación y actualización de registros, validación de permisos e inscripciones.
- Asíncronos: envío de correos electrónicos, notificaciones push e integraciones con servicios externos.

## Alternativas consideradas

1. **REST** — Seleccionada por su simplicidad, estandarización y facilidad de integración con el frontend.
2. **GraphQL** — Descartada porque introduce complejidad adicional que no resulta necesaria para las necesidades actuales del proyecto.
3. **Comunicación mediante eventos como mecanismo principal** — Descartada porque no se considera necesaria como mecanismo general de comunicación para el alcance actual.

## Consecuencias

**Ventajas:**
+ Comunicación estandarizada entre frontend y backend.
+ Facilidad de integración y mantenimiento.
+ Separación de las operaciones que requieren respuesta inmediata de aquellas que pueden ejecutarse en segundo plano.
+ Evita que las operaciones dependientes de servicios externos bloqueen la experiencia del usuario.
+ Permite gestionar fallos y reintentos en los procesos asíncronos.

**Desventajas:**
- Los procesos asíncronos requieren mecanismos adicionales para gestionar su ejecución y estado.
- Se debe contemplar el manejo de errores, reintentos y posibles duplicaciones de operaciones.
- La comunicación REST requiere definir y mantener contratos entre consumidores y proveedores de las APIs.

## Cuando revisar esta decisión

→ Si se incorporan nuevos servicios externos o integraciones que requieran una comunicación más compleja.

→ Si el volumen de operaciones asíncronas aumenta y se necesita implementar un mecanismo especializado de mensajería o procesamiento de eventos.

→ Si REST deja de cubrir adecuadamente las necesidades de comunicación del sistema.

## Matriz de decisión

Puntuación de **1 (malo)** a **5 (excelente)** según las necesidades actuales de Órbita (monolito modular, simplicidad de integración, tiempos de respuesta sin bloqueo por servicios externos y alcance actual):

| Criterio (peso) | REST + criterio síncrono/asíncrono | GraphQL | Eventos como mecanismo principal |
| :--- | :---: | :---: | :---: |
| **Simplicidad y facilidad de integración (30%)** | 5 | 2 | 2 |
| **Adecuación al alcance actual del proyecto (25%)** | 5 | 2 | 2 |
| **Eficiencia y respuesta sin bloquear al usuario (25%)** | 4 | 4 | 5 |
| **Mantenibilidad y control de contratos/estado (20%)** | 4 | 3 | 3 |
| **Puntuación ponderada** | **4,55** | **2,70** | **2,95** |

