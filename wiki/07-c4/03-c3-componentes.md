# 03. C3: Componentes

Desglose interno de los principales contenedores de la plataforma Órbita, detallando sus componentes, responsabilidades y dependencias.

## Contenedores documentados

1. [Backend](03-c3-componentes/01-backend.md): monolito modular en Spring Boot (seguridad OIDC/JWT, módulos Académico, Entregas, Calificaciones y Notificaciones, patrón Outbox hacia Kafka y esquemas en PostgreSQL).
2. [AI Service](03-c3-componentes/02-ai-service.md): microservicio en Python / FastAPI (`/intent`, `/similar`, `/ask`), consumidor de Kafka, pipeline RAG con anonimización, `pgvector` y LLM externo.
3. [Frontend](03-c3-componentes/03-frontend.md): aplicación web SPA en Angular + TypeScript (SSG/CSR, guards e interceptores OIDC/JWT, módulos por dominio, estado reactivo e integraciones con Backend y DOT/Byte).
