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

Power independiente con el estándar de diseño UX/UI **Claro Atlas**. Se apoya en `amx-core-dev-standard` (deseable, no obligatorio): si no está instalado, sugiere instalarlo, pero continúa sin bloquear. Las reglas de frontend del core (recursos 100% locales sin CDN, `package.json` para Jenkins) se aplican junto con este estándar.

## Cuándo se activa (solo bajo demanda)

Aunque el power esté instalado, **NO** aplicar Claro Atlas por defecto. Úsalo únicamente si:

- El usuario lo invoca explícitamente (slash `/01-claro-atlas-contrato` o `#` en el chat), o
- El usuario menciona que quiere **rediseñar** una interfaz o **usar el estándar Claro / Claro Atlas**.

En cualquier otro caso (cambios de front, pantallas existentes, otras tareas) ignorar este power y no proponer rediseños ni cargar el contrato. Al activarse, usar Claro Atlas como base para definir el plan de la pantalla.

## Qué incluye

| Componente | Propósito |
|---|---|
| `steering/01-claro-atlas-contrato.md` | Contrato operativo y normativo para agentes IA (fuente de verdad de diseño). |
| `assets/claro-atlas.html` | Maqueta viva y fuente canónica de componentes HTML/CSS. |
| `assets/color-icons/`, `assets/font-icons/`, `assets/fonts/` | Assets locales (íconos y fuentes). |
| `mcp.json` | MCP mínimo (sin servidores). |
| `install-power.sh` | Instalador local opcional para macOS/Linux (registra el power en `~/.kiro`). |

## Onboarding

1. Una vez activado según la sección anterior, y antes de crear o rediseñar una pantalla, leer `steering/01-claro-atlas-contrato.md` y consultar la sección correspondiente de `assets/claro-atlas.html`.
2. En proyectos de front nuevos, copiar los assets a la carpeta local servida (ej. `public/`) y consumirlos localmente, nunca por CDN.
3. Ante solicitudes fuera del catálogo, aplicar el protocolo de gobernanza del contrato y pedir confirmación al usuario.

## Cuándo cargar cada steering

| Intención del usuario | Carga |
|---|---|
| Invocación explícita (slash/`#`) o petición de rediseñar / usar el estándar Claro | `steering/01-claro-atlas-contrato.md` |

## Metadatos del Power

- **Nombre:** claro-ui-design-2025
- **Ámbito:** interno Canales Digitales AMX
