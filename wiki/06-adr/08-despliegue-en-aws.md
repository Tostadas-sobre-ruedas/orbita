---
title: >-
  08. Desplegar Órbita en AWS utilizando contenedores gestionados y servicios
  administrados
description: ''
published: true
date: '2026-12-10T07:30:00.000Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T04:20:00.000Z'
---

# 08. Desplegar Órbita en AWS utilizando contenedores gestionados y servicios administrados

Fecha: 2026-12-10 · Estado: Aceptado

## Contexto
Órbita requiere soportar picos de tráfico previsibles (como fechas límite de entrega de tareas y publicación de calificaciones) con alta disponibilidad, aislamiento de red para los datos sensibles y costos controlados para un equipo pequeño de desarrollo.
La solución incluye un frontend estático/SPA en Angular, el backend principal en Spring Boot, el servicio de IA en Python, Keycloak para identidad y almacenamiento relacional/vectorial en PostgreSQL.

## Decisión
Usaremos **Amazon Web Services (AWS)** como infraestructura en la nube combinando **S3 + CloudFront** para el frontend estático, contenedores gestionados (**ECS Fargate / EC2 con Docker**) detrás de un **Application Load Balancer (ALB)** para los servicios backend y Keycloak, y **Amazon RDS (PostgreSQL)** en subredes privadas.

## Alternativas consideradas
1. **PaaS simplificados (Render, Railway o Heroku)** — Descartado porque ofrecen menor control sobre la topología de red privada (VPC, subredes públicas/privadas, Security Groups) y resultan más costosos o limitados al combinar múltiples contenedores (Spring Boot, Python AI, Keycloak) junto con extensiones específicas de PostgreSQL (`pgvector`).
2. **Clúster de Kubernetes autogestionado (EKS o K8s sobre VMs)** — Descartado por sobre-ingeniería: la complejidad operativa de administrar nodos, ingress controllers y manifiestos supera la capacidad del equipo para el MVP y consume tiempo valioso de desarrollo funcional.

## Consecuencias
Ventajas:
+ Permite aislar la base de datos RDS y los contenedores backend en subredes privadas, exponiendo únicamente CloudFront y el ALB a internet.
+ Facilita el escalado horizontal de los contenedores en momentos de alta demanda sin administrar servidores físicos.
+ Permite servir la landing SSG y los assets de Angular desde S3 + CloudFront con baja latencia y costo mínimo.
Desventajas:
- Mayor complejidad inicial en la configuración de redes (VPC, permisos IAM, Security Groups y certificados SSL).
- Requiere monitoreo activo de consumo y presupuestos en AWS para evitar costos inesperados en instancias o transferencia de datos.

## Cuando revisar esta decision
→ Revisar esta decisión si el sistema crece a decenas de microservicios independientes que justifiquen la orquestación avanzada de Amazon EKS, o si la organización define una estrategia multi-cloud o on-premise.
