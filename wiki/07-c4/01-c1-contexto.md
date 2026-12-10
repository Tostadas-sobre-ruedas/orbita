---
title: '01. C1: Contexto'
description: ''
published: true
date: '2026-12-10T14:51:58.944Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T14:51:58.944Z'
---

# 01. C1: Contexto

# 01. C1: Contexto

Vista general del sistema Órbita en su entorno, mostrando los roles de usuarios que interactúan con la plataforma y los sistemas externos conectados.

::block-diagram{caption="Diagrama C4 Nivel 1 (Contexto) — Plataforma Órbita"}
```mermaid
flowchart TB
  Admin["Administrador\n[Persona]\nGestiona usuarios, roles, programas y auditoría"]
  Prof["Profesor (Trainer)\n[Persona]\nGestiona cursos, enlaces, rúbricas y notas"]
  Est["Estudiante (Trainee)\n[Persona]\nConsulta cursos, entrega Dot/Byte/repo y ve notas"]
  Aux["Auxiliar / Mentor\n[Persona]\nRevisa entregas y deja feedback (sin calificar)"]

  Orbita["Sistema Órbita\n[Plataforma LMS / Gestión Académica]\nProgramas, módulos, cursos, tareas, rúbricas, libro de notas ponderadas, reportes y auditoría.\n(Solo guarda enlaces a DOT, Byte y repositorios)"]

  OIDC["Proveedor OIDC\n[Cognito / Keycloak]\nAutenticación, tokens JWT y recuperación de clave"]
  DotByte["DOT y Byte\n[Plataformas externas DH]\nAlojamiento y vista de documentos y videos"]
  Repos["Repositorios de Código\n[GitHub / GitLab]\nCódigo fuente entregado por estudiantes"]
  Push["Correo y Push\n[AWS SES / FCM]\nEnvío de correos y notificaciones push"]
  LLM["Proveedor LLM Externo\n[API IA externa]\nAsistencia IA con datos anonimizados"]

  Admin -->|"Administra usuarios, roles y programas"| Orbita
  Prof -->|"Gestiona cursos y califica"| Orbita
  Est -->|"Entrega enlaces y consulta notas"| Orbita
  Aux -->|"Deja feedback en tareas"| Orbita

  Orbita -->|"Valida identidad (OIDC / JWT)"| OIDC
  Orbita -->|"Guarda y abre enlaces DOT/Byte"| DotByte
  Orbita -->|"Enlaza repositorios"| Repos
  Orbita -->|"Envía correos y push"| Push
  Orbita -->|"Consultas IA anonimizadas"| LLM
```
::
