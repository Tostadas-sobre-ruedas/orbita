---
title: >-
  04. Combinar SSG para la landing pública con CSR para login y vistas
  privadas en Angular
description: ''
published: true
date: '2026-12-10T07:30:00.000Z'
tags: []
editor: markdown
dateCreated: '2026-12-09T23:05:00.000Z'
---

# 04. Combinar SSG para la landing pública con CSR para login y vistas privadas en Angular

Fecha: 2026-12-09 · Estado: Aceptado

## Contexto
Órbita es una plataforma de acceso cerrado donde nadie externo puede registrarse por sí mismo y casi todo el uso ocurre tras iniciar sesión (programas, cursos, tareas, entregas en DOT/Byte, calificaciones, rúbricas, libro de notas y notificaciones).
Para el público general existirá una landing page informativa (con opción de demo mockeada), mientras que las vistas privadas son muy interactivas y se reutilizarán en web y app móvil.
Se busca buen rendimiento inicial en la landing.

## Decisión
Usaremos renderizado híbrido en Angular: **SSG** para la landing page pública y **CSR** tanto para la pantalla de login como para toda la parte privada/operativa de la aplicación.

## Alternativas consideradas
1. **CSR en toda la aplicación** — Descartado porque obliga a descargar y ejecutar toda la app en el navegador antes de mostrar la landing pública, empeorando la carga inicial para visitantes externos.
2. **SSR en todo el sitio** — Descartado porque las pantallas privadas requieren sesión y no necesitan SEO, y mantener un servidor Node.js activo solo para renderizar páginas añade complejidad y costo innecesario.

## Consecuencias
Ventajas:
+ La landing pública carga rápido y se sirve como archivo estático..
+ El login (con Keycloak) y las pantallas privadas funcionan como SPA fluida.
Desventajas:
- Hay que mantener configurada la separación de rutas entre lo pre-renderizado en build (SSG) y lo que se ejecuta en el navegador (CSR).
- Los componentes de la landing no deben depender de datos del navegador durante el build estático.

## Cuando revisar esta decision
→ Revisar esta decisión si en el futuro se publica un catálogo abierto de cursos con contenido dinámico que necesite indexación SEO actualizada.
