extends SceneTree

# Exercise every live street handoff and capture each atmospheric transition screen.
func _initialize() -> void:
	call_deferred("_run_visual_capture")

func _run_visual_capture() -> void:
	Engine.max_fps = 60
	var scene := load("res://scenes/main.tscn") as PackedScene
	if scene == null:
		push_error("Could not load the actual game main scene.")
		quit(1)
		return

	var game := scene.instantiate()
	root.add_child(game)
	await process_frame
	var required_methods := ["_start_game", "_begin_mcrae_transition", "_begin_newleaf_transition", "_begin_woodlawn_park_transition", "_begin_woodlawn_playground_transition"]
	for method in required_methods:
		if not game.has_method(method):
			push_error("The main scene is missing required transition method: %s" % method)
			quit(1)
			return

	var output_dir := ProjectSettings.globalize_path("res://build/atmosphere-captures")
	var mkdir_error := DirAccess.make_dir_recursive_absolute(output_dir)
	if mkdir_error != OK and not DirAccess.dir_exists_absolute(output_dir):
		push_error("Could not create atmosphere capture output directory: %s" % mkdir_error)
		quit(1)
		return

	# Render the actual Stage One opening cutscene before gameplay and inspect
	# the image, dialogue panel and localized blade glow in the captured frame.
	game.call("_show_stage_one_splash")
	game.call("_start_stage_one_cutscene")
	for _frame in range(5):
		await process_frame
	await RenderingServer.frame_post_draw
	var opening_layer := game.get("stage_one_cutscene_layer") as CanvasLayer
	var opening_audio := game.get("stage_one_cutscene_audio_player") as AudioStreamPlayer
	var opening_art := opening_layer.get_node_or_null("StageOneCutsceneArtwork") as TextureRect if is_instance_valid(opening_layer) else null
	var opening_material := opening_art.material as ShaderMaterial if opening_art != null else null
	var opening_dialogue := opening_layer.find_child("StageOneCutsceneDialogue", true, false) as Label if is_instance_valid(opening_layer) else null
	if opening_layer == null or opening_audio == null or not opening_audio.playing or opening_art == null or opening_material == null or not bool(opening_material.get_shader_parameter("sword_glow_enabled")) or opening_dialogue == null:
		push_error("Stage One opening cutscene is missing its active audio, image, dialogue or sword glow.")
		quit(1)
		return
	var opening_frame := root.get_texture().get_image()
	if opening_frame == null or opening_frame.is_empty():
		push_error("Rendered Stage One opening cutscene frame was empty.")
		quit(1)
		return
	var opening_path := output_dir.path_join("cutscene_stage_one_intro.png")
	var opening_save_error := opening_frame.save_png(opening_path)
	if opening_save_error != OK or not FileAccess.file_exists(opening_path) or FileAccess.get_file_as_bytes(opening_path).is_empty():
		push_error("Could not save rendered Stage One opening cutscene capture.")
		quit(1)
		return
	print("CUTSCENE_CAPTURE_SAVED=", opening_path, " bytes=", FileAccess.get_file_as_bytes(opening_path).size())

	# The visual-capture job does not need to play the full voice track. Stop
	# the preview and invoke the same finished callback to enter live gameplay.
	opening_audio.stop()
	game.call("_on_stage_one_cutscene_audio_finished")
	for _frame in range(8):
		await process_frame
	if game.get("game_started") != true:
		push_error("The Stage One opening cutscene did not hand off to gameplay.")
		quit(1)
		return

	var transitions := [
		{"method": "_begin_mcrae_transition", "street": "McRAE DRIVE", "capture": "cutscene_mcrae.png"},
		{"method": "_begin_newleaf_transition", "street": "NEWLEAF CRESCENT", "capture": "cutscene_newleaf.png"},
		{"method": "_begin_woodlawn_park_transition", "street": "WOODLAWN PARK", "capture": "cutscene_woodlawn_road.png"},
		{"method": "_begin_woodlawn_playground_transition", "street": "WOODLAWN PARK PLAYGROUND", "capture": "cutscene_woodlawn_park.png"}
	]
	for transition in transitions:
		game.call(str(transition["method"]))
		# The fade reaches the transition artwork at 0.38s; capture it while
		# the briefing is visible, before the next panorama is revealed.
		await create_timer(0.62).timeout
		await RenderingServer.frame_post_draw
		var transition_layer: CanvasLayer
		for child in game.get_children():
			if child is CanvasLayer and (child as CanvasLayer).layer == 100:
				transition_layer = child as CanvasLayer
				break
		if transition_layer == null:
			push_error("No active transition CanvasLayer while capturing %s." % transition["capture"])
			quit(1)
			return
		var background_has_material := false
		for child in transition_layer.get_children():
			if child is TextureRect and (child as TextureRect).material is ShaderMaterial:
				background_has_material = true
				break
		if not background_has_material:
			push_error("Transition background is missing its atmospheric shader: %s" % transition["capture"])
			quit(1)
			return
		var frame_image := root.get_texture().get_image()
		if frame_image == null or frame_image.is_empty():
			push_error("Rendered transition image was empty: %s" % transition["capture"])
			quit(1)
			return
		var output_path := output_dir.path_join(str(transition["capture"]))
		var save_error := frame_image.save_png(output_path)
		if save_error != OK or not FileAccess.file_exists(output_path) or FileAccess.get_file_as_bytes(output_path).is_empty():
			push_error("Could not save rendered transition capture: %s" % output_path)
			quit(1)
			return
		print("CUTSCENE_CAPTURE_SAVED=", output_path, " bytes=", FileAccess.get_file_as_bytes(output_path).size())

		var transition_finished := false
		for _attempt in range(100):
			await create_timer(0.1).timeout
			if str(game.get("current_street")) == str(transition["street"]) and not bool(game.get("street_transition_active")):
				transition_finished = true
				break
		if not transition_finished:
			push_error("Street transition did not finish: %s" % transition["street"])
			quit(1)
			return

		var atmosphere = game.get("horror_atmosphere")
		if not is_instance_valid(atmosphere):
			push_error("Destination street has no active environmental atmosphere: %s" % transition["street"])
			quit(1)
			return
		var streetlight_count := 0
		var firelight_count := 0
		var rolling_smoke_count := 0
		for effect in atmosphere.get_children():
			if effect is PointLight2D and str(effect.name).begins_with("StreetlightGlow_"):
				streetlight_count += 1
			elif effect is PointLight2D and str(effect.name).begins_with("DistantFireGlow_"):
				firelight_count += 1
			elif effect is CPUParticles2D and str(effect.name).begins_with("RollingFireSmoke_"):
				rolling_smoke_count += 1
		if streetlight_count < 5 or firelight_count < 2 or rolling_smoke_count < 2:
			push_error("Localized Stage One streetlight/fire/smoke treatment is incomplete (%s): lights=%d fires=%d smoke=%d" % [transition["street"], streetlight_count, firelight_count, rolling_smoke_count])
			quit(1)
			return
		print("STAGE_ONE_LOCALIZED_ATMOSPHERE_VERIFIED=", transition["street"], " lights=", streetlight_count, " fires=", firelight_count, " smoke=", rolling_smoke_count)

	# Render a real Stage 2 road encounter and capture the supplied clown's
	# truck-impact animation while it overlaps the pickup's front bumper.
	game.call("_start_stage2_driving")
	for _frame in range(6):
		await process_frame
	var driving_clowns: Array = game.get("stage2_drive_clowns")
	var driving_truck := game.get("stage2_truck_root") as Control
	if driving_clowns.size() < 12 or driving_truck == null:
		push_error("Stage 2 driving did not create its clown enemies and truck.")
		quit(1)
		return
	# Capture ordinary driving before forcing a bumper hit. This verifies that
	# the clowns stay on the road during normal frames, not only in a test pose.
	game.call("_update_stage2_drive_clowns", 0.016)
	for _frame in range(2):
		await process_frame
	await RenderingServer.frame_post_draw
	var road_spawn_frame := root.get_texture().get_image()
	var first_spawn: Dictionary = driving_clowns[0]
	var first_spawn_visual := first_spawn.get("visual") as Sprite2D
	if first_spawn_visual == null or not str(first_spawn_visual.get("current_frame_key")).begins_with("clown_walk:") or not bool(first_spawn_visual.get("walking")):
		push_error("Stage 2 road-spawn capture did not contain a clown idle animation cell.")
		quit(1)
		return
	if road_spawn_frame == null or road_spawn_frame.is_empty():
		push_error("Rendered Stage 2 road-spawn frame was empty.")
		quit(1)
		return
	var road_spawn_path := output_dir.path_join("stage2_clown_road_spawn.png")
	if road_spawn_frame.save_png(road_spawn_path) != OK or not FileAccess.file_exists(road_spawn_path) or FileAccess.get_file_as_bytes(road_spawn_path).is_empty():
		push_error("Could not save the ordinary Stage 2 clown road-spawn capture.")
		quit(1)
		return
	print("STAGE2_CLOWN_ROAD_SPAWN_CAPTURE_SAVED=", road_spawn_path)
	var impact_encounter: Dictionary = driving_clowns[0]
	var orientation_visual := impact_encounter.get("visual") as Sprite2D
	if orientation_visual == null or float(orientation_visual.get("facing")) >= 0.0 or not is_equal_approx(orientation_visual.scale.x, 0.82):
		push_error("Stage 2 clown must face the truck and use the larger driving scale.")
		quit(1)
		return
	var impact_visual := impact_encounter.get("visual") as Sprite2D
	impact_encounter["world_x"] = driving_truck.position.x + 304.0 + float(game.get("stage2_drive_scroll"))
	impact_encounter["lane_offset"] = float(game.get("stage2_drive_lane"))
	driving_clowns[0] = impact_encounter
	game.call("_update_stage2_drive_clowns", 0.016)
	for _frame in range(3):
		await process_frame
	await RenderingServer.frame_post_draw
	if impact_visual == null or str(impact_visual.get("action_kind")) != "truck_impact" or not str(impact_visual.get("current_frame_key")).begins_with("clown_truck_impact:"):
		push_error("Stage 2 bumper contact did not activate the clown truck-impact animation.")
		quit(1)
		return
	var driving_frame := root.get_texture().get_image()
	if driving_frame == null or driving_frame.is_empty():
		push_error("Rendered Stage 2 driving impact frame was empty.")
		quit(1)
		return
	var driving_capture_path := output_dir.path_join("stage2_clown_truck_impact.png")
	var driving_save_error := driving_frame.save_png(driving_capture_path)
	if driving_save_error != OK or not FileAccess.file_exists(driving_capture_path) or FileAccess.get_file_as_bytes(driving_capture_path).is_empty():
		push_error("Could not save the Stage 2 clown truck-impact capture.")
		quit(1)
		return
	print("STAGE2_DRIVING_CLOWN_CAPTURE_SAVED=", driving_capture_path, " bytes=", FileAccess.get_file_as_bytes(driving_capture_path).size())
	print("STAGE2_DRIVING_CLOWN_CAPTURE_COMPLETE")

	print("CUTSCENE_CAPTURE_COUNT=5")
	print("STREET_ATMOSPHERE_HANDOFF_COUNT=4")
	print("ATMOSPHERE_VISUAL_CAPTURE_COMPLETE")
	quit(0)
