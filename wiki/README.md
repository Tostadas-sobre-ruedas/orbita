---
title: Inicio
description: ''
published: true
date: '2026-12-09T21:48:00.321Z'
tags: []
editor: markdown
dateCreated: '2026-12-09T21:43:26.921Z'
---

# Inicio

Órbita es una plataforma de gestión de aprendizaje: organiza programas, cursos, sesiones, tareas, entregas, calificaciones y notificaciones para los roles admin, profesor, auxiliar y estudiante. Órbita no guarda archivos: los documentos viven en DOT y los videos en Byte, y Órbita guarda el enlace (DN-02).

Esta wiki reúne todo lo que el equipo sabe y decidió sobre el negocio y el dominio de Órbita. Es la referencia única: si algo no está aquí, todavía no está definido. Aquí no se habla de tecnología; las decisiones técnicas se registran aparte.

## Cómo está organizada

1. **[Negocio y dominio](02-negocio-y-dominio.md)**: lo que todo el equipo necesita saber antes de entrar en un epic. Visión y alcance, modelo de dominio, roles, configuraciones, notificaciones, carga masiva, las preguntas abiertas y el glosario.
2. **[Epics](03-epics.md)**: una sección por epic, con su alcance, sus pantallas y sus reglas.
3. **[Registro de decisiones](04-registro-de-decisiones.md)**: todo lo decidido, en una hoja para las decisiones transversales y otra por epic.

Si es tu primera vez, lee en este orden: [Visión y alcance](02-negocio-y-dominio/01-vision-y-alcance.md), [Modelo de dominio](02-negocio-y-dominio/02-modelo-de-dominio.md), [Roles y permisos](02-negocio-y-dominio/03-roles-y-permisos.md) y el [Glosario](02-negocio-y-dominio/08-glosario.md).

## Códigos

Las reglas y decisiones llevan un código para que las historias de usuario y los criterios de aceptación las citen sin repetirlas:

| Prefijo | Qué es | Dónde se define |
|---------|--------|-----------------|
| DN-xx | Decisión de negocio transversal | [Decisiones transversales](04-registro-de-decisiones/01-transversales.md) |
| DN-CAL-xx, DN-MOB-xx… | Decisión de negocio de un epic (tres letras por epic) | [Registro de decisiones](04-registro-de-decisiones.md), en la hoja del epic |
| P-xx | Pregunta abierta | [Preguntas abiertas](02-negocio-y-dominio/07-preguntas-abiertas.md) |
| CONF-xx | Configuración (A: la fija el admin; P: el profesor) | [Configuraciones y herencia](02-negocio-y-dominio/04-configuraciones-y-herencia.md) |
| PC-xx | Regla del protocolo de calificaciones | [Protocolo de calificaciones](03-epics/02-calificaciones/02-protocolo-de-calificaciones.md) |
| C-xx / M-xx | Capacidad de un epic | La página índice del epic |

Los códigos son para el equipo: el usuario de Órbita nunca los ve (DN-23).

Cómo se relacionan:

::block-diagram
```mermaid
flowchart LR
  PQ["Preguntas abiertas<br/>P-xx"] -->|"al cerrarse"| DEC["Decisiones de negocio<br/>DN-xx · DN-CAL-xx · DN-MOB-xx"]
  DEC --> REG["Reglas y configuraciones<br/>PC-xx · CONF-xx"]
  REG --> CAP["Capacidades del epic<br/>C-xx · M-xx"]
  DEC --> CAP
  CAP --> US["Historias de usuario"]
```
::
