---
title: >-
  07. Delegar la autenticación y gestión de identidades a Keycloak mediante
  OAuth2 / OIDC
description: ''
published: true
date: '2026-12-10T07:30:00.000Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T04:12:00.000Z'
---

# 07. Delegar la autenticación y gestión de identidades a Keycloak mediante OAuth2 / OIDC

Fecha: 2026-12-10 · Estado: Aceptado

## Contexto
Órbita es una plataforma educativa cerrada donde el acceso requiere autenticación previa y los permisos varían estrictamente según el rol del usuario (**Admin**, **Profesor**, **Auxiliar** o **Estudiante**).
El sistema contará con una aplicación web en Angular y una aplicación móvil híbrida/PWA, además de integrarse con servicios backend en Spring Boot y Python. Se necesita emitir tokens seguros (JWT), evitar el registro abierto al público general y contar con una solución portable tanto en entornos locales de desarrollo como en producción sin acoplarse a un único proveedor comercial.

## Decisión
Usaremos **Keycloak** como proveedor externo de identidad (IdP) mediante los estándares **OAuth2 y OpenID Connect (OIDC)** con flujo *Authorization Code + PKCE* para clientes frontend y validación de **JWT** en el backend.

## Alternativas consideradas
1. **Autenticación propia en Spring Security (usuarios y contraseñas en nuestra BD)** — Descartado porque obliga a desarrollar y mantener desde cero flujos críticos de seguridad (hashing, recuperación de contraseñas, rotación de refresh tokens, bloqueo por fuerza bruta) aumentando el riesgo de vulnerabilidades y desviando esfuerzo del dominio académico.
2. **AWS Cognito** — Descartado porque genera dependencia directa del proveedor cloud (*vendor lock-in*), dificulta levantar el entorno completo de pruebas de forma aislada en local con Docker y ofrece menor flexibilidad para personalizar flujos y roles complejos en el MVP.

## Consecuencias
Ventajas:
+ Centraliza la emisión de tokens JWT, sesiones y gestión de roles (*Admin*, *Profesor*, *Auxiliar*, *Estudiante*) tanto para la web en Angular como para la app móvil.
+ Permite levantar exactamente el mismo servidor de identidad en desarrollo local (Docker) y en producción.
+ Deshabilita el auto-registro público de forma nativa, cumpliendo el requisito de plataforma cerrada.
Desventajas:
- Requiere desplegar, configurar y mantener una instancia adicional (contenedor de Keycloak y su esquema/base de datos) en la infraestructura.
- Añade una curva inicial de configuración de *realms*, *clients*, CORS y mapeo de roles hacia Spring Security.

## Cuando revisar esta decision
→ Revisar esta decisión si la organización adopta un directorio corporativo centralizado distinto (como Okta, Azure AD / Entra ID o Google Workspace SSO) al que Órbita deba federarse o migrar por política empresarial.
