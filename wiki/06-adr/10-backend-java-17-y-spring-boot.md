---
title: 10. Backend Java 17 y Spring Boot
description: ''
published: true
date: '2026-12-10T23:50:47.090Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T19:03:15.623Z'
---

# 10. Backend Java 17 y Spring Boot

## 10. Adoptar Java 17 y Spring Boot como base del backend monolito modular
Fecha: 2026-12-10   ·   Estado: Aceptado

## Contexto
La plataforma Órbita necesita un backend como monolito modular que exponga una API REST (`/api/v1`), valide tokens JWT, aplique seguridad y control de acceso por roles, organice módulos académicos, de entregas, calificaciones y notificaciones, maneje persistencia relacional y eventos/outbox, e integre servicios externos y asistencia de IA. La decisión debe alinearse directamente con los lineamientos y restricciones establecidos en el documento de requisitos del proyecto.

## Decisión
Usaremos Java 17 y Spring Boot para implementar el backend monolito modular de Órbita, manteniéndonos fieles a lo definido en el documento de requisitos.

## Alternativas consideradas
1. ASP.NET (C#) - Descartada porque el documento de requisitos define Java 17 y Spring Boot como el estándar acordado para el backend, y apegarse a él evita desviar el alcance, la estandarización del proyecto y los criterios del equipo por aprender sobre el backend durante el módulo.

## Consecuencias
Ventajas: 
+ Alineación total con el documento de requisitos y las expectativas técnicas del proyecto.
+ Ecosistema maduro y cohesionado de Spring Boot para APIs REST, seguridad basada en JWT, acceso a datos y organización modular.
+ Mayor consistencia en la estructura del servicio, configuración y mantenimiento dentro del equipo.

Desventajas: 
- Menor margen para explorar o introducir stacks alternativos que no estén contemplados en los requisitos vigentes.
- Requiere disciplina interna dentro del monolito modular para mantener bien aislados los límites entre módulos y el patrón outbox.

## Cuando revisar esta decision
→ Si una actualización formal del documento de requisitos cambia el stack tecnológico permitido o si surgen restricciones operativas o de rendimiento que el documento de requisitos habilite revisar.

## Matriz de decisión

Puntuación de **1 (malo)** a **5 (excelente)** según las necesidades de Órbita (alineación con el documento de requisitos, soporte para monolito modular con API REST, seguridad JWT, persistencia relacional/outbox e integración con servicios/IA, y consistencia del equipo):

| Criterio (peso) | Java 17 y Spring Boot | ASP.NET (C#) |
| :--- | :---: | :---: |
| **Alineación con el documento de requisitos y alcance (40%)** | 5 | 2 |
| **Soporte para API REST, seguridad JWT, persistencia/outbox e IA (30%)** | 5 | 4 |
| **Consistencia estructural, estandarización y criterios del equipo (30%)** | 5 | 3 |
| **Puntuación ponderada** | **5,00** | **2,90** |
