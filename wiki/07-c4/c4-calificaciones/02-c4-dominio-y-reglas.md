---
title: '02. C4: Dominio y Reglas'
description: ''
published: true
date: '2026-12-11T00:56:18.258Z'
tags: []
editor: markdown
dateCreated: '2026-12-11T00:56:18.258Z'
---

# 02. C4: Dominio y Reglas

# 02. C4: Dominio y Reglas de Calificación

Esta página profundiza en el modelo de dominio del módulo de Calificaciones. Presenta las entidades, sus relaciones, los comportamientos principales y las reglas que garantizan la consistencia de las evaluaciones.

::block-drawio{height="620"}
```xml
<mxfile host="embed.diagrams.net">
  <diagram name="Page-1" id="0">
    <mxGraphModel dx="982" dy="585" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="850" pageHeight="1100" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-1" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="Dominio de Calificaciones" vertex="1">
          <mxGeometry height="1040" width="1120" x="30" y="30" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-2" parent="jX_ylSDHXNRdHPFEOr1X-1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;ReglaPonderacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- titulo : String&lt;br/&gt;- datoEntrada : String&lt;br/&gt;- condicion : String&lt;br/&gt;- tipoEfecto : TipoEfecto&lt;br/&gt;- deduccion : Decimal&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ evaluar(contexto) : ResultadoRegla&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="180" width="280" x="400" y="390" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-3" parent="jX_ylSDHXNRdHPFEOr1X-1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;CalculadoraPonderada&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;nbsp;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ calcular(componentes, plan) : ResultadoCalculo&lt;br/&gt;+ distribuirMayorResto(total, pesos) : List&amp;lt;Puntos&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="145" width="270" x="750" y="390" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-4" parent="jX_ylSDHXNRdHPFEOr1X-1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;EventoDominio&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- tipo : String&lt;br/&gt;- agregadoId : UUID&lt;br/&gt;- payload : JSON&lt;br/&gt;- ocurridoEn : DateTime&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ crear()&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="155" width="270" x="720" y="595" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-5" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="Rúbricas" vertex="1">
          <mxGeometry height="340" width="570" x="1180" y="30" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-6" parent="1" style="swimlane;html=1;startSize=30;rounded=0;horizontal=1;fillColor=#f8fafc;swimlaneFillColor=#f8fafc;strokeColor=#94a3b8;fontStyle=1;fontSize=14;collapsible=0;" value="Estados, auditoría y reglas" vertex="1">
          <mxGeometry height="670" width="570" x="1180" y="400" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-7" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;Calificacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- entregaId : UUID&lt;br/&gt;- tareaId : UUID&lt;br/&gt;- cursoId : UUID&lt;br/&gt;- programaId : UUID&lt;br/&gt;- estudianteIds : List&amp;lt;UUID&amp;gt;&lt;br/&gt;- porcentaje : Integer&lt;br/&gt;- puntosPonderados : Decimal&lt;br/&gt;- feedback : String&lt;br/&gt;- penalizacion : Decimal&lt;br/&gt;- estado : EstadoCalificacion&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ publicar()&lt;br/&gt;+ modificar(nota, motivo)&lt;br/&gt;+ aplicarFeedback(texto)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="255" width="300" x="70" y="100" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-8" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;PlanPonderacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- cursoId : UUID&lt;br/&gt;- programaId : UUID&lt;br/&gt;- estado : EstadoAprobacion&lt;br/&gt;- elementos : List&amp;lt;ElementoPonderacion&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarPesos() : void&lt;br/&gt;+ activar() : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="190" width="280" x="430" y="100" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-9" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;ElementoPonderacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- tipo : TipoElemento&lt;br/&gt;- referenciaId : UUID&lt;br/&gt;- peso : Integer&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarPeso() : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="135" width="270" x="770" y="100" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-10" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;SolicitudCambioNota&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- calificacionId : UUID&lt;br/&gt;- notaSolicitada : Decimal&lt;br/&gt;- valorPropuesto : Decimal&lt;br/&gt;- aprobadorId : UUID&lt;br/&gt;- estado : EstadoSolicitud&lt;br/&gt;- edicionHabilitada : Boolean&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ aprobar(aprobadorId)&lt;br/&gt;+ rechazar(motivo)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="210" width="300" x="70" y="660" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-11" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;RegistroAuditoria&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- entidadId : UUID&lt;br/&gt;- tipoCambio : String&lt;br/&gt;- valorAnterior : JSON&lt;br/&gt;- valorNuevo : JSON&lt;br/&gt;- motivo : String&lt;br/&gt;- actorId : UUID&lt;br/&gt;- fecha : DateTime&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ registrarCambio()&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="190" width="280" x="430" y="660" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-12" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;Rubrica&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- tareaId : UUID&lt;br/&gt;- nombre : String&lt;br/&gt;- criterios : List&amp;lt;Criterio&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarIntegridad() : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="150" width="230" x="1210" y="90" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-13" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;Criterio&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- id : UUID&lt;br/&gt;- nombre : String&lt;br/&gt;- peso : Integer&lt;br/&gt;- niveles : List&amp;lt;Nivel&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarPeso() : void&lt;br/&gt;+ validarNiveles() : void&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="155" width="230" x="1480" y="80" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-14" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;Nivel&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- numero : Integer&lt;br/&gt;- nombre : String&lt;br/&gt;- descripcion : String&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;&amp;nbsp;&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="100" width="230" x="1480" y="255" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-15" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-size:10px;color:#475569;text-align:center&quot;&gt;&amp;lt;&amp;lt;state machine&amp;gt;&amp;gt;&lt;/div&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;MaquinaEstadosCalificacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- transicionesPermitidas : Map&amp;lt;Estado, Estado[]&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validarTransicion(origen, destino)&lt;br/&gt;+ ejecutarTransicion(calificacion, destino)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="165" width="250" x="1210" y="465" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-16" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;fillColor=#f1f5f9;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;EstadoCalificacion&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;SIN_ENTREGA&lt;br/&gt;ENTREGADA&lt;br/&gt;NO_ENTREGADA&lt;br/&gt;BORRADOR&lt;br/&gt;PUBLICADA&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;enumeration&amp;gt;&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="145" width="210" x="1500" y="465" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-17" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-size:10px;color:#475569;text-align:center&quot;&gt;&amp;lt;&amp;lt;validación centralizada&amp;gt;&amp;gt;&lt;/div&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;ProtocoloPCValidator&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;- reglas : List&amp;lt;ReglaPC&amp;gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;+ validar(command) : ResultadoValidacion&lt;br/&gt;+ ejecutarValidaciones(contexto)&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="150" width="250" x="1210" y="690" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-18" parent="1" style="rounded=0;whiteSpace=wrap;html=1;align=center;verticalAlign=middle;spacing=2;strokeColor=#64748b;fillColor=#ffffff;fontSize=12;dashed=1;strokeColor=#2563eb;" value="&lt;table style=&quot;width:100%;border-collapse:collapse;&quot; cellpadding=&quot;4&quot;&gt;&lt;tr&gt;&lt;td style=&quot;border-bottom:1px solid #64748b;background:#eaf2f8;&quot;&gt;&lt;div style=&quot;font-weight:bold;text-align:center&quot;&gt;ReglaPC&lt;/div&gt;&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;text-align:left;font-size:11px;&quot;&gt;&amp;lt;&amp;lt;interface&amp;gt;&amp;gt;&lt;br/&gt;+ validar(contexto) : ResultadoValidacion&lt;br/&gt;&lt;br/&gt;PC-01: porcentajes enteros&lt;br/&gt;PC-02: pesos suman 100&lt;br/&gt;PC-03: rúbrica completa&lt;br/&gt;PC-04: tarea ponderada&lt;br/&gt;PC-05: motivo al editar publicada&lt;br/&gt;PC-06: aprobación si curso inactivo&lt;/td&gt;&lt;/tr&gt;&lt;tr&gt;&lt;td style=&quot;border-top:1px solid #94a3b8;text-align:left;font-size:11px;&quot;&gt;&amp;nbsp;&lt;/td&gt;&lt;/tr&gt;&lt;/table&gt;" vertex="1">
          <mxGeometry height="225" width="220" x="1500" y="665" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-19" parent="1" style="shape=note;whiteSpace=wrap;html=1;backgroundOutline=1;fillColor=#fff8db;strokeColor=#d6b656;fontSize=11;" value="&lt;b&gt;Decisiones de dominio&lt;/b&gt;&lt;br/&gt;• Calificación grupal: los integrantes se obtienen mediante EntregasPublicApi y reciben el mismo resultado.&lt;br/&gt;• Asistencia puede afectar el resultado final del curso/programa, sin modificar la nota individual.&lt;br/&gt;• La edición post-publicación exige motivo y genera auditoría + evento.&lt;br/&gt;• Curso inactivo: la edición queda condicionada a una SolicitudCambioNota aprobada." vertex="1">
          <mxGeometry height="110" width="970" x="70" y="920" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-20" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-9" value="1 contiene 1..*">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-21" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-8" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-2" value="0..* aplica">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-22" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-7" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-12" value="usa">
          <mxGeometry relative="1" x="0.1103" as="geometry">
            <Array as="points">
              <mxPoint x="790" y="340" />
              <mxPoint x="790" y="280" />
              <mxPoint x="1325" y="280" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-23" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-12" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-13" value="1 compuesta por 1..*">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-24" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-13" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-14" value="1 define 1..*">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-25" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-7" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-8" value="se calcula según">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="400" y="180" />
              <mxPoint x="400" y="195" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-26" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-7" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-3" value="calcula">
          <mxGeometry relative="1" x="0.1792" as="geometry">
            <Array as="points">
              <mxPoint x="220" y="380" />
              <mxPoint x="905" y="380" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-27" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-7" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-10" value="0..1 cambio">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-28" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-7" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-11" value="registra cambios">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="400" y="227.5" />
              <mxPoint x="400" y="755" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-29" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-7" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-4" value="emite">
          <mxGeometry relative="1" x="-0.1398" as="geometry">
            <mxPoint as="offset" />
            <Array as="points">
              <mxPoint x="1080" y="310" />
              <mxPoint x="1080" y="702.5" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-30" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-15" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-16" value="gestiona">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="jX_ylSDHXNRdHPFEOr1X-31" edge="1" parent="1" source="jX_ylSDHXNRdHPFEOr1X-17" style="edgeStyle=orthogonalEdgeStyle;rounded=0;orthogonalLoop=1;jettySize=auto;html=1;endArrow=block;endFill=1;strokeColor=#475569;" target="jX_ylSDHXNRdHPFEOr1X-18" value="ejecuta reglas">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>

```
::

