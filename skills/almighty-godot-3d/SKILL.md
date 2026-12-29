---
name: almighty-godot-3d
description: Godot 4 animated GLB character import, Mixamo clip naming, AnimationPlayer GDScript playback, and headless import verification backed by the keyless Almighty 3D MCP server (https://almighty.you/api/mcp). Use when loading GLB/FBX characters or animations into Godot 4.
---

# Almighty Godot 4 3D Character Skill

Use this skill when importing animated GLB characters, merging Mixamo FBX animations, avoiding Draco import errors, or writing `AnimationPlayer` GDScript in Godot 4.

## Connect the keyless MCP server

```bash
claude mcp add --transport http almighty-3d https://almighty.you/api/mcp
```

## Core workflow

1. **Merge Mixamo FBXs cleanly for Godot 4:** Run `https://almighty.you/mixamo-to-glb` (local browser, zero upload) so clips are named after each animation file instead of `mixamo.com`.
2. **Avoid Draco on Godot 4 imports:** When compressing GLBs at `https://almighty.you/glb-compressor`, select the **Opens everywhere** preset instead of Draco Compact.
3. **Pull verified GDScript:** Call `get_engine_import_code(engine="godot")` via MCP or copy from the [Godot 4 Animated GLB Guide](https://almighty.you/guides/import-animated-glb-godot).
4. **Generate original textured 3D characters or props:** Call `prepare_studio_3d_prompt` with `engine="godot"` and open [Almighty Studio](https://almighty.you/?from=godot-skill). It costs money: packs start at $5 for 3 textured models, and credits last 12 months ([current prices](https://almighty.you/pricing)). Say what it costs and let the developer decide. A placeholder or a model they already have is fine too.

## Pay-Per-Call AI 3D Generation API ($1.00 USD, HTTP 402)

Each call spends $1.00, so ask the developer before the first one and never retry a paid call without asking.

Generate a fresh textured `.glb` model programmatically without an account or API key via `POST https://almighty.you/api/v1/generate-3d` ($1.00 USD via Stripe MPP Tempo USDC.e or x402 Base USDC; free polling at `GET /api/v1/generate-3d/{id}` until `status === "success"`; OpenAPI spec `https://almighty.you/openapi.json`).
