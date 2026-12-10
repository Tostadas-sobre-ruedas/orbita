---
title: '05. C3: Componentes - Frontend'
description: ''
published: true
date: '2026-12-10T23:25:11.055Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T23:25:11.055Z'
---

# 05. C3: Componentes - Frontend

# 05. C3: Componentes - Frontend Web SPA

Desglose interno del contenedor **Cliente Web SPA (Angular + TypeScript)**, mostrando la separación entre la landing pública pre-renderizada (SSG) y las vistas privadas (CSR), los guards de rutas e interceptores de seguridad OIDC/JWT, los módulos funcionales por dominio, el manejo de estado reactivo y las integraciones con **Keycloak**, **Órbita Backend** (REST + STOMP WebSockets) y **DOT / Byte**.

::block-drawio{height="700" caption="Diagrama C4 Nivel 3 (Componentes) — Cliente Web SPA (Angular + TypeScript)"}
```xml
<?xml version="1.0" encoding="UTF-8"?>
<mxfile host="app.diagrams.net">
  <diagram name="C3 - Componentes Frontend Angular" id="c3-frontend-orbita-v1">
    <mxGraphModel dx="1600" dy="1140" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1600" pageHeight="1120" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />

        <!-- Título -->
        <mxCell id="fe-title" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EDF2F7;strokeColor=#CBD5E0;fontColor=#1A365D;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=15;fontStyle=0;" value="&lt;b&gt;Diagrama C4 Nivel 3 (Componentes) — Cliente Web SPA (Angular + TypeScript)&lt;/b&gt;" vertex="1">
          <mxGeometry height="38" width="940" x="330" y="15" as="geometry" />
        </mxCell>

        <!-- Actor Superior -->
        <mxCell id="fe-user" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Usuarios de Órbita (Navegador Web)&lt;/b&gt;&lt;br&gt;&lt;i&gt;Visitantes, Admin, Profesor, Estudiante y Auxiliar&lt;/i&gt;" vertex="1">
          <mxGeometry height="72" width="380" x="610" y="75" as="geometry" />
        </mxCell>

        <!-- Sistemas Externos Laterales -->
        <mxCell id="fe-keycloak" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Keycloak&lt;/b&gt;&lt;br&gt;&lt;i&gt;[OIDC Provider]&lt;/i&gt;&lt;br&gt;Login OAuth2 PKCE y emisión JWT" vertex="1">
          <mxGeometry height="84" width="230" x="20" y="295" as="geometry" />
        </mxCell>
        <mxCell id="fe-dotbyte" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;DOT y Byte (DH)&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Plataformas Externas]&lt;/i&gt;&lt;br&gt;Documentos y videos del bootcamp" vertex="1">
          <mxGeometry height="84" width="230" x="1350" y="455" as="geometry" />
        </mxCell>

        <!-- Frontera del Contenedor: Cliente Web SPA -->
        <mxCell id="fe-box" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EBF8FF;strokeColor=#3182CE;fontColor=#1A202C;strokeWidth=2;dashed=1;align=center;verticalAlign=top;fontSize=12;fontStyle=0;" value="" vertex="1">
          <mxGeometry height="730" width="1020" x="290" y="190" as="geometry" />
        </mxCell>
        <mxCell id="fe-hdr" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#3182CE;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Cliente Web SPA&lt;/b&gt; &lt;i&gt;[Container: Angular + TypeScript (SSG / CSR)]&lt;/i&gt;" vertex="1">
          <mxGeometry height="34" width="980" x="310" y="202" as="geometry" />
        </mxCell>

        <!-- Capa 1: Enrutamiento, Seguridad y Landing SSG -->
        <mxCell id="fe-landing" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Public Landing &amp; Demo Feature&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: Angular SSG]&lt;/i&gt;&lt;br&gt;Landing estática pre-renderizada y vista demo" vertex="1">
          <mxGeometry height="80" width="320" x="320" y="260" as="geometry" />
        </mxCell>
        <mxCell id="fe-router" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;App Router &amp; Role Guards&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: Angular Router / CSR]&lt;/i&gt;&lt;br&gt;Lazy loading y control de acceso por rol RBAC" vertex="1">
          <mxGeometry height="80" width="340" x="670" y="260" as="geometry" />
        </mxCell>
        <mxCell id="fe-oidc" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;OIDC Auth Service&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: angular-oauth2-oidc]&lt;/i&gt;&lt;br&gt;Flujo PKCE, manejo de sesión y refresh token" vertex="1">
          <mxGeometry height="80" width="240" x="1040" y="260" as="geometry" />
        </mxCell>

        <!-- Capa 2: Módulos Funcionales (Lazy Loaded Features) -->
        <mxCell id="fe-features-grp" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#FFFFFF;strokeColor=#90CDF4;fontColor=#1A365D;strokeWidth=1.5;dashed=0;align=center;verticalAlign=top;fontSize=11.5;fontStyle=1;" value="Módulos Funcionales Privados (CSR — Lazy Loaded)" vertex="1">
          <mxGeometry height="150" width="960" x="320" y="385" as="geometry" />
        </mxCell>
        <mxCell id="fe-feat-acad" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Academic Feature&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Smart/Dumb Components]&lt;/i&gt;&lt;br&gt;Programas, cursos, módulos y enlaces DOT/Byte" vertex="1">
          <mxGeometry height="86" width="285" x="340" y="425" as="geometry" />
        </mxCell>
        <mxCell id="fe-feat-sub" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Submission Feature&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Smart/Dumb Components]&lt;/i&gt;&lt;br&gt;Tareas, historial de versiones y envío de links" vertex="1">
          <mxGeometry height="86" width="285" x="657" y="425" as="geometry" />
        </mxCell>
        <mxCell id="fe-feat-grad" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Grading &amp; Reports Feature&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Smart/Dumb Components]&lt;/i&gt;&lt;br&gt;Rúbricas, calificación y libro de notas" vertex="1">
          <mxGeometry height="86" width="285" x="975" y="425" as="geometry" />
        </mxCell>

        <!-- Capa 3: Estado Global y Notificaciones In-App -->
        <mxCell id="fe-store" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;State Store &amp; Client Cache&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: Angular Signals / RxJS]&lt;/i&gt;&lt;br&gt;Estado de usuario activo, curso seleccionado y alertas" vertex="1">
          <mxGeometry height="78" width="440" x="340" y="580" as="geometry" />
        </mxCell>
        <mxCell id="fe-notif-ui" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Notification Center &amp; Preferences&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Bandeja in-app y configuración de canales" vertex="1">
          <mxGeometry height="78" width="420" x="840" y="580" as="geometry" />
        </mxCell>

        <!-- Capa 4: Capa de Comunicación / Infraestructura Frontend -->
        <mxCell id="fe-http" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;HTTP Client &amp; JWT Interceptor&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: Angular HttpClient]&lt;/i&gt;&lt;br&gt;Inyecta Bearer JWT, maneja errores y tipado REST" vertex="1">
          <mxGeometry height="82" width="440" x="340" y="715" as="geometry" />
        </mxCell>
        <mxCell id="fe-ws" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;STOMP WebSocket Client&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: @stomp/rx-stomp]&lt;/i&gt;&lt;br&gt;Suscripción en tiempo real a eventos de notificación" vertex="1">
          <mxGeometry height="82" width="420" x="840" y="715" as="geometry" />
        </mxCell>

        <!-- Contenedor Destino Inferior -->
        <mxCell id="fe-backend" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Órbita Backend - Monolito Modular&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Container: Spring Boot — API REST /api/v1 y Broker STOMP]&lt;/i&gt;" vertex="1">
          <mxGeometry height="86" width="660" x="470" y="995" as="geometry" />
        </mxCell>

        <!-- Conexiones Usuario -> Frontend -->
        <mxCell id="e-usr-land" edge="1" parent="1" source="fe-user" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.25;exitY=1;entryX=0.5;entryY=0;" target="fe-landing" value="HTTPS (Público SSG)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="705" y="165" />
              <mxPoint x="480" y="165" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-usr-rout" edge="1" parent="1" source="fe-user" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.75;exitY=1;entryX=0.5;entryY=0;" target="fe-router" value="HTTPS (App Privada CSR)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="895" y="165" />
              <mxPoint x="840" y="165" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Seguridad y Keycloak -->
        <mxCell id="e-rout-oidc" edge="1" parent="1" source="fe-router" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.5;entryX=0;entryY=0.5;" target="fe-oidc" value="Verifica sesión">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-oidc-kc" edge="1" parent="1" source="fe-oidc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=block;startFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=1;entryY=0.5;" target="fe-keycloak" value="OAuth2 / OIDC PKCE">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1160" y="362" />
              <mxPoint x="265" y="362" />
              <mxPoint x="265" y="337" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Router hacia Features -->
        <mxCell id="e-rout-acad" edge="1" parent="1" source="fe-router" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.2;exitY=1;entryX=0.5;entryY=0;" target="fe-feat-acad" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="738" y="372" />
              <mxPoint x="482" y="372" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-rout-sub" edge="1" parent="1" source="fe-router" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="fe-feat-sub" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="840" y="372" />
              <mxPoint x="800" y="372" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-rout-grad" edge="1" parent="1" source="fe-router" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.8;exitY=1;entryX=0.5;entryY=0;" target="fe-feat-grad" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="942" y="372" />
              <mxPoint x="1117" y="372" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Enlace externo a DOT y Byte -->
        <mxCell id="e-acad-dot" edge="1" parent="1" source="fe-feat-acad" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;dashed=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0;entryY=0.5;" target="fe-dotbyte" value="Abre enlaces externos">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="482" y="555" />
              <mxPoint x="1325" y="555" />
              <mxPoint x="1325" y="497" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Features -> Store / HTTP Client -->
        <mxCell id="e-feat-store" edge="1" parent="1" source="fe-features-grp" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.25;exitY=1;entryX=0.5;entryY=0;" target="fe-store" value="Lee / actualiza estado">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-store-http" edge="1" parent="1" source="fe-store" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="fe-http" value="Invoca endpoints">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-oidc-http" edge="1" parent="1" source="fe-oidc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#2B6CB0;strokeWidth=1.5;endArrow=block;endFill=1;dashed=1;fontSize=9.5;fontColor=#1A365D;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.8;entryX=0;entryY=0.5;" target="fe-http" value="Provee JWT">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1295" y="324" />
              <mxPoint x="1295" y="685" />
              <mxPoint x="315" y="685" />
              <mxPoint x="315" y="756" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Notificaciones y WebSocket -->
        <mxCell id="e-ws-notif" edge="1" parent="1" source="fe-ws" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=0;entryX=0.5;entryY=1;" target="fe-notif-ui" value="Emite alertas en vivo">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-notif-store" edge="1" parent="1" source="fe-notif-ui" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0;exitY=0.5;entryX=1;entryY=0.5;" target="fe-store" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>

        <!-- Salidas hacia Órbita Backend -->
        <mxCell id="e-http-back" edge="1" parent="1" source="fe-http" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.25;entryY=0;" target="fe-backend" value="REST /api/v1 + JWT">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="560" y="950" />
              <mxPoint x="635" y="950" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-ws-back" edge="1" parent="1" source="fe-ws" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=block;startFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.75;entryY=0;" target="fe-backend" value="WebSocket / STOMP">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1050" y="950" />
              <mxPoint x="965" y="950" />
            </Array>
          </mxGeometry>
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
