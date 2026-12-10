# 02. Pantallas y flujos

## Pantallas

| Pantalla | Rol | Lo esencial |
|----------|-----|-------------|
| | | Qué ve y qué puede hacer; la regla de oro de la pantalla |

## Flujos

1. Paso a paso del flujo principal, con quién hace cada paso.

Si el flujo tiene decisiones, dibújalo:

::block-diagram
```mermaid
flowchart LR
  A["Paso 1, rol"] --> B{"¿Decisión?"}
  B -->|"sí"| C["Paso 2, rol"]
  B -->|"no"| D["Rechazo con la regla explicada"]
```
::

**Flujo a prototipar y probar:** el que más riesgo de usabilidad tiene.
