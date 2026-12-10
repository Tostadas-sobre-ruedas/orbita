# 03. C3: Componentes - Backend

Desglose interno del contenedor **Órbita Backend (Monolito Modular en Spring Boot)**, mostrando sus capas transversales de seguridad y mensajería, los cuatro módulos de negocio y sus integraciones con base de datos, Kafka, Keycloak y servicios externos.

::block-drawio{height="720" caption="Diagrama C4 Nivel 3 (Componentes) — Órbita Backend (Monolito Modular)"}
```xml
<?xml version="1.0" encoding="UTF-8"?>
<mxfile host="app.diagrams.net">
  <diagram name="C3 - Componentes Backend" id="c3-backend-orbita-v1">
    <mxGraphModel dx="1680" dy="1200" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1680" pageHeight="1180" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />

        <!-- Título -->
        <mxCell id="c3-title" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EDF2F7;strokeColor=#CBD5E0;fontColor=#1A365D;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=15;fontStyle=0;" value="&lt;b&gt;Diagrama C4 Nivel 3 (Componentes) — Órbita Backend (Monolito Modular)&lt;/b&gt;" vertex="1">
          <mxGeometry height="38" width="900" x="430" y="15" as="geometry" />
        </mxCell>

        <!-- Clientes externos -->
        <mxCell id="c3-webapp" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#3182CE;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Cliente Web SPA&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Angular + TypeScript]&lt;/i&gt;" vertex="1">
          <mxGeometry height="72" width="260" x="560" y="75" as="geometry" />
        </mxCell>
        <mxCell id="c3-mobileapp" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#3182CE;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;App Mobile&lt;/b&gt;&lt;br&gt;&lt;i&gt;[PWA + Capacitor]&lt;/i&gt;" vertex="1">
          <mxGeometry height="72" width="260" x="980" y="75" as="geometry" />
        </mxCell>

        <!-- Proveedor de identidad externo -->
        <mxCell id="c3-keycloak" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Keycloak&lt;/b&gt;&lt;br&gt;&lt;i&gt;[OIDC Provider]&lt;/i&gt;" vertex="1">
          <mxGeometry height="72" width="210" x="30" y="255" as="geometry" />
        </mxCell>

        <!-- Frontera del Contenedor: Órbita Backend -->
        <mxCell id="c3-backend-box" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#F7FAFC;strokeColor=#2B6CB0;fontColor=#1A202C;strokeWidth=2;dashed=1;align=center;verticalAlign=top;fontSize=12;fontStyle=0;" value="" vertex="1">
          <mxGeometry height="770" width="1340" x="300" y="190" as="geometry" />
        </mxCell>
        <mxCell id="c3-backend-hdr" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Órbita Backend - Monolito Modular&lt;/b&gt; &lt;i&gt;[Container: Spring Boot]&lt;/i&gt;" vertex="1">
          <mxGeometry height="34" width="1300" x="320" y="202" as="geometry" />
        </mxCell>

        <!-- Capa Transversal de Seguridad -->
        <mxCell id="c3-security" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Security &amp; JWT Filter&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: Spring Security]&lt;/i&gt;&lt;br&gt;Valida tokens OIDC y roles RBAC" vertex="1">
          <mxGeometry height="72" width="420" x="690" y="255" as="geometry" />
        </mxCell>

        <!-- MÓDULO ACADÉMICO -->
        <mxCell id="c3-mod-acad" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EFF6FF;strokeColor=#93C5FD;fontColor=#1A365D;strokeWidth=1.5;dashed=0;align=center;verticalAlign=top;fontSize=12;fontStyle=1;" value="Módulo Académico" vertex="1">
          <mxGeometry height="450" width="300" x="320" y="365" as="geometry" />
        </mxCell>
        <mxCell id="c3-acad-ctrl" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;AcademicController&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring REST]&lt;/i&gt;&lt;br&gt;/api/v1/programs, /courses" vertex="1">
          <mxGeometry height="76" width="260" x="340" y="405" as="geometry" />
        </mxCell>
        <mxCell id="c3-acad-svc" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;AcademicService&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Programas, cursos, materiales" vertex="1">
          <mxGeometry height="78" width="260" x="340" y="515" as="geometry" />
        </mxCell>
        <mxCell id="c3-acad-repo" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;AcademicRepository&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring Data JPA]&lt;/i&gt;" vertex="1">
          <mxGeometry height="66" width="260" x="340" y="630" as="geometry" />
        </mxCell>

        <!-- MÓDULO ENTREGAS -->
        <mxCell id="c3-mod-sub" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#F0FDF4;strokeColor=#86EFAC;fontColor=#14532D;strokeWidth=1.5;dashed=0;align=center;verticalAlign=top;fontSize=12;fontStyle=1;" value="Módulo Entregas" vertex="1">
          <mxGeometry height="450" width="300" x="650" y="365" as="geometry" />
        </mxCell>
        <mxCell id="c3-sub-ctrl" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;SubmissionController&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring REST]&lt;/i&gt;&lt;br&gt;/api/v1/assignments, /submissions" vertex="1">
          <mxGeometry height="76" width="260" x="670" y="405" as="geometry" />
        </mxCell>
        <mxCell id="c3-sub-svc" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;SubmissionService &amp; QueryFacade&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Valida links, versiones y hora servidor" vertex="1">
          <mxGeometry height="78" width="260" x="670" y="515" as="geometry" />
        </mxCell>
        <mxCell id="c3-sub-repo" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;SubmissionRepository&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring Data JPA]&lt;/i&gt;" vertex="1">
          <mxGeometry height="66" width="260" x="670" y="630" as="geometry" />
        </mxCell>

        <!-- MÓDULO CALIFICACIONES -->
        <mxCell id="c3-mod-grad" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#FEFCE8;strokeColor=#FDE047;fontColor=#713F12;strokeWidth=1.5;dashed=0;align=center;verticalAlign=top;fontSize=12;fontStyle=1;" value="Módulo Calificaciones" vertex="1">
          <mxGeometry height="450" width="300" x="980" y="365" as="geometry" />
        </mxCell>
        <mxCell id="c3-grad-ctrl" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;GradingController&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring REST]&lt;/i&gt;&lt;br&gt;/api/v1/rubrics, /grades" vertex="1">
          <mxGeometry height="76" width="260" x="1000" y="405" as="geometry" />
        </mxCell>
        <mxCell id="c3-grad-svc" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;GradingService&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Rúbricas, notas y libro de notas" vertex="1">
          <mxGeometry height="78" width="260" x="1000" y="515" as="geometry" />
        </mxCell>
        <mxCell id="c3-grad-repo" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;GradingRepository&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring Data JPA]&lt;/i&gt;" vertex="1">
          <mxGeometry height="66" width="260" x="1000" y="630" as="geometry" />
        </mxCell>

        <!-- MÓDULO NOTIFICACIONES -->
        <mxCell id="c3-mod-notif" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#FAF5FF;strokeColor=#D8B4FE;fontColor=#4C1D95;strokeWidth=1.5;dashed=0;align=center;verticalAlign=top;fontSize=12;fontStyle=1;" value="Módulo Notificaciones" vertex="1">
          <mxGeometry height="450" width="310" x="1310" y="365" as="geometry" />
        </mxCell>
        <mxCell id="c3-notif-ctrl" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;NotificationController&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring REST / STOMP]&lt;/i&gt;&lt;br&gt;Preferencias y alertas WebSocket" vertex="1">
          <mxGeometry height="76" width="270" x="1330" y="405" as="geometry" />
        </mxCell>
        <mxCell id="c3-notif-svc" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;NotificationService&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Orquesta envíos in-app, email y push" vertex="1">
          <mxGeometry height="78" width="270" x="1330" y="515" as="geometry" />
        </mxCell>
        <mxCell id="c3-notif-repo" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;NotificationRepository&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Spring Data JPA]&lt;/i&gt;" vertex="1">
          <mxGeometry height="66" width="270" x="1330" y="630" as="geometry" />
        </mxCell>
        <mxCell id="c3-notif-adapter" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;EmailPushAdapter&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Cliente AWS SDK / FCM" vertex="1">
          <mxGeometry height="72" width="270" x="1330" y="722" as="geometry" />
        </mxCell>

        <!-- Capa Transversal de Mensajería -->
        <mxCell id="c3-outbox" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;OutboxPublisher &amp; EventConsumer&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: Spring Kafka / Scheduler]&lt;/i&gt;&lt;br&gt;Publica Outbox y consume eventos" vertex="1">
          <mxGeometry height="76" width="520" x="620" y="855" as="geometry" />
        </mxCell>

        <!-- Infraestructura y Externos (Salidas) -->
        <mxCell id="c3-db" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2D3748;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;PostgreSQL (RDS)&lt;/b&gt;&lt;br&gt;Esquemas: academic • submission • grading • notification" vertex="1">
          <mxGeometry height="90" width="460" x="340" y="1040" as="geometry" />
        </mxCell>
        <mxCell id="c3-kafka" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#D69E2E;strokeColor=#744210;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Apache Kafka&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Event Bus]&lt;/i&gt;" vertex="1">
          <mxGeometry height="90" width="290" x="880" y="1040" as="geometry" />
        </mxCell>
        <mxCell id="c3-sesfcm" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;AWS SES y FCM&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Notificaciones Externas]&lt;/i&gt;" vertex="1">
          <mxGeometry height="90" width="270" x="1330" y="1040" as="geometry" />
        </mxCell>

        <!-- Conexiones de Entrada -->
        <mxCell id="e-web-sec" edge="1" parent="1" source="c3-webapp" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.28;entryY=0;entryDx=0;entryDy=0;" target="c3-security" value="REST /api/v1 + JWT">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="690" y="170" />
              <mxPoint x="807.6" y="170" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-mob-sec" edge="1" parent="1" source="c3-mobileapp" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.72;entryY=0;entryDx=0;entryDy=0;" target="c3-security" value="REST /api/v1 + JWT">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1110" y="170" />
              <mxPoint x="992.4" y="170" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-sec-kc" edge="1" parent="1" source="c3-security" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0;exitY=0.5;exitDx=0;exitDy=0;entryX=1;entryY=0.5;entryDx=0;entryDy=0;" target="c3-keycloak" value="Verifica firma / JWKS">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>

        <!-- Seguridad a Controladores -->
        <mxCell id="e-sec-acad" edge="1" parent="1" source="c3-security" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.15;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="c3-acad-ctrl" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="753" y="345" />
              <mxPoint x="470" y="345" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-sec-sub" edge="1" parent="1" source="c3-security" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.38;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="c3-sub-ctrl" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="850" y="345" />
              <mxPoint x="800" y="345" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-sec-grad" edge="1" parent="1" source="c3-security" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.62;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="c3-grad-ctrl" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="950" y="345" />
              <mxPoint x="1130" y="345" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-sec-notif" edge="1" parent="1" source="c3-security" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.85;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="c3-notif-ctrl" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1047" y="345" />
              <mxPoint x="1465" y="345" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Flujo interno por módulo -->
        <mxCell id="e-acad-cs" edge="1" parent="1" source="c3-acad-ctrl" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-acad-svc" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-acad-sr" edge="1" parent="1" source="c3-acad-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-acad-repo" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>

        <mxCell id="e-sub-cs" edge="1" parent="1" source="c3-sub-ctrl" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-sub-svc" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-sub-sr" edge="1" parent="1" source="c3-sub-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-sub-repo" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>

        <mxCell id="e-grad-cs" edge="1" parent="1" source="c3-grad-ctrl" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-grad-svc" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-grad-sr" edge="1" parent="1" source="c3-grad-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-grad-repo" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>

        <!-- Consulta entre Calificaciones y Entregas -->
        <mxCell id="e-grad-sub" edge="1" parent="1" source="c3-grad-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#2B6CB0;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A365D;labelBackgroundColor=#FFFFFF;exitX=0;exitY=0.35;exitDx=0;exitDy=0;entryX=1;entryY=0.35;entryDx=0;entryDy=0;" target="c3-sub-svc" value="Consulta estado entrega&lt;br&gt;(Interfaz pública)">
          <mxGeometry relative="1" x="0" y="-18" as="geometry">
            <Array as="points">
              <mxPoint x="965" y="542" />
              <mxPoint x="965" y="492" />
              <mxPoint x="945" y="492" />
              <mxPoint x="945" y="542" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Flujo Notificaciones -->
        <mxCell id="e-notif-cs" edge="1" parent="1" source="c3-notif-ctrl" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-notif-svc" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-notif-sr" edge="1" parent="1" source="c3-notif-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="c3-notif-repo" value="">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-notif-sa" edge="1" parent="1" source="c3-notif-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=1;entryY=0.5;entryDx=0;entryDy=0;" target="c3-notif-adapter" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1612" y="554" />
              <mxPoint x="1612" y="758" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Eventos de dominio hacia Outbox (punteados) -->
        <mxCell id="e-acad-outbox" edge="1" parent="1" source="c3-acad-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#744210;strokeWidth=1.6;endArrow=block;endFill=1;dashed=1;fontSize=10;fontColor=#744210;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.75;exitDx=0;exitDy=0;entryX=0.15;entryY=0;entryDx=0;entryDy=0;" target="c3-outbox" value="Evento dominio">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="625" y="574" />
              <mxPoint x="625" y="775" />
              <mxPoint x="698" y="775" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-sub-outbox" edge="1" parent="1" source="c3-sub-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#744210;strokeWidth=1.6;endArrow=block;endFill=1;dashed=1;fontSize=10;fontColor=#744210;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.75;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="c3-outbox" value="Evento dominio">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="955" y="574" />
              <mxPoint x="955" y="775" />
              <mxPoint x="880" y="775" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-grad-outbox" edge="1" parent="1" source="c3-grad-svc" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#744210;strokeWidth=1.6;endArrow=block;endFill=1;dashed=1;fontSize=10;fontColor=#744210;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.75;exitDx=0;exitDy=0;entryX=0.85;entryY=0;entryDx=0;entryDy=0;" target="c3-outbox" value="Evento dominio">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1285" y="574" />
              <mxPoint x="1285" y="795" />
              <mxPoint x="1062" y="795" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Outbox hacia Kafka y Notificaciones -->
        <mxCell id="e-outbox-kafka" edge="1" parent="1" source="c3-outbox" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#744210;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=block;startFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.75;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="c3-kafka" value="Publica / Consume">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1010" y="990" />
              <mxPoint x="1025" y="990" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-outbox-notif" edge="1" parent="1" source="c3-outbox" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#2B6CB0;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=10;fontColor=#1A365D;labelBackgroundColor=#FFFFFF;exitX=1;exitY=0.5;exitDx=0;exitDy=0;entryX=0;entryY=0.75;entryDx=0;entryDy=0;" target="c3-notif-svc" value="Dispara alerta">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1298" y="893" />
              <mxPoint x="1298" y="574" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Salidas a Base de Datos y Externos -->
        <mxCell id="e-acad-db" edge="1" parent="1" source="c3-acad-repo" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.35;exitY=1;exitDx=0;exitDy=0;entryX=0.18;entryY=0;entryDx=0;entryDy=0;" target="c3-db" value="JDBC (academic.*)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="431" y="970" />
              <mxPoint x="423" y="970" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-sub-db" edge="1" parent="1" source="c3-sub-repo" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.25;exitY=1;exitDx=0;exitDy=0;entryX=0.45;entryY=0;entryDx=0;entryDy=0;" target="c3-db" value="JDBC (submission.*)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="735" y="750" />
              <mxPoint x="547" y="750" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-grad-db" edge="1" parent="1" source="c3-grad-repo" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.72;entryY=0;entryDx=0;entryDy=0;" target="c3-db" value="JDBC (grading.*)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1130" y="750" />
              <mxPoint x="590" y="750" />
              <mxPoint x="590" y="1005" />
              <mxPoint x="671" y="1005" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-notif-db" edge="1" parent="1" source="c3-notif-repo" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.15;exitY=1;exitDx=0;exitDy=0;entryX=0.92;entryY=0;entryDx=0;entryDy=0;" target="c3-db" value="JDBC (notification.*)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1370" y="710" />
              <mxPoint x="1220" y="710" />
              <mxPoint x="1220" y="1015" />
              <mxPoint x="763" y="1015" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-notif-sesfcm" edge="1" parent="1" source="c3-notif-adapter" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="c3-sesfcm" value="HTTPS / API">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```
::
