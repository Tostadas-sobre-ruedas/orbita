---
title: '02. C2: Contenedores'
description: ''
published: true
date: '2026-12-10T15:21:39.726Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T14:53:03.890Z'
---

# 02. C2: Contenedores

# 02. C2: Contenedores

Desglose de las aplicaciones, servicios, bases de datos, bus de eventos, integraciones externas y flujos de comunicación de la plataforma Órbita (monolito modular).

::block-drawio{height="620" caption="Diagrama C4 Nivel 2 (Contenedores) - Órbita (Monolito Modular)"}
```xml
<?xml version="1.0" encoding="UTF-8"?>
<mxfile host="app.diagrams.net">
  <diagram name="C2 - Contenedores" id="NFDtI9IYtLwOT7IRzIQV">
    <mxGraphModel dx="1480" dy="1120" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1480" pageHeight="1040" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />
        <mxCell id="bwk1UYuQw50GLZEynqNo-1" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EDF2F7;strokeColor=#CBD5E0;fontColor=#1A365D;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=15;fontStyle=0;" value="&lt;b&gt;Diagrama C4 Nivel 2 (Contenedores) - Órbita (Monolito Modular)&lt;/b&gt;" vertex="1">
          <mxGeometry height="36" width="760" x="340" y="15" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-2" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EBF8FF;strokeColor=#2B6CB0;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Usuarios de Órbita&lt;/b&gt;&lt;br&gt;Admin, Profesor, Estudiante y Auxiliar" vertex="1">
          <mxGeometry height="56" width="320" x="560" y="68" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-3" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#3182CE;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Cliente Web SPA&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Angular o React + TypeScript]&lt;/i&gt;&lt;br&gt;Rutas por rol, OIDC PKCE, caché, STOMP WebSockets, enlaces DOT/Byte y reportes" vertex="1">
          <mxGeometry height="88" width="340" x="280" y="175" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-4" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#3182CE;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;App Mobile&lt;/b&gt;&lt;br&gt;&lt;i&gt;[PWA + Capacitor]&lt;/i&gt;&lt;br&gt;Tareas, entrega de enlaces Dot/Byte, notas y push (FCM)" vertex="1">
          <mxGeometry height="88" width="340" x="760" y="175" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-5" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Cognito / Keycloak&lt;/b&gt;&lt;br&gt;&lt;i&gt;[OIDC Provider]&lt;/i&gt;&lt;br&gt;Login OIDC y validación JWT" vertex="1">
          <mxGeometry height="78" width="210" x="30" y="365" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-6" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;DOT y Byte (DH)&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Plataformas externas]&lt;/i&gt;&lt;br&gt;Documentos y videos externos" vertex="1">
          <mxGeometry height="78" width="220" x="1220" y="180" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-7" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#F7FAFC;strokeColor=#2B6CB0;fontColor=#1A202C;strokeWidth=2;dashed=1;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="" vertex="1">
          <mxGeometry height="270" width="780" x="300" y="330" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-8" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11.5;fontStyle=0;" value="&lt;b&gt;Órbita Backend - Monolito Modular [Spring Boot]&lt;/b&gt; &lt;i&gt;(API REST /api/v1, seguridad JWT, eventos internos / Kafka, outbox)&lt;/i&gt;" vertex="1">
          <mxGeometry height="34" width="740" x="320" y="342" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-9" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Módulo Académico&lt;/b&gt;&lt;br&gt;Usuarios, multirol, CSV 2 fases, programas, cursos, calendario y auditoría" vertex="1">
          <mxGeometry height="84" width="235" x="325" y="390" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-10" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Módulo Entregas&lt;/b&gt;&lt;br&gt;Tareas, enlaces Dot/Byte/repo, versiones, hora servidor y outbox" vertex="1">
          <mxGeometry height="84" width="235" x="572" y="390" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-11" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Módulo Calificaciones&lt;/b&gt;&lt;br&gt;Rúbricas, notas, cambios post-límite, libro de notas (CQRS) y outbox" vertex="1">
          <mxGeometry height="84" width="235" x="820" y="390" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-12" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Módulo Notificaciones&lt;/b&gt;&lt;br&gt;Alertas in-app (WebSocket/STOMP), preferencias, email (SES) y push (FCM)" vertex="1">
          <mxGeometry height="86" width="520" x="430" y="495" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-13" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#6B46C1;strokeColor=#322659;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;ai-service&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Python Flask / FastAPI]&lt;/i&gt;&lt;br&gt;/intent (clasificación), /similar (código) y /ask (RAG curso)" vertex="1">
          <mxGeometry height="115" width="230" x="1210" y="405" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-14" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#D69E2E;strokeColor=#744210;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Apache Kafka [Event Bus / MSK o Contenedor]&lt;/b&gt;&lt;br&gt;EnrollmentCreated • MaterialPublished • AssignmentPublished • SubmissionCreated • SubmissionGraded • GradesPublished • QuestionRouted" vertex="1">
          <mxGeometry height="68" width="960" x="210" y="670" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-15" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2D3748;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;PostgreSQL (RDS)&lt;/b&gt;&lt;br&gt;Esquemas lógicos por módulo:&lt;br&gt;academic • submission • grading (CQRS) • notification" vertex="1">
          <mxGeometry height="95" width="380" x="60" y="885" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-16" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;AWS SES y FCM&lt;/b&gt;&lt;br&gt;Correo electrónico y Push Mobile" vertex="1">
          <mxGeometry height="95" width="210" x="500" y="885" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-17" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2D3748;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Vector Store [pgvector]&lt;/b&gt;&lt;br&gt;Embeddings del curso para RAG" vertex="1">
          <mxGeometry height="95" width="210" x="770" y="885" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-18" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;LLM Externo&lt;/b&gt;&lt;br&gt;API IA (datos anonimizados)" vertex="1">
          <mxGeometry height="95" width="210" x="1050" y="885" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-19" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-2" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.25;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-3" value="Web HTTPS">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="640" y="148" />
              <mxPoint x="450" y="148" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-20" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-2" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.75;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-4" value="Mobile App">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="800" y="148" />
              <mxPoint x="930" y="148" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-21" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-3" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.22;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-7" value="REST /api/v1 + JWT">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="450" y="295" />
              <mxPoint x="471.6" y="295" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-22" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-4" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.35;exitY=1;exitDx=0;exitDy=0;entryX=0.72;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-7" value="REST /api/v1 + JWT">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="879" y="295" />
              <mxPoint x="861.6" y="295" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-23" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-4" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.5;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-6" value="Abre enlaces">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-24" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-7" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0;exitY=0.3;exitDx=0;exitDy=0;entryX=1;entryY=0.5;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-5" value="Valida JWT">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="270" y="411" />
              <mxPoint x="270" y="404" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-25" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-7" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.5;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-13" value="/intent /similar /ask">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-26" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-7" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#744210;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=block;startFill=1;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.32;exitY=1;exitDx=0;exitDy=0;entryX=0.35;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-14" value="Outbox / Eventos">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="549.6" y="635" />
              <mxPoint x="546" y="635" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-27" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-13" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#744210;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=block;startFill=1;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.92;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-14" value="Consume / Publica">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1325" y="635" />
              <mxPoint x="1093.2" y="635" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-28" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-7" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.12;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-15" value="JPA / Flyway (esquemas)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="393.6" y="810" />
              <mxPoint x="250" y="810" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-29" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-7" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.55;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-16" value="Email / Push">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="729" y="835" />
              <mxPoint x="605" y="835" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-30" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-13" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.25;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-17" value="RAG">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1267.5" y="790" />
              <mxPoint x="875" y="790" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="bwk1UYuQw50GLZEynqNo-31" edge="1" parent="1" source="bwk1UYuQw50GLZEynqNo-13" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.65;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="bwk1UYuQw50GLZEynqNo-18" value="Anonimizado">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1359.5" y="820" />
              <mxPoint x="1155" y="820" />
            </Array>
          </mxGeometry>
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```
::
