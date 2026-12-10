---
title: '04 C3: Componentes AI Service'
description: ''
published: true
date: '2026-12-10T23:26:02.806Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T21:32:30.151Z'
---

# 04 C3: Componentes AI Service

---
title: 04. c3: Componentes AI Service
description: ''
published: true
date: '2026-12-10T21:32:30.151Z'
tags: []
editor: markdown
dateCreated: '2026-12-10T21:32:30.151Z'
---

# 04-c3-componentes-ai-service

# 04. C3: Componentes - AI Service

Desglose interno del contenedor **AI Service (Microservicio en Python / FastAPI)**, mostrando sus endpoints HTTP (`/intent`, `/similar`, `/ask`), el consumidor asíncrono de eventos desde Kafka, el pipeline RAG con guardrails de anonimización, la generación de embeddings contra **pgvector** y la integración con el **LLM Externo**.

::block-drawio{height="680" caption="Diagrama C4 Nivel 3 (Componentes) — Órbita AI Service (Python / FastAPI)"}
```xml
<?xml version="1.0" encoding="UTF-8"?>
<mxfile host="app.diagrams.net">
  <diagram name="C3 - Componentes AI Service" id="c3-aiservice-orbita-v1">
    <mxGraphModel dx="1480" dy="1060" grid="1" gridSize="10" guides="1" tooltips="1" connect="1" arrows="1" fold="1" page="1" pageScale="1" pageWidth="1480" pageHeight="1040" math="0" shadow="0">
      <root>
        <mxCell id="0" />
        <mxCell id="1" parent="0" />

        <!-- Título -->
        <mxCell id="ai-title" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#EDF2F7;strokeColor=#CBD5E0;fontColor=#1A365D;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=15;fontStyle=0;" value="&lt;b&gt;Diagrama C4 Nivel 3 (Componentes) — AI Service (Python / FastAPI)&lt;/b&gt;" vertex="1">
          <mxGeometry height="38" width="860" x="310" y="15" as="geometry" />
        </mxCell>

        <!-- Contenedores y Sistemas Externos (Contexto Nivel 2) -->
        <mxCell id="ai-backend" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2B6CB0;strokeColor=#1A365D;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Órbita Backend&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Container: Spring Boot]&lt;/i&gt;" vertex="1">
          <mxGeometry height="74" width="270" x="310" y="75" as="geometry" />
        </mxCell>
        <mxCell id="ai-kafka-top" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#D69E2E;strokeColor=#744210;fontColor=#1A202C;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;Apache Kafka&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Event Bus]&lt;/i&gt;" vertex="1">
          <mxGeometry height="74" width="270" x="900" y="75" as="geometry" />
        </mxCell>

        <!-- Frontera del Contenedor: ai-service -->
        <mxCell id="ai-box" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#FAF5FF;strokeColor=#805AD5;fontColor=#1A202C;strokeWidth=2;dashed=1;align=center;verticalAlign=top;fontSize=12;fontStyle=0;" value="" vertex="1">
          <mxGeometry height="640" width="1240" x="120" y="195" as="geometry" />
        </mxCell>
        <mxCell id="ai-hdr" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#6B46C1;strokeColor=#44337A;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=12;fontStyle=0;" value="&lt;b&gt;ai-service&lt;/b&gt; &lt;i&gt;[Container: Python / FastAPI]&lt;/i&gt;" vertex="1">
          <mxGeometry height="34" width="1200" x="140" y="207" as="geometry" />
        </mxCell>

        <!-- Capa 1: Entrada (API Router y Consumidor Kafka) -->
        <mxCell id="ai-router" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#553C9A;strokeColor=#322659;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;FastAPI Router &amp; Auth Middleware&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: FastAPI / Pydantic]&lt;/i&gt;&lt;br&gt;Endpoints /intent, /similar, /ask y validación API Key" vertex="1">
          <mxGeometry height="82" width="440" x="225" y="265" as="geometry" />
        </mxCell>
        <mxCell id="ai-consumer" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#553C9A;strokeColor=#322659;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Kafka Event Worker&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: aiokafka]&lt;/i&gt;&lt;br&gt;Consume MaterialPublished y publica QuestionRouted" vertex="1">
          <mxGeometry height="82" width="440" x="815" y="265" as="geometry" />
        </mxCell>

        <!-- Capa 2: Servicios de Dominio de IA -->
        <mxCell id="ai-intent" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Intent &amp; Similarity Analyzer&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Clasificación de intención y similitud semántica de código" vertex="1">
          <mxGeometry height="84" width="330" x="150" y="405" as="geometry" />
        </mxCell>
        <mxCell id="ai-rag" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;RAG Orchestrator &amp; Prompt Builder&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: LangChain / Custom]&lt;/i&gt;&lt;br&gt;Recupera contexto del curso y arma prompts pedagógicos" vertex="1">
          <mxGeometry height="84" width="360" x="530" y="405" as="geometry" />
        </mxCell>
        <mxCell id="ai-ingestion" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Document Ingestion &amp; Chunker&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Fragmenta materiales del curso para indexación vectorial" vertex="1">
          <mxGeometry height="84" width="360" x="940" y="405" as="geometry" />
        </mxCell>

        <!-- Capa 3: Privacidad / Guardrails -->
        <mxCell id="ai-guardrails" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#805AD5;strokeColor=#44337A;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;PII Anonymizer &amp; Guardrails&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component]&lt;/i&gt;&lt;br&gt;Enmascara nombres, correos e IDs antes de enviar contexto fuera" vertex="1">
          <mxGeometry height="74" width="460" x="280" y="545" as="geometry" />
        </mxCell>

        <!-- Capa 4: Adaptadores de Salida -->
        <mxCell id="ai-llm-client" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;LLM Gateway Client&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: httpx / SDK]&lt;/i&gt;&lt;br&gt;Maneja timeouts, retries y fallback del proveedor IA" vertex="1">
          <mxGeometry height="78" width="360" x="330" y="675" as="geometry" />
        </mxCell>
        <mxCell id="ai-vec-repo" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2C7A7B;strokeColor=#1D4044;fontColor=#FFFFFF;strokeWidth=1.8;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Embedding &amp; Vector Repository&lt;/b&gt;&lt;br&gt;&lt;i&gt;[Component: SQLAlchemy + pgvector]&lt;/i&gt;&lt;br&gt;Genera embeddings y ejecuta búsqueda por similitud coseno" vertex="1">
          <mxGeometry height="78" width="420" x="830" y="675" as="geometry" />
        </mxCell>

        <!-- Sistemas y Almacenes Externos (Salidas) -->
        <mxCell id="ai-llm-ext" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#718096;strokeColor=#2D3748;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;LLM Externo&lt;/b&gt;&lt;br&gt;&lt;i&gt;[API IA — Datos anonimizados]&lt;/i&gt;" vertex="1">
          <mxGeometry height="84" width="340" x="340" y="905" as="geometry" />
        </mxCell>
        <mxCell id="ai-pgvector" parent="1" style="rounded=1;whiteSpace=wrap;html=1;fillColor=#2D3748;strokeColor=#1A202C;fontColor=#FFFFFF;strokeWidth=2;dashed=0;align=center;verticalAlign=middle;fontSize=11;fontStyle=0;" value="&lt;b&gt;Vector Store [pgvector]&lt;/b&gt;&lt;br&gt;Embeddings e índices HNSW del curso" vertex="1">
          <mxGeometry height="84" width="380" x="850" y="905" as="geometry" />
        </mxCell>

        <!-- Conexiones Externas de Entrada -->
        <mxCell id="e-back-router" edge="1" parent="1" source="ai-backend" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="ai-router" value="REST JSON / HTTPS">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-kafka-worker" edge="1" parent="1" source="ai-kafka-top" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#744210;strokeWidth=1.8;endArrow=block;endFill=1;startArrow=block;startFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="ai-consumer" value="Consume / Publica eventos">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>

        <!-- Conexiones Internas -->
        <mxCell id="e-rout-int" edge="1" parent="1" source="ai-router" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.25;exitY=1;entryX=0.5;entryY=0;" target="ai-intent" value="/intent, /similar">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="335" y="372" />
              <mxPoint x="315" y="372" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-rout-rag" edge="1" parent="1" source="ai-router" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.75;exitY=1;entryX=0.35;entryY=0;" target="ai-rag" value="/ask">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="555" y="372" />
              <mxPoint x="656" y="372" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-cons-rag" edge="1" parent="1" source="ai-consumer" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.25;exitY=1;entryX=0.75;entryY=0;" target="ai-rag" value="Enruta consulta">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="925" y="372" />
              <mxPoint x="800" y="372" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-cons-ing" edge="1" parent="1" source="ai-consumer" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.75;exitY=1;entryX=0.5;entryY=0;" target="ai-ingestion" value="Indexa material">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1145" y="372" />
              <mxPoint x="1120" y="372" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Servicios hacia Guardrails y Vector Repo -->
        <mxCell id="e-int-guard" edge="1" parent="1" source="ai-intent" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.5;exitY=1;entryX=0.2;entryY=0;" target="ai-guardrails" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="315" y="515" />
              <mxPoint x="372" y="515" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-rag-guard" edge="1" parent="1" source="ai-rag" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;exitX=0.35;exitY=1;entryX=0.8;entryY=0;" target="ai-guardrails" value="">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="656" y="515" />
              <mxPoint x="648" y="515" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-rag-vec" edge="1" parent="1" source="ai-rag" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.75;exitY=1;entryX=0.28;entryY=0;" target="ai-vec-repo" value="Busca top-k chunks">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="800" y="580" />
              <mxPoint x="948" y="580" />
            </Array>
          </mxGeometry>
        </mxCell>
        <mxCell id="e-ing-vec" edge="1" parent="1" source="ai-ingestion" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.72;entryY=0;" target="ai-vec-repo" value="Guarda vectores">
          <mxGeometry relative="1" as="geometry">
            <Array as="points">
              <mxPoint x="1120" y="580" />
              <mxPoint x="1132" y="580" />
            </Array>
          </mxGeometry>
        </mxCell>

        <!-- Guardrails hacia LLM Client -->
        <mxCell id="e-guard-llm" edge="1" parent="1" source="ai-guardrails" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#553C9A;strokeWidth=1.6;endArrow=block;endFill=1;fontSize=9.5;fontColor=#44337A;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="ai-llm-client" value="Prompt sanitizado">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>

        <!-- Salidas a Externos -->
        <mxCell id="e-llm-ext" edge="1" parent="1" source="ai-llm-client" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="ai-llm-ext" value="HTTPS / API (Anonimizado)">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
        <mxCell id="e-vec-pg" edge="1" parent="1" source="ai-vec-repo" style="edgeStyle=orthogonalEdgeStyle;rounded=1;html=1;strokeColor=#4A5568;strokeWidth=1.8;endArrow=block;endFill=1;fontSize=10;fontColor=#1A202C;labelBackgroundColor=#FFFFFF;exitX=0.5;exitY=1;entryX=0.5;entryY=0;" target="ai-pgvector" value="SQL / pgvector">
          <mxGeometry relative="1" as="geometry" />
        </mxCell>
      </root>
    </mxGraphModel>
  </diagram>
</mxfile>
