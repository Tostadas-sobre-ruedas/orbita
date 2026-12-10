---
title: '02. C2: Contenedores'
description: ''
published: true
date: '2026-12-10T14:53:03.890Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T14:53:03.890Z'
---

# 02. C2: Contenedores

# 02. C2: Contenedores

Desglose de las aplicaciones, servicios, bases de datos, bus de eventos, integraciones externas y flujos de comunicación de la plataforma Órbita (monolito modular).

::block-diagram{caption="Diagrama C4 Nivel 2 (Contenedores) - Órbita (Monolito Modular)"}
```mermaid
flowchart TB
  Users["Usuarios de Órbita<br/>Admin, Profesor, Estudiante y Auxiliar"]

  WebSPA["Cliente Web SPA<br/>[Angular o React + TypeScript]<br/>Rutas por rol, OIDC PKCE, caché, STOMP WebSockets, enlaces DOT/Byte y reportes"]
  MobileApp["App Mobile<br/>[PWA + Capacitor]<br/>Tareas, entrega de enlaces Dot/Byte, notas y push (FCM)"]
  DotByte["DOT y Byte (DH)<br/>[Plataformas externas]<br/>Documentos y videos externos"]

  OIDC["Cognito / Keycloak<br/>[OIDC Provider]<br/>Login OIDC y validación JWT"]

  subgraph Monolito["Órbita Backend - Monolito Modular [Spring Boot] (API REST /api/v1, seguridad JWT, eventos internos / Kafka, outbox)"]
    ModAcademico["Módulo Académico<br/>Usuarios, multirol, CSV 2 fases, programas, cursos, calendario y auditoría"]
    ModEntregas["Módulo Entregas<br/>Tareas, enlaces Dot/Byte/repo, versiones, hora servidor y outbox"]
    ModCalif["Módulo Calificaciones<br/>Rúbricas, notas, cambios post-límite, libro de notas (CQRS) y outbox"]
    ModNotif["Módulo Notificaciones<br/>Alertas in-app (WebSocket/STOMP), preferencias, email (SES) y push (FCM)"]
  end

  AIService["ai-service<br/>[Python Flask / FastAPI]<br/>/intent (clasificación), /similar (código) y /ask (RAG curso)"]

  Kafka["Apache Kafka [Event Bus / MSK o Contenedor]<br/>EnrollmentCreated • MaterialPublished • AssignmentPublished • SubmissionCreated • SubmissionGraded • GradesPublished • QuestionRouted"]

  Postgres["PostgreSQL (RDS)<br/>Esquemas lógicos por módulo:<br/>academic • submission • grading (CQRS) • notification"]
  SesFcm["AWS SES y FCM<br/>Correo electrónico y Push Mobile"]
  VectorStore["Vector Store [pgvector]<br/>Embeddings del curso para RAG"]
  LLM["LLM Externo<br/>API IA (datos anonimizados)"]

  Users -->|"Web HTTPS"| WebSPA
  Users -->|"Mobile App"| MobileApp

  WebSPA -->|"REST /api/v1 + JWT"| Monolito
  MobileApp -->|"REST /api/v1 + JWT"| Monolito
  MobileApp -.->|"Abre enlaces"| DotByte

  Monolito -->|"Valida JWT"| OIDC
  Monolito -->|"REST /api/v1 + JWT"| AIService
  Monolito <-->|"Outbox / Eventos"| Kafka
  AIService <-->|"Consume / Publica"| Kafka
  Monolito -->|"JPA / Flyway (esquemas)"| Postgres
  Monolito -->|"Email / Push"| SesFcm

  AIService -->|"RAG"| VectorStore
  AIService -->|"Anonimizado"| LLM
```
::
