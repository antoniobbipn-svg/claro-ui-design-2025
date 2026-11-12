---
name: claro-ui-design-2025
displayName: Claro UI · Design 2025 (Claro Atlas)
description: Sistema de diseño UX/UI Claro Atlas 2025 para crear o rediseñar pantallas. Empaqueta el contrato normativo para agentes IA (componentes canónicos, tokens, iconografía local, CSS nativo, gobernanza de desviaciones), la maqueta viva claro-atlas.html y los assets locales (fuentes e íconos).
author: Canales Digitales AMX
keywords:
  - claro atlas
  - claro ui
  - diseno ui
  - ux
  - sistema de diseno
  - pantallas
  - componentes
  - iconografia
  - css nativo
  - frontend
---

# Claro UI · Design 2025 (Claro Atlas)

Power independiente con el estándar de diseño UX/UI **Claro Atlas**. Complementa al power core `amx-core-dev-standard` (Regla 15).

## Qué incluye

| Componente | Propósito |
|---|---|
| `steering/01-claro-atlas-contrato.md` | Contrato operativo y normativo para agentes IA (fuente de verdad de diseño). |
| `assets/claro-atlas.html` | Maqueta viva y fuente canónica de componentes HTML/CSS. |
| `assets/color-icons/`, `assets/font-icons/`, `assets/fonts/` | Assets locales (íconos y fuentes). |
| `mcp.json` | MCP mínimo (sin servidores). |

## Onboarding

1. Antes de crear o rediseñar una pantalla, leer `steering/01-claro-atlas-contrato.md` y consultar la sección correspondiente de `assets/claro-atlas.html`.
2. En proyectos de front nuevos, copiar los assets a la carpeta local servida (ej. `public/`) y consumirlos localmente, nunca por CDN.
3. Ante solicitudes fuera del catálogo, aplicar el protocolo de gobernanza del contrato y pedir confirmación al usuario.

## Cuándo cargar cada steering

| Intención del usuario | Carga |
|---|---|
| Crear o rediseñar interfaces/pantallas | `steering/01-claro-atlas-contrato.md` |

## Metadatos del Power

- **Nombre:** claro-ui-design-2025
- **Ámbito:** interno Canales Digitales AMX
