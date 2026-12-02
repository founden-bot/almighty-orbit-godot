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

[Almighty Studio](https://almighty.you/?utm_source=github&utm_medium=readme&utm_campaign=godot-orbit) makes a textured 3D model from a prompt or an image and exports it as a GLB. Starting a trial needs a card, which is only checked with your bank, and gives 3 credits, enough for a first model. There is no subscription. After that you buy credits only if you choose to.

## License

MIT. Orbit and the scripts are original works by Almighty, free to use, modify and share, in games and tools of your own.
