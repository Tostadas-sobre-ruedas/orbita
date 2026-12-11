---
title: '01. C4: Calificaciones'
description: ''
published: true
date: '2026-12-11T00:52:53.035Z'
tags: []
editor: markdown
dateCreated: '2026-12-11T00:52:53.035Z'
---

# 01. C4: Calificaciones

# 01. C4: Calificaciones

Esta página representa la estructura interna del módulo de Calificaciones bajo la arquitectura de monolito modular por capas. Se muestran las responsabilidades de cada capa, sus dependencias y los mecanismos de comunicación con otros módulos.

::block-drawio{height="620"}
```xml
<mxfile host="embed.diagrams.net">
  <diagram name="Page-1" id="0">
    <mxGraphModel dx="982" dy="585" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="850" pageHeight="1100" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-1" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="API REST / Controllers" vertex="1">
          <mxGeometry height="450" width="330" x="30" y="40" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-2" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="Application / Services" vertex="1">
          <mxGeometry height="780" width="430" x="390" y="40" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-3" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="Domain" vertex="1">
          <mxGeometry height="780" width="480" x="850" y="40" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-4" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="Infrastructure / Persistence" vertex="1">
          <mxGeometry height="780" width="400" x="1360" y="40" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-5" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="Otros módulos (contratos públicos)" vertex="1">
          <mxGeometry height="250" width="780" x="30" y="890" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-6" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;CalificacionController&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- calificacionService : CalificacionService&lt;br/&gt;- queryService : LibroNotasQueryService&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ crearBorrador(request) : Response&lt;br/&gt;+ publicar(id) : Response&lt;br/&gt;+ editarNota(id, request) : Response&lt;br/&gt;+ solicitarCambio(request) : Response&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="190" width="280" x="55" y="95" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-7" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;LibroNotasQueryController&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- queryService : LibroNotasQueryService&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ obtenerLibroNotas(filtros) : LibroNotasDTO&lt;br/&gt;+ obtenerAcumulado(cursoId) : AcumuladoDTO&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="125" width="280" x="55" y="330" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-8" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;CalificacionService&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- calificacionRepo : CalificacionRepository&lt;br/&gt;- validator : ProtocoloPCValidator&lt;br/&gt;- stateMachine : MaquinaEstadosCalificacion&lt;br/&gt;- entregaPort : EntregasPublicApi&lt;br/&gt;- academicoPort : AcademicoPublicApi&lt;br/&gt;- outboxRepo : OutboxRepository&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ calificarEntrega(...)&lt;br/&gt;+ publicarNota(...)&lt;br/&gt;+ editarNota(...)&lt;br/&gt;+ solicitarCambio(...)&lt;br/&gt;+ recalcularAcumulados(...)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="250" width="360" x="420" y="100" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-9" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;LibroNotasQueryService&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- readRepo : LibroNotasReadRepository&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ obtenerLibroNotas(filtros) : LibroNotasDTO&lt;br/&gt;+ obtenerAcumulado(cursoId) : AcumuladoDTO&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="130" width="360" x="420" y="390" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-10" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-size:10px;color:#475569;text-align:center&quot;&gt;&amp;lt;&amp;lt;service&amp;gt;&amp;gt;&lt;/div&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;ProtocoloPCValidator&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- validadores : List&amp;lt;ReglaPC&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validar(command) : ResultadoValidacion&lt;br/&gt;+ validarPCxx(contexto) : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="115" width="360" x="420" y="570" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-11" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-size:10px;color:#475569;text-align:center&quot;&gt;&amp;lt;&amp;lt;state machine&amp;gt;&amp;gt;&lt;/div&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;MaquinaEstadosCalificacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- transiciones : Map&amp;lt;Estado, Estado[]&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarTransicion(actual, destino) : void&lt;br/&gt;+ transicionar(calificacion, destino) : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="100" width="360" x="420" y="715" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-12" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;Calificacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- entregaId : UUID&lt;br/&gt;- tareaId : UUID&lt;br/&gt;- estudianteIds : List&amp;lt;UUID&amp;gt;&lt;br/&gt;- porcentaje : Integer&lt;br/&gt;- puntosPonderados : Decimal&lt;br/&gt;- estado : EstadoCalificacion&lt;br/&gt;- feedback : String&lt;br/&gt;- penalizacion : Decimal&lt;br/&gt;- motivoCambio : String&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ publicar()&lt;br/&gt;+ editar(nuevaNota, motivo)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="215" width="280" x="875" y="100" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-13" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;Rubrica&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- tareaId : UUID&lt;br/&gt;- nombre : String&lt;br/&gt;- criterios : List&amp;lt;Criterio&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarIntegridad() : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="150" width="130" x="1180" y="100" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-14" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;PlanPonderacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- programaId : UUID&lt;br/&gt;- cursoId : UUID&lt;br/&gt;- estadoAprobacion : EstadoAprobacion&lt;br/&gt;- elementos : List&amp;lt;ElementoPonderacion&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarPesos() : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="160" width="205" x="875" y="365" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-15" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;ReglaPonderacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- titulo : String&lt;br/&gt;- datoEntrada : String&lt;br/&gt;- condicion : String&lt;br/&gt;- tipoEfecto : TipoEfecto&lt;br/&gt;- deduccion : Decimal&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ aplicar(contexto) : ResultadoRegla&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="160" width="210" x="1100" y="365" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-16" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;SolicitudCambioNota&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- notaSolicitada : Decimal&lt;br/&gt;- valorPropuesto : Decimal&lt;br/&gt;- aprobadorId : UUID&lt;br/&gt;- estado : EstadoSolicitud&lt;br/&gt;- edicionHabilitada : Boolean&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ aprobar()&lt;br/&gt;+ rechazar()&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="155" width="205" x="875" y="570" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-17" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-size:10px;color:#475569;text-align:center&quot;&gt;&amp;lt;&amp;lt;domain service&amp;gt;&amp;gt;&lt;/div&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;CalculadoraPonderada&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;nbsp;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ calcular(plan, componentes) : ResultadoCalculo&lt;br/&gt;+ distribuirPorMayorResto(total, pesos) : List&amp;lt;Puntos&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="155" width="210" x="1100" y="570" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-18" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;dashed=1;strokeColor=#2563eb;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;CalificacionRepository&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;interface&amp;gt;&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ guardar(calificacion)&lt;br/&gt;+ buscarPorId(id)&lt;br/&gt;+ actualizar(calificacion)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="130" width="170" x="1385" y="95" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-19" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;dashed=1;strokeColor=#2563eb;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;LibroNotasReadRepository&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;interface&amp;gt;&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ consultarLibro(filtros) : LibroNotasDTO&lt;br/&gt;+ consultarAcumulado(cursoId) : AcumuladoDTO&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="130" width="170" x="1570" y="95" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-20" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;dashed=1;strokeColor=#2563eb;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;OutboxRepository&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;interface&amp;gt;&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ guardar(evento)&lt;br/&gt;+ obtenerPendientes() : List&amp;lt;OutboxEvent&amp;gt;&lt;br/&gt;+ marcarPublicado(id)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="140" width="170" x="1385" y="285" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-21" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;OutboxEvent&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- tipo : String&lt;br/&gt;- payload : JSON&lt;br/&gt;- creadoEn : DateTime&lt;br/&gt;- publicadoEn : DateTime&lt;br/&gt;- estado : EstadoOutbox&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ marcarPublicado()&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="140" width="170" x="1570" y="285" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-22" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-size:10px;color:#475569;text-align:center&quot;&gt;&amp;lt;&amp;lt;async worker&amp;gt;&amp;gt;&lt;/div&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;OutboxPublisher&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- outboxRepo : OutboxRepository&lt;br/&gt;- notificacionesApi : NotificacionesPublicApi&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ publicarPendientes() : void&lt;br/&gt;+ procesar(evento) : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="145" width="355" x="1385" y="500" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-23" parent="1" style="shape=note;whiteSpace=wrap;html=1;backgroundOutline=1;fillColor=#fff8db;strokeColor=#d6b656;fontSize=11;" value="&lt;b&gt;Transacción de escritura&lt;/b&gt;&lt;br/&gt;Guardar Calificacion + OutboxEvent&lt;br/&gt;en la misma transacción.&lt;br/&gt;&lt;br/&gt;&lt;b&gt;Publicación asíncrona&lt;/b&gt;&lt;br/&gt;El worker reintenta eventos pendientes." vertex="1">
          <mxGeometry height="105" width="355" x="1385" y="685" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-24" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;dashed=1;strokeColor=#2563eb;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;EntregasPublicApi&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;public interface&amp;gt;&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ obtenerEntrega(id) : EntregaDTO&lt;br/&gt;+ obtenerIntegrantes(entregaId) : List&amp;lt;UUID&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="125" width="220" x="55" y="950" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-25" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;dashed=1;strokeColor=#2563eb;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;AcademicoPublicApi&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;public interface&amp;gt;&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ obtenerInscripcion(...)&lt;br/&gt;+ obtenerAsistencia(...)&lt;br/&gt;+ obtenerPlan(...)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="125" width="220" x="300" y="950" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-26" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;dashed=1;strokeColor=#2563eb;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;NotificacionesPublicApi&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;public interface&amp;gt;&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ recibirEventoNotaPublicada(evento)&lt;br/&gt;+ recibirEventoNotaModificada(evento)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="125" width="240" x="545" y="950" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-27" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-6" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-8" value="invoca">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-28" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-7" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-9" value="consulta">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-29" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-10" value="valida">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="800" y="225" />
              <mxPoint x="800" y="627.5" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-30" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-11" value="transición">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="400" y="225" />
              <mxPoint x="400" y="765" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-31" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-18" value="persistencia">
          <mxGeometry relative="1" x="0.1639" as="geometry">
            <Array as="points">
              <mxPoint x="1350" y="330" />
              <mxPoint x="1350" y="160" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-32" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-9" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-19" value="lectura CQRS">
          <mxGeometry relative="1" x="-0.1402" as="geometry">
            <Array as="points">
              <mxPoint x="600" y="550" />
              <mxPoint x="1780" y="550" />
              <mxPoint x="1780" y="160" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-33" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-20" value="guarda evento">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="600" y="355" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-34" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-20" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-21" value="persiste">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-35" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-22" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-20" value="lee pendientes">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-36" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-22" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="hgB2PlNTvTTP3tKmnSA6-26" value="evento asíncrono">
          <mxGeometry relative="1" x="0.215" as="geometry">
            <Array as="points">
              <mxPoint x="1780" y="572.5" />
              <mxPoint x="1780" y="880" />
              <mxPoint x="665" y="880" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-37" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;html=1;dashed=1;endArrow=open;endFill=0;strokeColor=#2563eb;" target="hgB2PlNTvTTP3tKmnSA6-24" value="contrato público">
          <mxGeometry relative="1" x="0.1116" as="geometry">
            <mxPoint as="offset" />
            <Array as="points">
              <mxPoint x="40" y="310" />
              <mxPoint x="40" y="1012.5" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="hgB2PlNTvTTP3tKmnSA6-38" edge="1" parent="1" source="hgB2PlNTvTTP3tKmnSA6-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;html=1;dashed=1;endArrow=open;endFill=0;strokeColor=#2563eb;" target="hgB2PlNTvTTP3tKmnSA6-25" value="contrato público">
          <mxGeometry relative="1" x="0.3498" as="geometry">
            <Array as="points">
              <mxPoint x="840" y="225" />
              <mxPoint x="840" y="860" />
              <mxPoint x="410" y="860" />
            </Array>
          </mxGeometry>
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>

```
::

