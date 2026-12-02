extends SceneTree

func _initialize() -> void:
    verify.call_deferred()

func fail(reason: String) -> void:
    push_error(reason)
    quit(1)

func verify() -> void:
    var scene := load("res://orbit.glb") as PackedScene
    if not scene:
        fail("Importer did not produce a PackedScene")
        return
    var orbit := scene.instantiate()
    root.add_child(orbit)
    print("Scene tree:")
    orbit.print_tree_pretty()
    var player := orbit.get_node_or_null("AnimationPlayer") as AnimationPlayer
    var skeleton := orbit.find_children("*", "Skeleton3D", true, false).front() as Skeleton3D
    var mesh := orbit.find_children("*", "MeshInstance3D", true, false).front() as MeshInstance3D
    if not player or not skeleton or not mesh or not mesh.skin:
        fail("Missing expected player, skeleton or skinned mesh")
        return
    if mesh.get_node_or_null(mesh.skeleton) != skeleton:
        fail("Skinned mesh is not bound to the imported skeleton")
        return
    print("Clips: ", player.get_animation_list())
    print("Skeleton bones: ", skeleton.get_bone_count())
    for test in [["Idle", "Chest"], ["Wave", "RightArm"]]:
        var clip := StringName(test[0])
        var bone := skeleton.find_bone(test[1])
        if not player.has_animation(clip) or bone < 0:
            fail("Missing clip or target bone: %s" % [test])
            return
        player.play(clip)
        player.advance(0)
        var initial := skeleton.get_bone_pose_rotation(bone)
        await create_timer(0.35).timeout
        var position := player.current_animation_position
        var rotation_delta := rad_to_deg(initial.angle_to(skeleton.get_bone_pose_rotation(bone)))
        if position < 0.25 or rotation_delta < 0.1:
            fail("%s did not advance and animate %s" % [clip, test[1]])
            return
        print("%s: %.3fs clip, %d tracks; advanced to %.3fs; %s rotated %.2f degrees" % [
            clip, player.current_animation_length, player.get_animation(clip).get_track_count(),
            position, test[1], rotation_delta
        ])
    print("PASS: Godot importer and AnimationPlayer changed both skinned poses.")
    quit()
