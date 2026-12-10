---
title: '09. Frontend: Angular'
description: ''
published: true
date: '2026-12-10T23:44:11.153Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T18:59:04.506Z'
---

# 09. Frontend: Angular

## 09. Usar Angular como Framework del Frontend
Fecha: 2026-12-10   ·   Estado: Aceptado

## Contexto
La plataforma Órbita requiere una aplicación web SPA (Single Page Application) para cuatro roles de usuario (Administrador, Profesor, Estudiante y Auxiliar) con control de acceso por rutas, autenticación OIDC con PKCE y manejo de tokens JWT, caché en cliente, notificaciones en tiempo real mediante WebSockets/STOMP y consumo de la API REST (`/api/v1`) y de las funcionalidades de asistencia con IA. Se busca mantener uniformidad arquitectónica, tipado estricto con TypeScript, mantenibilidad a largo plazo y convenciones claras para todo el equipo de desarrollo a medida que crecen los módulos del sistema.

## Decisión
Usaremos Angular con TypeScript para desarrollar el cliente web SPA de Órbita, aprovechando su arquitectura estandarizada (componentes, servicios, guards e interceptores HTTP) y sus herramientas integradas de enrutamiento y formularios.

## Alternativas consideradas
1. React (con TypeScript) — Descartado porque, al ser una librería enfocada principalmente en la capa de vista, obliga al equipo a definir, integrar y mantener por separado múltiples librerías de terceros para enrutamiento, gestión de estado, formularios e interceptores HTTP, aumentando el riesgo de inconsistencias estructurales entre los módulos del proyecto.

## Consecuencias
Ventajas: 
+ Estructura opinada y uniforme en todo el código base, facilitando la incorporación de desarrolladores y la revisión de código.
+ Integración nativa y coherente de guards para control de rutas por rol, interceptores para inyección/renovación de JWT y soporte estricto de TypeScript.
+ Ecosistema oficial unificado (CLI, Router, Forms, HttpClient) que reduce la toma de decisiones repetitivas de infraestructura frontend.

Desventajas: 
- Curva de aprendizaje inicial más pronunciada (RxJS, inyección de dependencias y convenciones propias del framework).
- Mayor cantidad de código estructural (boilerplate) en comparación con soluciones más ligeras.

## Cuando revisar esta decision
→ Si el equipo incorpora desarrolladores sin experiencia previa en Angular y los tiempos de entrega del frontend se ven afectados críticamente, o si se requiere compartir directamente componentes de interfaz con un ecosistema basado exclusivamente en React.

## Matriz de decisión

Puntuación de **1 (malo)** a **5 (excelente)** según las necesidades de Órbita (uniformidad arquitectónica, tipado estricto con TypeScript, mantenibilidad a largo plazo, convenciones claras para todo el equipo y menor curva/boilerplate inicial):

| Criterio (peso) | Angular con TypeScript | React (con TypeScript) |
| :--- | :---: | :---: |
| **Uniformidad arquitectónica y convenciones del equipo (35%)** | 5 | 2 |
| **Ecosistema integrado (routing, guards, interceptores, forms) (30%)** | 5 | 3 |
| **Mantenibilidad a largo plazo y tipado estricto (20%)** | 5 | 4 |
| **Curva de aprendizaje inicial y menor boilerplate (15%)** | 2 | 4 |
| **Puntuación ponderada** | **4,55** | **3,00** |
