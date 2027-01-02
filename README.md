# Orbit: an animated character for Godot 4

A runnable Godot 4 project with a skinned character and two animation clips, **Idle** and **Wave**, stored in one `orbit.glb`. Open it, press F5, and the clips play with `AnimationPlayer`.

![Orbit, a boxy robot with a yellow head, in the Godot window](screenshot.png)

## Run it

1. Install Godot 4.7 or newer (tested in Godot 4.7.2).
2. In the Project Manager choose **Import**, select `project.godot` and open the project.
3. Press **F5**.

Click **Idle** or **Wave**, or press `1` or `2`. Drag with the left mouse button to turn the character.

## What is in it

| File | What it does |
| --- | --- |
| `orbit.glb` | The character: one mesh, a nine-bone skeleton, Idle (2.5 s) and Wave (2.4 s). |
| `main.tscn` | Instances `orbit.glb` under a `Node3D` with a camera and a light. |
| `main.gd` | Lists the clips, loops them, frames the camera and plays the one you pick. |
| `tools/verify_import.gd` | Headless check that the imported skeleton, skin and both clips really move bones. |

The essential part is three lines:

```gdscript
@onready var player: AnimationPlayer = $Orbit/AnimationPlayer

func _ready() -> void:
    player.play("Wave")
```

Run the check without opening the editor:

```
godot --headless --path . --import
godot --headless --path . --script res://tools/verify_import.gd
```

## Use your own character

Replace `orbit.glb` with your own animated GLB, or instance it in `main.tscn` under the same `Orbit` node. If your character imports with a different tree, update the path to its `AnimationPlayer` and use the clip names printed in the Output panel.

Characters downloaded from Mixamo come as separate FBX files. The free converter at [almighty.you/mixamo-to-glb](https://almighty.you/mixamo-to-glb?utm_source=github&utm_medium=readme&utm_campaign=godot-orbit) merges a character and its animation FBXs into one GLB in your browser. The step-by-step guide is at [almighty.you/guides/import-animated-glb-godot](https://almighty.you/guides/import-animated-glb-godot?utm_source=github&utm_medium=readme&utm_campaign=godot-orbit). It also offers the source FBX files of Orbit.

## Need an original character?

[Almighty Studio](https://almighty.you/?from=godot&utm_source=github&utm_medium=readme&utm_campaign=godot-orbit) generates textured 3D characters from a prompt or concept art and exports a **FBX** (targeting 100K triangles, with PBR textures embedded inside the file) or a **Web GLB** for Godot.

1. Describe your character in an A-pose (or upload concept art) and download the **FBX**.
2. Try auto-rigging it in Mixamo and pick the animations your game needs. Use a connected humanoid in a neutral pose without large props or extra limbs; rigging depends on the generated character.
3. Merge the FBXs into one GLB with [Mixamo to GLB](https://almighty.you/mixamo-to-glb?utm_source=github&utm_medium=readme&utm_campaign=godot-orbit) and drop it straight into this Godot project.

Generate a textured 3D model with no signup for **$2 only if you keep it** ([Photo to 3D](https://almighty.you/photo-to-3d-model?utm_source=github&utm_medium=readme&utm_campaign=godot-orbit)), a rigged animated character for **$5** (or 4 for $15 / 10 for $30 at [Game Characters](https://almighty.you/game-characters?utm_source=github&utm_medium=readme&utm_campaign=godot-orbit)), or grab the [$5 Starter pack](https://almighty.you/?buy=pack-10&utm_source=github&utm_medium=readme&utm_campaign=godot-orbit) (3 models, one-time purchase, credits valid for 12 months).

## Same sample in other engines

- **three.js + Vite:** [almighty-orbit-threejs](https://github.com/founden-bot/almighty-orbit-threejs) ([guide](https://almighty.you/mixamo-three-js))
- **Babylon.js 9 + Vite:** [almighty-orbit-babylonjs](https://github.com/founden-bot/almighty-orbit-babylonjs) ([guide](https://almighty.you/guides/import-animated-glb-babylonjs))
- **Godot 4:** [almighty-orbit-godot](https://github.com/founden-bot/almighty-orbit-godot) ([guide](https://almighty.you/guides/import-animated-glb-godot))
- **Unity 2022.3 / Unity 6:** [almighty-orbit-unity](https://github.com/founden-bot/almighty-orbit-unity) ([guide](https://almighty.you/guides/import-glb-fbx-unity))
- **Unreal Engine 5:** [almighty-orbit-unreal](https://github.com/founden-bot/almighty-orbit-unreal) ([guide](https://almighty.you/guides/import-glb-fbx-unreal-engine))

## Connect in Claude Code, Cursor, or Windsurf (MCP)

Use the free remote Almighty 3D MCP server ([founden-bot/almighty-3d-mcp](https://github.com/founden-bot/almighty-3d-mcp), Official MCP Registry: `you.almighty/3d-tools`) directly inside your AI coding editor (no API key required):

```bash
claude mcp add --transport http almighty-3d https://almighty.you/api/mcp
```

## License

MIT. Orbit and the scripts are original works by Almighty, free to use, modify and share, in games and tools of your own.

## Generate More Game-Ready Models or Prep in Blender

- **Starter Pack (3 textured 3D models, $5 one-time, no subscription):** [Buy on Almighty Studio](https://almighty.you/?buy=pack-10)
- **Maker Pack (10 textured 3D models, $15 one-time, credits valid for 12 months):** [Buy on Almighty Studio](https://almighty.you/?buy=pack-30)
- **Blender 4.x Add-on & Headless Batch CLI:** [founden-bot/almighty-blender-workflow](https://github.com/founden-bot/almighty-blender-workflow)
- **MCP Server for Claude Code / Cursor / Windsurf (`you.almighty/3d-tools`):** `claude mcp add --transport http almighty-3d https://almighty.you/api/mcp` ([docs](https://almighty.you/mcp))

## Install as an AI Coding Agent Skill

Install the [almighty-godot-3d skill on skills.sh](https://skills.sh/founden-bot/almighty-orbit-godot/almighty-godot-3d) for Claude Code, Cursor, Codex, or Windsurf:

```bash
npx skills add founden-bot/almighty-orbit-godot
```

## AI Agent API & MCP Integration

- **Pay-per-call AI 3D Generation API ($1.00 USD / model, no API key):** `POST https://almighty.you/api/v1/generate-3d` via Stripe MPP (Tempo USDC.e) or x402 (Base USDC), with free polling at `GET /api/v1/generate-3d/{id}` for the downloadable binary `.glb` URL. Docs: [almighty.you/ai-3d-api](https://almighty.you/ai-3d-api) | OpenAPI 3.1: [almighty.you/openapi.json](https://almighty.you/openapi.json).
- **Keyless Remote 3D Pipeline MCP Server:** Connect Claude Code, Cursor, Windsurf, or VS Code to `https://almighty.you/api/mcp` (`you.almighty/3d-tools`) for engine import code and zero-upload browser converters.

## Custom Rigged Characters & Studio Credits

- **Playable CC0 rigged samples & custom characters ($29 each, 10 for $299)**: inspect the rigged Orc Cook (8.6K tris, 78 bones, 5 clips) and War Boar (7.3K tris, 37 bones, walk cycle), download free GLB + FBX, or order custom rigged characters from your concept art (48h delivery, Unity/Unreal/Godot/Roblox/Three.js ready): https://almighty.you/game-characters
- **Generate your own 3D models ($5 one-time for 3 models, no signup wall)**: direct Stripe checkout, credits valid for 12 months, exports Full GLB, Web GLB, Draco GLB, Mixamo-ready FBX & STL with commercial rights: https://almighty.you/pricing#packs

- **More free CC0 rigged game characters (Orc Cook + War Boar, GLB & FBX + engine scripts):** [founden-bot/free-rigged-game-characters](https://github.com/founden-bot/free-rigged-game-characters)

## Game Asset, PBR & Pipeline Guides

- [Where to Get Game-Ready 3D Characters, Animations & PBR Textures](https://almighty.you/blog/where-to-get-game-ready-3d-characters-animations-and-pbr-textures)
- [Blender Cloud GPU Rendering & Asset Pipeline Guide](https://almighty.you/blog/blender-cloud-gpu-rendering-and-asset-pipeline-guide)
- [Polygon Budget Calculator (Roblox, Godot, Unity, UE5, WebGL)](https://almighty.you/polygon-budget-calculator) | [PBR Texture Previewer](https://almighty.you/pbr-texture-previewer) | [All 125+ Free Browser 3D Tools](https://almighty.you/tools)

## Free Browser PBR, HDRI & Mesh Tools (Zero Upload)

All tools below run 100% client-side in your browser with no account and no server uploads:

- [HDRI to Cubemap Skybox Converter](https://almighty.you/hdri-to-cubemap) - Convert 360 equirectangular `.hdr` and panorama images into 6 seamless cubemap faces (`px..nz`) or 4x3 cross atlases with ACES Filmic tone mapping.
- [ORM Texture Packer](https://almighty.you/orm-texture-packer) - Pack Ambient Occlusion (R), Roughness (G), and Metallic (B) channels into a single glTF / Unity / Unreal linear texture.
- [PBR Texture Previewer](https://almighty.you/pbr-texture-previewer) - Inspect Albedo, Normal, Roughness, Metallic, and AO maps on real-time 3D primitives.
- [Normal Map Generator](https://almighty.you/normal-map-generator) & [Seamless Texture Generator](https://almighty.you/seamless-texture-generator) - Create Sobel/Scharr tangent-space normal maps and tileable textures locally.
- [FBX Texture Embedder](https://almighty.you/fbx-embed-textures) & [GLB Draco Compressor](https://almighty.you/glb-compressor) - Pack loose textures inside binary FBX 7.4 or shrink GLBs by 60 to 90 percent for web and mobile.
## Free Browser Alternatives & 3D Workflow Guides

- [Mixamo Alternative (Browser FBX/GLB Animation & Rigging Tools)](https://almighty.you/mixamo-alternative)
- [Blender Alternative for Instant 3D Format Conversion & Inspection](https://almighty.you/blender-alternative)
- [Sketchfab Alternative (Zero-Upload Private GLB/FBX/USDZ Viewer)](https://almighty.you/sketchfab-alternative)
- [Spline Alternative (Local GLB Compression & Web3D Prep)](https://almighty.you/spline-alternative)
- [Browse All 170+ Free Zero-Upload Browser 3D Tools](https://almighty.you/tools)

## Mixamo Skeleton3D Retargeting Guide
- [Mixamo to Godot 4.3+ Skeleton3D Retargeting & BoneMap Guide](https://almighty.you/guides/godot-4-mixamo-animations-retargeting-guide) - Merge Mixamo clips into one GLB, map SkeletonProfileHumanoid BoneMap, lock root motion, and switch clips in GDScript.


## Commercial Production Workflows & Sample Assets (Almighty Studio)

Shipping 3D assets for a commercial game, WebGL client build, Shopify storefront, or CAD configurator? Every Almighty commercial checkout includes corporate Tax/VAT ID support, instant Stripe PDF invoices, and full commercial rights:

- **For Studios & Agencies**: [Monthly rollover plans ($29-$249/mo), Agency packs ($149/$399) & 48h 10-asset sprints ($299)](https://almighty.you/studios?utm_source=github&utm_medium=repo&utm_campaign=commercial_2026_12)
- **Rigged Game Characters**: [Order custom rigged & animated GLB + FBX characters from concept art ($29 each) + CC0 samples](https://almighty.you/game-characters?utm_source=github&utm_medium=repo&utm_campaign=commercial_2026_12)
- **Shopify & WebAR E-Commerce**: [Sub-4 MB Web GLB + Apple AR Quick Look USDZ pipeline & CC0 product samples](https://almighty.you/shopify-3d-models?utm_source=github&utm_medium=repo&utm_campaign=commercial_2026_12) (see also [founden-bot/almighty-shopify-ar-3d-starter](https://github.com/founden-bot/almighty-shopify-ar-3d-starter))
- **CAD & STEP to Web 3D**: [Zero-upload WebAssembly STEP/IGES to GLB, USDZ & 3MF pipeline](https://almighty.you/cad-to-web-3d?utm_source=github&utm_medium=repo&utm_campaign=commercial_2026_12)
- **Batch Folder Converter & AI Agent API**: [Unlimited batch passes](https://almighty.you/unlimited?utm_source=github&utm_medium=repo&utm_campaign=commercial_2026_12) · [Keyless MCP Server (`you.almighty/3d-tools`)](https://almighty.you/mcp?utm_source=github&utm_medium=repo&utm_campaign=commercial_2026_12) · [Pay-per-call HTTP 402 API ($1/model)](https://almighty.you/ai-3d-api?utm_source=github&utm_medium=repo&utm_campaign=commercial_2026_12)

## Generate & Auto-Rig Custom Godot 4 Characters (Preview Before You Pay)

Generate rigged GLB characters, textured props, or animated quadrupeds for Godot 4 with **Look-First checkout** (inspect the 3D result in your browser first, pay only if you keep it, no subscription):

- **Picture or description to rigged, animated 65-bone GLB character ($5, 10 moves, 1 free redo):** [almighty.you/game-characters](https://almighty.you/game-characters?utm_source=github&utm_medium=readme&utm_campaign=almighty_orbit_godot)
- **Auto-rig quadrupeds, animals, or non-T-pose meshes (free check, $2 Look-First):** [almighty.you/auto-rig-animal](https://almighty.you/auto-rig-animal?utm_source=github&utm_medium=readme&utm_campaign=almighty_orbit_godot)
- **Paint PBR textures onto untextured meshes ($2 Look-First):** [almighty.you/ai-texture-3d-model](https://almighty.you/ai-texture-3d-model?utm_source=github&utm_medium=readme&utm_campaign=almighty_orbit_godot)
- **Repeat-maker credit packs:** [$5 for 3 models / $15 for 10 models / $50 for 35 models](https://almighty.you/pricing?utm_source=github&utm_medium=readme&utm_campaign=almighty_orbit_godot#packs) (credits valid for 12 months).

## Blender 4.0-5.0 Export Audit Add-on & Commercial 3D Packs

- **MIT Blender 4.0-5.0 GLB & Mixamo Prep Add-on:** Live Roblox 20K / WebGL 50K triangle audit, Z=0 ground normalize, one-click Draco GLB & embedded-texture FBX export  -  [download v2.0.0 on GitHub](https://github.com/founden-bot/almighty-blender-workflow/releases/tag/v2.0.0).
- **Custom rigged & animated characters (4 for $15, inspect in 3D before paying):** [almighty.you/game-characters](https://almighty.you/game-characters)
- **Commercial Maker & Studio credit packs ($15 for 10 models, $50 for 35 models, credits valid for 12 months):** [almighty.you/pricing#packs](https://almighty.you/pricing#packs)
- **Studio monthly rollover plans ($29/mo+) & pay-per-call 3D API:** [almighty.you/studios](https://almighty.you/studios)

## Character Turnaround Sheets & 3D Chibis (Preview First, $5)

Need concept-to-3D character assets for your game?

- [Character Turnaround Sheet (Front, Side, Back) + Rigged 3D](https://almighty.you/character-turnaround-sheet) ([日本語](https://almighty.you/ja/character-turnaround-sheet) | [한국어](https://almighty.you/ko/character-turnaround-sheet) | [繁體中文](https://almighty.you/zh-tw/character-turnaround-sheet))
- [3D Chibi Maker](https://almighty.you/chibi-maker) (rigged GLB, FBX & VRM with eye blinks and lip-sync)
- [Plush Sewing Pattern Maker](https://almighty.you/plush-pattern-maker)
- [Free 3D Model to Papercraft Unfolder](https://almighty.you/3d-model-to-papercraft) (0% distortion PDF + Cricut SVG) & [Photo to Papercraft Maker ($5)](https://almighty.you/papercraft-maker)
- [12-Expression Chat Sticker Pack Maker ($5)](https://almighty.you/sticker-pack-maker) (LINE 370x320, WhatsApp/Telegram 512px, Discord & A4 print)
## Commercial Game Distribution & Third-Party License Check

Before shipping an original AI-generated 3D character in a commercial Steam, itch.io, console, or browser game, you can verify the exact grant and third-party limits before paying:

- **Interactive Release Checker & Runnable Godot 4 CC0 Sample ZIP:** https://almighty.you/game-character-license?utm_source=github&utm_medium=repo&utm_campaign=game_character_license
- **Terms of Service §8 (Commercial Game Grant, rev 2026-12-31):** https://almighty.you/legal/terms#game-characters
- **Included starter animations:** 10 motions from Quaternius Universal Animation Libraries 1 & 2 (CC0 1.0, not Adobe Mixamo). Extra Mixamo clips keep Adobe's raw-file restrictions; paid VRM exports disable redistribution (package FBX or GLB in game builds).

## Q1 2027 & Global Game Jam 2027 Rigged Character Casts

Building a full indie cast for Godot 4 or Global Game Jam 2027?

- **Browser Godot 4 Playable Character Test (free, drop any GLB):** https://almighty.you/game-jam-character-test?utm_source=godot_assetlib&utm_medium=repo&utm_campaign=q1_2027
- **4-Character & 10-Character Rigged Cast Packs (4 for $15, 10 for $30, inspect #1 in 3D before paying):** https://almighty.you/avatar-packs?utm_source=godot_assetlib&utm_medium=repo&utm_campaign=q1_2027
- **Game Jam 3D Character Pack Hub (animated GLB + 65-bone FBX + 10 CC0 moves):** https://almighty.you/game-jam-3d-characters?utm_source=godot_assetlib&utm_medium=repo&utm_campaign=q1_2027
- **Free Browser Mixamo to Godot 4 GLB Merger & Retargeting Guide:** https://almighty.you/guides/godot-4-mixamo-animations-retargeting-guide?utm_source=godot_assetlib&utm_medium=repo&utm_campaign=q1_2027
