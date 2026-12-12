extends SceneTree

# Capture Davy in the real game viewport twice, with no scene, camera, lighting,
# parent, transform, or modulation changes between the idle and walk captures.
func _initialize() -> void:
	call_deferred("_run_capture")

func _run_capture() -> void:
	Engine.max_fps = 60
	var packed := load("res://scenes/main.tscn") as PackedScene
	if packed == null:
		push_error("DAVY_RUNTIME_CAPTURE: main scene could not be loaded")
		quit(1)
		return
	var game := packed.instantiate()
	root.add_child(game)
	await process_frame
	if game.has_method("_start_game"):
		game.call("_start_game")
	for _i in range(20):
		await process_frame
	if not is_instance_valid(game.get("player")):
		push_error("DAVY_RUNTIME_CAPTURE: game did not create its player")
		quit(1)
		return

	game.set("current_street", "NEWLEAF CRESCENT")
	(game.get("rivals") as Array).clear()
	game.set("davy_boss_active", false)
	game.set("davy_boss_defeated", false)
	game.call("_begin_davy_boss_encounter")
	for _i in range(2):
		await process_frame
	var boss := game.get("davy_boss") as CharacterBody2D
	if boss == null:
		push_error("DAVY_RUNTIME_CAPTURE: encounter did not create Davy")
		quit(1)
		return
	var visual := boss.get_child(0) as Sprite2D
	if visual == null:
		push_error("DAVY_RUNTIME_CAPTURE: Davy visual child missing")
		quit(1)
		return

	# Pin the boss beside the player and freeze the encounter in its dialogue
	# pose so the two images differ only by the animation texture/frame.
	boss.position = (game.get("player") as Node2D).position + Vector2(125.0, 0.0)
	visual.call("set_entrance_depth", 1.0)
	visual.flip_h = true
	visual.call("play_animation", "human_idle", 2.4, true)
	game.set("davy_boss_state", "dialogue")
	game.set("davy_boss_intro_timer", 999.0)
	for _i in range(4):
		await process_frame
	await RenderingServer.frame_post_draw
	var output_dir := ProjectSettings.globalize_path("res://build/davy-runtime-captures")
	DirAccess.make_dir_recursive_absolute(output_dir)
	if not _save_sprite_crop(visual, output_dir.path_join("davy_dialogue_idle_runtime.png")):
		quit(1)
		return
	_print_visual_state("IDLE", visual)

	# Change only the animation, matching the production dialogue-finished
	# callback. Keep the Sprite2D node, boss, camera, and world untouched.
	visual.call("play_animation", "side_walk", 7.0, true)
	for _i in range(2):
		await process_frame
	await RenderingServer.frame_post_draw
	if not _save_sprite_crop(visual, output_dir.path_join("davy_walk_runtime.png")):
		quit(1)
		return
	_print_visual_state("WALK", visual)
	print("DAVY_RUNTIME_CAPTURE_COMPLETE")
	quit(0)

func _save_sprite_crop(sprite: Sprite2D, path: String) -> bool:
	var frame := root.get_texture().get_image()
	if frame == null or frame.is_empty():
		push_error("DAVY_RUNTIME_CAPTURE: viewport image is empty")
		return false
	var transform := sprite.get_global_transform_with_canvas()
	var p1 := transform * Vector2(-160.0, -192.0)
	var p2 := transform * Vector2(160.0, 192.0)
	var rect := Rect2(p1, p2 - p1).abs().grow(8.0)
	var crop_rect := Rect2i(Vector2i(floori(rect.position.x), floori(rect.position.y)), Vector2i(ceili(rect.size.x), ceili(rect.size.y)))
	crop_rect = crop_rect.intersection(Rect2i(Vector2i.ZERO, frame.get_size()))
	if crop_rect.size.x <= 0 or crop_rect.size.y <= 0:
		push_error("DAVY_RUNTIME_CAPTURE: Davy sprite crop was outside the viewport: %s" % crop_rect)
		return false
	var crop := frame.get_region(crop_rect)
	if crop.save_png(path) != OK or not FileAccess.file_exists(path):
		push_error("DAVY_RUNTIME_CAPTURE: could not save %s" % path)
		return false
	print("DAVY_RUNTIME_IMAGE_SAVED=", path, " size=", crop.get_size())
	return true

func _print_visual_state(label: String, sprite: Sprite2D) -> void:
	var parent := sprite.get_parent()
	print("DAVY_RUNTIME_STATE=", label,
		" animation=", sprite.get("animation_name"),
		" frame=", sprite.get("frame_index"),
		" texture=", sprite.texture.resource_path if sprite.texture != null else "<null>",
		" region=", sprite.region_rect,
		" scale=", sprite.scale,
		" modulate=", sprite.modulate,
		" self_modulate=", sprite.self_modulate,
		" light_mask=", sprite.light_mask,
		" use_parent_material=", sprite.use_parent_material,
		" material=", sprite.material,
		" parent_modulate=", parent.modulate if parent is CanvasItem else "<not CanvasItem>",
		" parent_self_modulate=", parent.self_modulate if parent is CanvasItem else "<not CanvasItem>")
