---
title: '01. C1: Contexto'
description: ''
published: true
date: '2026-12-10T15:20:29.737Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T14:51:58.944Z'
---

# 01. C1: Contexto

# 01. C1: Contexto

Vista general del sistema Órbita en su entorno, mostrando los roles de usuarios que interactúan con la plataforma y los sistemas externos conectados.


::block-drawio{height="620" caption="Diagrama C4 Nivel 1 (Contexto) — Plataforma Órbita"}
```xml
<?xml version="1.0" encoding="UTF-8"?>
<mxfile host="app.diagrams.net">
  <diagram name="C1 - Contexto del Sistema" id="shZ_0QAJCZZNI-Zv68Px">
    <mxGraphModel dx="1620" dy="1100" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1620" pageHeight="1020" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />
        <mxCell id="j1NyFW8m8jW-axHvzkuW-3" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EDF2F7;strokeColor=#CBD5E0;fontColor=#1A365D;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=15;fontStyle=0;" value="&lt;b&gt;Diagrama C4 Nivel 1 (Contexto) — Plataforma Órbita&lt;/b&gt;" vertex="1">
          <mxGeometry height="50.4" width="900.85" x="359.58" y="20" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-4" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EBF8FF;strokeColor=#2B6CB0;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Administrador&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Persona]&lt;/i&gt;&lt;br&gt;Gestiona usuarios, roles, programas y auditoría" vertex="1">
          <mxGeometry height="126" width="331.2" x="30" y="105" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-5" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EBF8FF;strokeColor=#2B6CB0;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Profesor (Trainer)&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Persona]&lt;/i&gt;&lt;br&gt;Gestiona cursos, enlaces, rúbricas y notas" vertex="1">
          <mxGeometry height="126" width="331.2" x="430" y="105" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-6" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EBF8FF;strokeColor=#2B6CB0;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Estudiante (Trainee)&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Persona]&lt;/i&gt;&lt;br&gt;Consulta cursos, entrega Dot/Byte/repo y ve notas" vertex="1">
          <mxGeometry height="126" width="331.2" x="850" y="105" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-7" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EBF8FF;strokeColor=#2B6CB0;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Auxiliar / Mentor&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Persona]&lt;/i&gt;&lt;br&gt;Revisa entregas y deja feedback (sin calificar)" vertex="1">
          <mxGeometry height="126" width="331.2" x="1250" y="105" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-8" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Sistema Órbita&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Plataforma LMS / Gestión Académica]&lt;/i&gt;&lt;br&gt;Programas, módulos, cursos, tareas, rúbricas, libro de notas ponderadas, reportes y auditoría.&lt;br&gt;&lt;small&gt;(Solo guarda enlaces a DOT, Byte y repositorios)&lt;/small&gt;" vertex="1">
          <mxGeometry height="182" width="649.15" x="485.42" y="425" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-9" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#4A5568;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Proveedor OIDC&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Cognito / Keycloak]&lt;/i&gt;&lt;br&gt;Autenticación, tokens JWT y recuperación de clave" vertex="1">
          <mxGeometry height="140" width="278.21" x="20" y="810" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-10" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#4A5568;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;DOT y Byte&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Plataformas externas DH]&lt;/i&gt;&lt;br&gt;Alojamiento y vista de documentos y videos" vertex="1">
          <mxGeometry height="140" width="278.21" x="340" y="810" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-11" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#4A5568;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Repositorios de Código&lt;/b&gt;&lt;br&gt;&lt;i&gt;[GitHub / GitLab]&lt;/i&gt;&lt;br&gt;Código fuente entregado por estudiantes" vertex="1">
          <mxGeometry height="140" width="278.21" x="670" y="810" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-12" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#4A5568;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Correo y Push&lt;/b&gt;&lt;br&gt;&lt;i&gt;[AWS SES / FCM]&lt;/i&gt;&lt;br&gt;Envío de correos y notificaciones push" vertex="1">
          <mxGeometry height="140" width="278.21" x="990" y="810" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-13" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#4A5568;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Proveedor LLM Externo&lt;/b&gt;&lt;br&gt;&lt;i&gt;[API IA externa]&lt;/i&gt;&lt;br&gt;Asistencia IA con datos anonimizados" vertex="1">
          <mxGeometry height="140" width="278.21" x="1310" y="810" as="geometry" />
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-14" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-4" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.15;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-8" value="Administra usuarios, roles y programas">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="195.6" y="265" />
              <mxPoint x="582.8" y="265" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-15" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-5" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.38;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-8" value="Gestiona cursos y califica">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="595.6" y="305" />
              <mxPoint x="732.1" y="305" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-16" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-6" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.62;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-8" value="Entrega enlaces y consulta notas">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1015.6" y="345" />
              <mxPoint x="887.9" y="345" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-17" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-7" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.85;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-8" value="Deja feedback en tareas">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1415.6" y="385" />
              <mxPoint x="1037.2" y="385" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-18" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-8" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.12;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-9" value="Valida identidad (OIDC / JWT)">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="563.3" y="640" />
              <mxPoint x="159.1" y="640" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-19" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-8" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.3;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-10" value="Guarda y abre enlaces DOT/Byte">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="680.1" y="670" />
              <mxPoint x="479.1" y="670" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-20" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-8" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-11" value="Enlaza repositorios">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="810" y="700" />
              <mxPoint x="809.1" y="700" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-21" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-8" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.7;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-12" value="Envía correos y push">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="939.8" y="730" />
              <mxPoint x="1129.1" y="730" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="j1NyFW8m8jW-axHvzkuW-22" edge="1" parent="1" source="j1NyFW8m8jW-axHvzkuW-8" style="edgeStyle=orthogonalEdgeStyle;rounded=1;orthogonalLoop=1;jettySize=auto;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=none;startFill=0;dashed=0;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.88;exitY=1;exitDx=0;exitDy=0;entryX=0.5;entryY=0;entryDx=0;entryDy=0;" target="j1NyFW8m8jW-axHvzkuW-13" value="Consultas IA anonimizadas">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1056.6" y="760" />
              <mxPoint x="1449.1" y="760" />
            </Array>
          </mxGeometry>
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
```
::
