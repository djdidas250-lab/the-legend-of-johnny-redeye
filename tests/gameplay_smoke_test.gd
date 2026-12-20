extends Node

# Stage 2 baseline smoke tests: three-lane steering, swerve animations, and a simple police approach.

var game_under_test: Node

const LEASIDE_PANORAMA_TEST_TEXTURE := preload("res://images/Leaside Part 2.png")
const POLICE_Y_BOUND_TOLERANCE := 0.5
const SMOKE_TEST_MAX_FRAMES := 12000
const SMOKE_TEST_MAX_SECONDS := 210.0

var smoke_test_frame_count := 0
var smoke_test_elapsed := 0.0
var smoke_test_finished := false

func _process(delta: float) -> void:
	if smoke_test_finished:
		return
	smoke_test_frame_count += 1
	smoke_test_elapsed += delta
	if smoke_test_frame_count >= SMOKE_TEST_MAX_FRAMES or smoke_test_elapsed >= SMOKE_TEST_MAX_SECONDS:
		smoke_test_finished = true
		push_error("Gameplay smoke test exceeded its explicit frame/time limit: frames=%d elapsed=%.2f" % [smoke_test_frame_count, smoke_test_elapsed])
		_cleanup_game_under_test()
		get_tree().quit(1)

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	var game: Node = load("res://scenes/main.tscn").instantiate()
	game_under_test = game
	add_child(game)
	await get_tree().process_frame
	var title_layer: CanvasLayer = game.get("title_layer")
	if not _check(title_layer != null, "Title screen missing."): return
	var davy_script_text := (game.get_script() as GDScript).source_code
	var stage2_cutscene_script := load("res://scripts/cutscene_controller.gd") as GDScript
	var stage2_cutscene_shader := load("res://shaders/cutscene_fx.gdshader") as Shader
	if not _check(stage2_cutscene_script != null and stage2_cutscene_shader != null and davy_script_text.contains('stage_two_cutscene_layer.set_script(load("res://scripts/cutscene_controller.gd") as Script)') and davy_script_text.contains('stage_two_cutscene_layer.layer = 100'), "Stage Two driving cinematic controller and atmospheric shader must be loaded and wired at CanvasLayer 100."): return
	for riding_index in range(1, 16):
		if not _check(ResourceLoader.exists("res://images/Riding %d.jpg" % riding_index), "Stage Two cinematic frame missing: Riding %d.jpg" % riding_index): return
	for cinematic_audio in ["tune radio.mp3", "John and Gill rollin.mp3", "Ridin Dirty - Chamillionaire.mp3"]:
		if not _check(ResourceLoader.exists("res://images/" + cinematic_audio), "Stage Two cinematic audio missing: " + cinematic_audio): return
	if not _check(stage2_cutscene_script.source_code.contains('slide_weights: Array[float]') and stage2_cutscene_script.source_code.contains('func _on_radio_finished()') and stage2_cutscene_script.source_code.contains('music_player.play()') and stage2_cutscene_script.source_code.contains('dialogue_player.play()') and stage2_cutscene_script.source_code.contains('func _on_dialogue_finished()') and stage2_cutscene_script.source_code.contains('slide_textures.size() != 15') and stage2_cutscene_shader.code.contains('uniform float blood_splatter') and stage2_cutscene_shader.code.contains('uniform float cabin_smoke'), "The 15-frame controller must proportionally pace the dialogue, start both tracks together after radio tuning, and expose the required atmospheric shader effects."): return
	var cutscene_test_layer := CanvasLayer.new()
	cutscene_test_layer.set_script(stage2_cutscene_script)
	game.add_child(cutscene_test_layer)
	await get_tree().process_frame
	var cutscene_finished_seen := false
	cutscene_test_layer.connect("cutscene_finished", func(): cutscene_finished_seen = true)
	cutscene_test_layer.call("start_cutscene")
	var cutscene_radio := cutscene_test_layer.get_node("RadioPlayer") as AudioStreamPlayer
	var cutscene_music := cutscene_test_layer.get_node("MusicPlayer") as AudioStreamPlayer
	var stage2_montage_dialogue := cutscene_test_layer.get_node("DialoguePlayer") as AudioStreamPlayer
	if not _check(cutscene_radio.playing and not cutscene_music.playing and not stage2_montage_dialogue.playing and (cutscene_test_layer.get_node("SlideRect") as TextureRect).texture != null, "Stage Two cinematic must begin with only the radio tune playing over the first frame."): return
	cutscene_test_layer.call("_on_radio_finished")
	if not _check(cutscene_music.playing and stage2_montage_dialogue.playing and is_equal_approx(cutscene_music.volume_db, -11.0), "Radio completion must start dialogue and music together with the music ducked."): return
	cutscene_test_layer.call("_on_dialogue_finished")
	if not _check(cutscene_finished_seen and not cutscene_radio.playing and not cutscene_music.playing and not stage2_montage_dialogue.playing and not cutscene_test_layer.visible, "Dialogue completion must stop every cinematic audio stream, hide the layer, and emit cutscene_finished."): return
	cutscene_test_layer.queue_free()
	await get_tree().process_frame
	if not _check(int(game.get("player_lives")) == 3 and int(game.get("player_health")) == 5, "A fresh game must begin with three lives and five heart cells."): return
	if not _check(davy_script_text.contains('active_stage_id = "stage_two" if bool(cfg.get_value(_slot_section(slot_index), "unlocked_stage2", false)) else "woodlawn_suburbs"') and davy_script_text.contains("map_art.texture = STAGE_TWO_MAP_IMAGE if active_stage_id == \"stage_two\" else MAP_IMAGE"), "Continue must restore the Stage Two map when the selected save slot has unlocked Stage Two."): return
	var road_panel_start := davy_script_text.find("func _create_road_transition_briefing_panel(")
	var road_panel_end := davy_script_text.find("\nfunc ", road_panel_start + 8)
	var road_panel_block := davy_script_text.substr(road_panel_start, road_panel_end - road_panel_start)
	if not _check(davy_script_text.contains("func _fit_briefing_panel_to_text(") and davy_script_text.count("_fit_briefing_panel_to_text(briefing_panel, street_title, objective, 0.575)") == 3 and davy_script_text.contains("panel.anchor_left = 0.15") and davy_script_text.contains("panel.anchor_right = 0.85") and davy_script_text.contains("var panel_width := viewport_size.x * 0.70") and davy_script_text.contains("panel.anchor_bottom = top_ratio + 0.2375") and road_panel_block.find("_fit_briefing_panel_to_text(panel, heading, objective, 0.575)") >= 0 and road_panel_block.find("_fit_briefing_panel_to_text(panel, heading, objective, 0.575)") < road_panel_block.find("return panel"), "Stage One briefings must restore the original centred panel proportions, narrow to 70% width, rise to 57.5% top position, and apply sizing before returning."): return
	if not _check(davy_script_text.contains("func _get_stage_one_safe_spawn_x(") and davy_script_text.contains("func _get_stage_one_camera_lookahead_x(") and davy_script_text.contains("var safe_spawn_x := _get_stage_one_safe_spawn_x(start_x)") and davy_script_text.contains("camera.position.x = _get_stage_one_camera_lookahead_x(get_viewport_rect().size.x, camera.zoom.x)") and davy_script_text.contains("player.position = Vector2(220.0, 475.0)") and davy_script_text.contains("player.position = Vector2(world_end - 220.0, 475.0)") and davy_script_text.contains("player.position = Vector2(world_end - 320.0, 475.0)"), "Johnny must spawn clear of both mobile control clusters on initial, transition, and Woodlawn entry paths while preserving direction."): return
	if not _check(davy_script_text.contains("func _run_stage_one_briefing_loading_timer(") and davy_script_text.count("_run_stage_one_briefing_loading_timer(transition_layer, BRIEFING_DISPLAY_SECONDS)") == 4 and davy_script_text.contains('spinner.name = "LoadingFlameSpinner"') and davy_script_text.contains('track.name = "IntroProgressTrack"') and davy_script_text.contains('fill.name = "IntroProgressFill"') and not davy_script_text.contains("_run_stage_one_briefing_loading_timer(transition_layer, BRIEFING_DISPLAY_SECONDS)" + " in _show_stage_one_clear_screen"), "Stage One briefing loading UI must reuse the flame spinner and orange progress track, follow the existing timer, and stay off the Stage Clear screen."): return
	for stage_clear_asset in ["Stage Cleared.jpeg", "Stage Clear Theme.ogg", "Skull_crosshair.png", "Brick_1up.png"]:
		if not _check(ResourceLoader.exists("res://images/" + stage_clear_asset), "Stage One Clear asset missing: " + stage_clear_asset): return
	if not _check(davy_script_text.contains("func _show_stage_one_clear_screen()") and davy_script_text.contains("_make_stage_select_font()") and davy_script_text.contains("STAGE_CLEAR_THEME") and davy_script_text.contains("stage_clear_music_player") and davy_script_text.contains("stage_clear_skip_tally"), "Stage One Clear screen must reuse Stage Select typography, play its supplied theme, and support tap-to-finish tally interaction."): return
	if not _check(davy_script_text.contains("func _finish_stage_clear_reveal()") and davy_script_text.contains("StageClearBossesHeading") and davy_script_text.contains("StageClearDavyJones") and davy_script_text.contains("StageClearMattijuana") and davy_script_text.contains("StageClearBrickOneUp") and davy_script_text.contains("StageClearContinuePrompt"), "Stage One Clear must expose all lower reveal sections and the tappable continue button."): return
	var clear_sequence_start := davy_script_text.find("func _run_stage_clear_sequence(")
	var clear_sequence_end := davy_script_text.find("func _finish_stage_clear_reveal()", clear_sequence_start)
	var clear_sequence_block := davy_script_text.substr(clear_sequence_start, clear_sequence_end - clear_sequence_start)
	if not _check(not clear_sequence_block.contains("await count_audio.finished") and not clear_sequence_block.contains("await bosses_pop.finished") and not clear_sequence_block.contains("await davy_pop.finished") and not clear_sequence_block.contains("await matt_pop.finished") and davy_script_text.contains("_complete_game_return(\"stage_select\")"), "Stage One Clear reveal must not wait indefinitely for audio/tween completion and must return directly to Stage Select."): return
	if not _check(davy_script_text.contains("stage_one_kill_count += 1") and davy_script_text.contains("stage_one_kill_count = 0") and davy_script_text.contains("stage_clear_reward_claimed = false") and davy_script_text.contains("player_lives = mini(player_lives + 1, 99)") and davy_script_text.contains("_play_stage_clear_reward_chime"), "Stage One enemy kill tracking must reset on a new run and the clear reward must grant exactly one extra life with procedural arcade feedback."): return
	var davy_entrance_start := davy_script_text.find("func _maybe_begin_davy_entrance()")
	var davy_entrance_end := davy_script_text.find("\nfunc ", davy_entrance_start + 8)
	var davy_entrance_block := davy_script_text.substr(davy_entrance_start, davy_entrance_end - davy_entrance_start)
	var rival_defeat_start := davy_script_text.find("func _defeat_regular_rival(")
	var rival_defeat_end := davy_script_text.find("\nfunc ", rival_defeat_start + 8)
	var rival_defeat_block := davy_script_text.substr(rival_defeat_start, rival_defeat_end - rival_defeat_start)
	var process_start := davy_script_text.find("func _physics_process(")
	var process_end := davy_script_text.find("\nfunc ", process_start + 8)
	var process_block := davy_script_text.substr(process_start, process_end - process_start)
	if not _check(davy_entrance_block.contains('current_street != "NEWLEAF CRESCENT"') and davy_entrance_block.contains('davy_boss_state != "inactive"') and davy_entrance_block.contains("if not rivals.is_empty():") and davy_entrance_block.contains("_begin_davy_boss_encounter()") and rival_defeat_block.contains("_maybe_begin_davy_entrance()") and not process_block.contains("player.position.x >= world_end - 360.0"), "Davy Jones must begin immediately when the final Newleaf regular enemy is defeated, using the same enemy-clear event pattern as Matt-ijuana, with no location-based player trigger."): return
	var davy_update_start := davy_script_text.find("func _update_davy_boss(delta: float)")
	var davy_update_end := davy_script_text.find("\nfunc ", davy_update_start + 8)
	var davy_update_block := davy_script_text.substr(davy_update_start, davy_update_end - davy_update_start)
	var davy_clear_start := davy_script_text.find("func _get_davy_entrance_clear_world_x(")
	var davy_clear_end := davy_script_text.find("\nfunc ", davy_clear_start + 8)
	var davy_clear_block := davy_script_text.substr(davy_clear_start, davy_clear_end - davy_clear_start)
	var davy_intro_finish_start := davy_script_text.find("func _set_davy_boss_boss_intro_finished(")
	var davy_intro_finish_end := davy_script_text.find("\nfunc ", davy_intro_finish_start + 8)
	var davy_intro_finish_block := davy_script_text.substr(davy_intro_finish_start, davy_intro_finish_end - davy_intro_finish_start)
	var davy_voice_finish_start := davy_script_text.find("func _on_davy_voice_finished()")
	var davy_voice_finish_end := davy_script_text.find("\nfunc ", davy_voice_finish_start + 8)
	var davy_voice_finish_block := davy_script_text.substr(davy_voice_finish_start, davy_voice_finish_end - davy_voice_finish_start)
	if not _check(davy_update_block.contains('davy_boss_state == "entrance_horizontal"') and davy_update_block.contains("var street_y := player.position.y") and davy_update_block.contains("move_toward(davy_boss.position.y, street_y, 58.0 * delta)") and davy_update_block.contains("move_toward(davy_boss.position.x, safe_x, 58.0 * delta)") and davy_update_block.contains('visual.call("play_animation", "side_walk", 7.0, true)') and davy_update_block.contains("_get_davy_entrance_clear_world_x(visual)") and davy_update_block.contains("_set_davy_boss_boss_intro_finished(visual)") and davy_intro_finish_block.contains('visual.call("play_animation", "human_idle", 2.4, true)') and davy_intro_finish_block.contains('visual.call("play_animation", "side_walk", 7.0, true)') and davy_voice_finish_block.contains('play_animation", "side_walk", 7.0, true') and davy_clear_block.contains('for action in ["attack", "fire_slingshot"]') and davy_clear_block.contains("button.get_global_rect().position.x") and davy_clear_block.contains("visual.get_global_transform_with_canvas().get_scale().x") and davy_clear_block.contains("get_viewport().get_canvas_transform().affine_inverse()"), "Davy must descend and approach at the same walking speed, switch to idle while dialogue continues, resume walking when the fight begins, and preserve live mobile-control clearance."): return
	var matt_clear_start := davy_script_text.find("func _finish_mattijuana_encounter()")
	var matt_clear_end := davy_script_text.find("func _show_stage_one_clear_screen()", matt_clear_start)
	var matt_clear_block := davy_script_text.substr(matt_clear_start, matt_clear_end - matt_clear_start)
	if not _check(matt_clear_block.contains("_play_post_boss_phone_cinematic()") and matt_clear_block.contains("_show_stage_one_clear_screen()") and not matt_clear_block.contains("_return_to_mission_select()"), "Stage One Clear must appear only after the Mattijuana victory and complete Johnny/Gil phone cinematic, replacing the immediate Mission Select return."): return
	if not _check(davy_script_text.contains("func _rotate_stage2_truck_wheel_in_frame(") and davy_script_text.contains("frame_rotation := TAU * float(baked_drive_frame_number) / 8.0") and davy_script_text.contains("_rotate_stage2_truck_wheel_in_frame(frame_image, rear_frame_center") and davy_script_text.contains("_rotate_stage2_truck_wheel_in_frame(frame_image, front_frame_center") and not davy_script_text.contains("stage2_truck_rear_hubcap") and not davy_script_text.contains("stage2_truck_front_hubcap") and not davy_script_text.contains("_clear_stage2_truck_hubcap_area"), "Truck wheel artwork must rotate within each original truck frame, with no separate hubcap overlays or transparent cut-outs."): return
	if not _check(davy_script_text.contains("func _show_stage_two_mission_two_briefing()") and davy_script_text.contains("stage2_mission_two_preload_started = false") and davy_script_text.contains("stage2_mission_two_preload_ready = false") and davy_script_text.contains("func _stage2_mission_two_scene_is_prepared()") and davy_script_text.contains("is_instance_valid(stage2_police_layer)"), "Mission Two briefing must reset pipeline state and verify the complete prepared driving scene, including police."): return
	if not _check(davy_script_text.contains("func _clear_stage2_driving_layers()") and davy_script_text.contains("stage2_mission_two_preload_started = false") and davy_script_text.contains("stage2_mission_two_preload_ready = false") and davy_script_text.contains("stage2_south_pelham_preload_started = false") and davy_script_text.contains("stage2_south_pelham_preload_ready = false"), "Driving teardown must invalidate all three pipeline readiness states so mission replays rebuild their resources."): return
	if not _check(davy_script_text.contains("func _prewarm_stage2_enemy_sprites()") and not davy_script_text.substr(davy_script_text.find("func _prewarm_stage2_enemy_sprites()"), davy_script_text.find("\nfunc ", davy_script_text.find("func _prewarm_stage2_enemy_sprites()") + 8) - davy_script_text.find("func _prewarm_stage2_enemy_sprites()")).contains("CHARACTER_VISUAL.new()") and davy_script_text.contains("pipeline_wait_frames < 1800") and davy_script_text.contains("pipeline_wait_frames < 1200"), "Mission Two preload must upload the clown walk atlas without constructing the expensive animation controller, and all async readiness waits must have frame budgets."): return
	for police_asset in ["Pig 1.png", "Pig 2.png", "Pig 3.png", "car crash.mp3"]:
		if not _check(ResourceLoader.exists("res://images/" + police_asset), "Mission Two police car asset missing: " + police_asset): return
	if not _check(davy_script_text.contains("STAGE2_POLICE_LANE_CHANGE_SPRITE_SHEET") and davy_script_text.contains('frames.add_animation("swerve_up")') and davy_script_text.contains('frames.add_animation("swerve_down")') and davy_script_text.contains('frames.add_frame(animation_name, ImageTexture.create_from_image(lane_change_frame))') and davy_script_text.contains('var animation_name := "swerve_up" if i < 10 else "swerve_down"') and davy_script_text.contains("const SWERVE_TOP_PADDING := SWERVE_EXTRA_HEIGHT / 2") and davy_script_text.contains("var frame_offset := STAGE2_POLICE_FRAME_OFFSETS[i] + Vector2i(0, sequence_bottom - frame_bottom + SWERVE_TOP_PADDING)") and davy_script_text.contains("var front_drop := roundi(front_weight * 14.0)") and davy_script_text.contains("if not stage2_truck_ram_intent_active:") and davy_script_text.contains('var animation_name := "swerve_up" if stage2_police_lane_swerve_target_y < stage2_police_lane_swerve_start_y else "swerve_down"') and davy_script_text.contains('frames.get_frame_count("swerve_up") != 10 or frames.get_frame_count("swerve_down") != 10') and davy_script_text.contains("10.0 / STAGE2_POLICE_LANE_SWERVE_SECONDS") and davy_script_text.contains("_play_stage2_police_lane_change_animation()") and davy_script_text.contains("STAGE2_POLICE_LANE_SWERVE_SECONDS := STAGE2_TRUCK_LANE_SHIFT_SECONDS") and davy_script_text.contains("_stage2_update_police_lane_swerve(delta)") and davy_script_text.contains('in ["swerve_up", "swerve_down"]') and davy_script_text.contains("stage2_police_light_glow.visible = not stage2_police_wrecked and stage2_police_sprite.visible"), "Police Swerve must use the top 10 frames for upward movement and bottom 10 for downward movement, match the 0.52-second lane interpolation, and preserve the emergency beacon."): return
	if not _check(davy_script_text.contains("func _create_stage2_police_encounter()") and davy_script_text.contains("func _update_stage2_police_encounter(delta: float)") and davy_script_text.contains("func _stage2_advance_police_screen_x(") and davy_script_text.contains("Stage2PolicePhase.APPROACH_PASS") and davy_script_text.contains("Stage2PolicePhase.HOLD_ENGAGEMENT") and davy_script_text.contains("func _request_stage2_truck_lane_shift(action: String)") and davy_script_text.contains("_set_stage2_truck_steering_animation(1.0, 0.0)") and davy_script_text.contains("_set_stage2_truck_steering_animation(0.0, 1.0)") and not davy_script_text.contains("lane_lock"), "Stage Two must use basic three-lane steering and a simple police approach from behind."): return
	var police_engagement_start := davy_script_text.find("func _stage2_advance_police_screen_x(")
	var police_engagement_end := davy_script_text.find("\n\nfunc _update_stage2_police_encounter", police_engagement_start)
	var police_engagement_source := davy_script_text.substr(police_engagement_start, police_engagement_end - police_engagement_start)
	if not _check(davy_script_text.contains("const STAGE2_RAM_BUMPER_TARGET_OVERLAP := 8.0") and davy_script_text.contains("const STAGE2_RAM_BUMPER_MIN_OVERLAP := 6.0") and davy_script_text.contains("const STAGE2_RAM_BUMPER_MAX_OVERLAP := 10.0") and davy_script_text.contains("func _stage2_update_ram_lunge(delta: float)") and davy_script_text.contains("stage2_police_lane_swerve_active = false") and davy_script_text.contains("stage2_police_lane_swerve_visual_y = ram_police_y") and davy_script_text.contains("func _stage2_texture_horizontal_contact_edge(texture: Texture2D, use_right_edge: bool)") and davy_script_text.contains("_stage2_texture_horizontal_contact_edge(truck_texture, true)") and davy_script_text.contains("_stage2_texture_horizontal_contact_edge(police_texture, false)") and davy_script_text.contains("var truck_front_x := truck_edge_canvas.end.x") and davy_script_text.contains("bumper_vertical_overlap >= 3.0") and davy_script_text.contains("STAGE2_RAM_BUMPER_TARGET_OVERLAP") and davy_script_text.contains("stage2_police_screen_x, engage_x, 300.0 * delta") and davy_script_text.contains("image.get_pixel(x, y).a < 0.5"), "RAM positioning and hit detection must use the actual opaque facing-edge pixels and a narrow bumper-only overlap window."): return
	if not _check(davy_script_text.contains("var stage2_drive_up_was_held := false") and davy_script_text.contains("var stage2_drive_down_was_held := false") and davy_script_text.contains("var stage2_police_light_elapsed := 0.0") and davy_script_text.contains("stage2_drive_up_was_held = false") and davy_script_text.contains("stage2_drive_down_was_held = false") and davy_script_text.contains("stage2_police_light_elapsed = 0.0"), "Stage Two steering hold and police-light timer state must be declared and reset cleanly without changing the three-lane controls."): return
	var pipeline_one_atmosphere_start := davy_script_text.find("func _run_stage2_pipeline_one_preload()")
	var pipeline_one_atmosphere_end := davy_script_text.find("\nfunc ", pipeline_one_atmosphere_start + 8)
	var pipeline_one_atmosphere_block := davy_script_text.substr(pipeline_one_atmosphere_start, pipeline_one_atmosphere_end - pipeline_one_atmosphere_start)
	var pipeline_two_atmosphere_start := davy_script_text.find("func _start_stage2_mission_two_preload()")
	var pipeline_two_atmosphere_end := davy_script_text.find("\nfunc ", pipeline_two_atmosphere_start + 8)
	var pipeline_two_atmosphere_block := davy_script_text.substr(pipeline_two_atmosphere_start, pipeline_two_atmosphere_end - pipeline_two_atmosphere_start)
	var pipeline_three_atmosphere_start := davy_script_text.find("func _start_stage2_south_pelham_preload()")
	var pipeline_three_atmosphere_end := davy_script_text.find("\nfunc ", pipeline_three_atmosphere_start + 8)
	var pipeline_three_atmosphere_block := davy_script_text.substr(pipeline_three_atmosphere_start, pipeline_three_atmosphere_end - pipeline_three_atmosphere_start)
	if not _check(davy_script_text.contains("func _setup_stage2_driving_atmosphere()") and davy_script_text.contains('var atmosphere_street := "NEWLEAF CRESCENT" if stage2_current_mission == 1 else ("SOUTH PELHAM ROAD" if stage2_current_mission == 3 else "WOODLAWN PARK")') and davy_script_text.contains("create_background_grade_material(0.40)") and davy_script_text.contains('horror_atmosphere.call("configure", panorama_width, atmosphere_street)') and davy_script_text.contains('horror_atmosphere.call("follow_camera", Vector2(stage2_drive_scroll, 0.0))') and pipeline_one_atmosphere_block.contains("_setup_stage2_driving_atmosphere()") and pipeline_two_atmosphere_block.contains("_setup_stage2_driving_atmosphere()") and pipeline_three_atmosphere_block.contains("_setup_stage2_driving_atmosphere()"), "All three Stage Two pipelines must prebuild the correct Stage One-style night atmosphere, lights, fog, embers and street-specific effects before gameplay."): return
	var neon_effect_script := load("res://scripts/golden_variety_effects.gd") as GDScript
	if not _check(neon_effect_script != null and neon_effect_script.source_code.contains("elapsed * 11.8") and neon_effect_script.source_code.contains("flicker_cycle := fposmod(elapsed, 2.35)") and neon_effect_script.source_code.contains("0.12 * pulse") and not neon_effect_script.source_code.contains("7.4"), "OPEN neon must be slightly dimmer with more frequent irregular flicker."): return
	var looping_tween_lines: Array[String] = []
	for source_line in davy_script_text.split("\n"):
		if source_line.contains("set_loops()"):
			looping_tween_lines.append(source_line)
	if not _check(looping_tween_lines.size() == 8 and looping_tween_lines.all(func(source_line: String) -> bool: return source_line.contains("bind_node(")), "Every infinite UI pulse tween must be bound to its animated target so it is cancelled automatically when that target is freed."): return
	if not _check(davy_script_text.contains("var stage_clear_prompt_pulse: Tween") and davy_script_text.contains("stage_clear_prompt_pulse = create_tween().bind_node(continue_button).set_loops()") and davy_script_text.contains("stage_clear_prompt_pulse.kill()") and davy_script_text.contains("stage_clear_prompt_pulse = null"), "Stage Clear continue pulse must be bound to its button and explicitly killed/reset during Stage Select teardown."): return
	var animation_prep_source := FileAccess.get_file_as_string("res://tools/prepare_john_animations.py")
	var johnny_visual_script := load("res://scripts/character_visual.gd") as GDScript
	if not _check(johnny_visual_script != null, "Johnny animation controller is missing."): return
	for johnny_asset in ["john_walk.png", "john_walk_away.png", "john_walk_toward.png", "john_punch.png", "john_walk_attack.png", "john_hurt_recovery.png", "john_slingshot.png"]:
		var johnny_texture := load("res://images/sprites/" + johnny_asset) as Texture2D
		if not _check(johnny_texture != null, "Johnny animation asset missing: " + johnny_asset): return
		if johnny_asset in ["john_walk.png", "john_punch.png", "john_hurt_recovery.png", "john_slingshot.png"]:
			if not _check(johnny_texture.get_width() / 512 == 14, "Johnny replacement animation must contain all 14 authored frames: " + johnny_asset): return
		if johnny_asset == "john_walk_attack.png":
			if not _check(johnny_texture.get_width() / 512 == 7, "Johnny moving-attack animation must contain seven frames from the third source row."): return
	if not _check(johnny_visual_script.source_code.contains("SIDE_WALK_FRAME_COUNT := 14") and johnny_visual_script.source_code.contains("PUNCH_FRAME_COUNT := 14") and johnny_visual_script.source_code.contains("HURT_FRAME_COUNT := 14") and johnny_visual_script.source_code.contains("SLINGSHOT_FRAME_COUNT := 14") and johnny_visual_script.source_code.contains("DEATH_FALL_FRAME_COUNT := 4") and johnny_visual_script.source_code.contains("DEATH_FALL_LANDED_FRAME := 3") and animation_prep_source.contains("per_frame_scale_multipliers") and animation_prep_source.contains("target_area / area") and animation_prep_source.contains("fit_scale / sequence_scale"), "Johnny's animation sequences must be wired and fall/recovery poses must be size-normalized without clipping."): return
	var fighter_base_script := load("res://scripts/fighter_base.gd") as GDScript
	if not _check(fighter_base_script != null and fighter_base_script.source_code.contains("State.ATTACK") and fighter_base_script.source_code.contains("or fighter_state == State.ATTACK"), "Johnny must remain movable while his punch/kick attack state is active."): return
	var ordinary_hit_start := davy_script_text.find("# Ordinary damage only removes a heart and grants brief invulnerability.")
	var ordinary_hit_end := davy_script_text.find("func _show_death_screen_after_fall()", ordinary_hit_start)
	var ordinary_hit_block := davy_script_text.substr(ordinary_hit_start, ordinary_hit_end - ordinary_hit_start)
	if not _check(ordinary_hit_block.contains("player_invulnerable = 0.85") and not ordinary_hit_block.contains("play_hurt") and not ordinary_hit_block.contains("receive_hit") and not ordinary_hit_block.contains("player.velocity ="), "Ordinary damage must remove only a heart and must never trigger a hit animation, knockback, or hurt state."): return
	var slingshot_start := davy_script_text.find("func _try_fire_slingshot() -> void:")
	var slingshot_end := davy_script_text.find("func _update_slingshot_projectiles", slingshot_start)
	var slingshot_block := davy_script_text.substr(slingshot_start, slingshot_end - slingshot_start)
	if not _check(slingshot_block.contains("if player.velocity.length() > 1.0:") and slingshot_block.contains("play_walk_slingshot") and not slingshot_block.contains("player.velocity = Vector2.ZERO"), "Firing the slingshot while advancing must use its walking animation without stopping movement."): return
	var atmosphere_script := load("res://scripts/environmental_atmosphere.gd") as GDScript
	if not _check(atmosphere_script != null, "Street atmosphere controller is missing."): return
	var atmosphere_source := atmosphere_script.source_code
	var atmosphere_configure_start := atmosphere_source.find("func configure(")
	var atmosphere_configure_end := atmosphere_source.find("func _streetlight_specs()", atmosphere_configure_start)
	var atmosphere_configure_block := atmosphere_source.substr(atmosphere_configure_start, atmosphere_configure_end - atmosphere_configure_start)
	if not _check(atmosphere_configure_block.contains("_build_streetlight_glows()") and atmosphere_configure_block.contains("_build_fire_glows()") and atmosphere_configure_block.contains("_build_amber_fire_glows()") and atmosphere_configure_block.contains("_build_drifting_fog()") and atmosphere_configure_block.contains("_build_floating_embers()") and atmosphere_configure_block.contains("_build_falling_leaves()"), "Stage One atmosphere must build localized streetlight, fire-glow, rolling-smoke and retained-leaf layers."): return
	var atmosphere_setup_start := davy_script_text.find("func _setup_horror_atmosphere() -> void:")
	var atmosphere_setup_end := davy_script_text.find("func _process(", atmosphere_setup_start)
	var atmosphere_setup_block := davy_script_text.substr(atmosphere_setup_start, atmosphere_setup_end - atmosphere_setup_start)
	if not _check(atmosphere_setup_block.contains("create_background_grade_material(0.40)") and atmosphere_setup_block.contains("current_street.to_upper() in [") and atmosphere_setup_block.contains("light_mask = 2 if stage_one_environment else 1") and atmosphere_setup_block.contains('"LEASIDE DRIVE"') and atmosphere_setup_block.contains('"MCRAE DRIVE"') and atmosphere_setup_block.contains('"NEWLEAF CRESCENT"') and atmosphere_setup_block.contains('"WOODLAWN PARK"') and atmosphere_setup_block.contains('"WOODLAWN PARK PLAYGROUND"'), "Only the five Stage One panoramas receive a slightly stronger 40% background night grade and practical lighting; the supplied sky remains untouched."): return
	if not _check(davy_script_text.contains("player.z_index = clampi") and davy_script_text.contains("rival.z_index = clampi") and davy_script_text.contains("mattijuana_boss.light_mask = 1") and davy_script_text.contains("mattijuana_boss_visual.light_mask = 1") and davy_script_text.contains("body.use_parent_material = false") and davy_script_text.contains("visual.use_parent_material = false") and davy_script_text.contains("mattijuana_boss_visual.use_parent_material = false"), "Player, enemy, and boss rendering isolation must remain unchanged."): return
	var stage_one_sections := [
		{"street": "LEASIDE DRIVE", "label": "Leaside Drive", "leaves": false},
		{"street": "MCRAE DRIVE", "label": "McRae", "leaves": false},
		{"street": "NEWLEAF CRESCENT", "label": "Newleaf Crescent", "leaves": false},
		{"street": "WOODLAWN PARK", "label": "Leaside Drive Part 2", "leaves": true},
		{"street": "WOODLAWN PARK PLAYGROUND", "label": "Woodlawn Park", "leaves": true}
	]
	for section in stage_one_sections:
		var atmosphere_probe := atmosphere_script.new() as Node2D
		atmosphere_probe.call("configure", 3600.0, str(section["street"]))
		add_child(atmosphere_probe)
		await get_tree().process_frame
		var streetlight_count := 0
		var firelight_count := 0
		var rolling_smoke_count := 0
		var amber_glow_count := 0
		var street_ember_count := 0
		for effect in atmosphere_probe.get_children():
			if effect is PointLight2D and str(effect.name).begins_with("StreetlightGlow_"):
				streetlight_count += 1
				if not _check(effect.range_item_cull_mask == 2 and effect.energy > 0.0, "Streetlight glows must illuminate only the background panorama in " + str(section["label"]) + "."): return
			elif effect is PointLight2D and str(effect.name).begins_with("DistantFireGlow_"):
				firelight_count += 1
			elif effect is Sprite2D and str(effect.name).begins_with("DistantFireAmber_"):
				amber_glow_count += 1
			elif effect is CPUParticles2D and str(effect.name) == "StreetRisingEmbers":
				street_ember_count += 1
				if not _check(effect.emitting and effect.amount == 30 and effect.texture != null and effect.color_ramp != null, "Street embers must use the restrained Stage Select particle treatment."):
					return
		var retained_leaves := atmosphere_probe.get_node_or_null("WindblownParkLeaves") as CPUParticles2D
		if not _check(streetlight_count >= 5 and firelight_count >= 2 and amber_glow_count >= 2 and rolling_smoke_count == 0 and street_ember_count == 1, "Each Stage One panorama must have bright practical-light halos, pulsing fire glow, soft animated amber fire auras, no floating fire-smoke puffs, and rolling road fog: " + str(section["label"]) + "."): return
		if not _check((retained_leaves != null and retained_leaves.emitting) == bool(section["leaves"]), "The existing falling-leaves effect must remain only on Leaside Drive Part 2 and Woodlawn Park."): return
		var fog_front := atmosphere_probe.get_node_or_null("DriftingFogDepth_0") as Sprite2D
		var fog_mid := atmosphere_probe.get_node_or_null("DriftingFogDepth_1") as Sprite2D
		var fog_back := atmosphere_probe.get_node_or_null("DriftingFogDepth_2") as Sprite2D
		if not _check(atmosphere_probe.z_index == 200 and fog_front != null and fog_mid != null and fog_back != null and fog_front.centered and fog_mid.centered and fog_back.centered and not fog_front.z_as_relative and not fog_mid.z_as_relative and not fog_back.z_as_relative and is_equal_approx(fog_front.position.x, 1800.0) and is_equal_approx(fog_mid.position.x, 1800.0) and is_equal_approx(fog_back.position.x, 1800.0) and fog_front.scale.x * 2.0 >= 4000.0 and fog_mid.scale.x * 2.0 >= 4000.0 and fog_back.scale.x * 2.0 >= 4000.0 and fog_front.position.y >= 450.0 and fog_mid.position.y >= 470.0 and fog_back.position.y >= 485.0 and fog_front.z_index == 212 and fog_mid.z_index == 216 and fog_back.z_index == 220 and atmosphere_probe.get_node_or_null("TreeCanopyOccluder_00") == null and atmosphere_probe.get_node_or_null("EnvironmentalBounceLight_00") == null, "Each street must use three overlapping full-width road-level drifting fog banks behind actors, without generic bounce lights or canopy shadows."): return
		remove_child(atmosphere_probe)
		atmosphere_probe.free()
	var actor_probe := game.call("_make_character", Vector2(200.0, 475.0), Color.WHITE, false) as CharacterBody2D
	var actor_sprite_probe := actor_probe.get_child(0) as Sprite2D
	if not _check(actor_probe.light_mask == 1 and actor_sprite_probe.light_mask == 1 and actor_probe.z_index == 0, "Player and enemy character rendering must remain unchanged."): return
	actor_probe.free()
	for matt_source in ["Matty Intro.png", "Matty Human.png", "Matty Joint.png", "Matty Demon.png"]:
		if not _check(ResourceLoader.exists("res://images/" + matt_source), "New Matt-ijuana source sheet missing: " + matt_source): return
	for matt_asset in ["mattijuana_front_walk.png", "mattijuana_human_walk.png", "mattijuana_human_attack.png", "mattijuana_human_fall.png", "mattijuana_human_recover.png", "mattijuana_human_to_joint.png", "mattijuana_joint_idle.png", "mattijuana_joint_walk.png", "mattijuana_joint_attack.png", "mattijuana_joint_recovery.png", "mattijuana_joint_phase.png", "mattijuana_joint_to_monster.png", "mattijuana_monster_idle.png", "mattijuana_monster_walk.png", "mattijuana_monster_attack.png", "mattijuana_monster_fire_breath.png", "mattijuana_monster_recovery.png", "mattijuana_monster_phase.png"]:
		if not _check(ResourceLoader.exists("res://images/sprites/" + matt_asset), "Matt-ijuana phase animation asset missing: " + matt_asset): return
	var matt_human_visual := load("res://scripts/mattijuana_human_visual.gd") as GDScript
	var matt_joint_visual := load("res://scripts/mattijuana_joint_visual.gd") as GDScript
	var matt_monster_visual := load("res://scripts/mattijuana_monster_visual.gd") as GDScript
	if not _check(matt_human_visual.source_code.contains('"attack": 12') and matt_joint_visual.source_code.contains('"walk": 6') and matt_joint_visual.source_code.contains('"attack": 9') and matt_monster_visual.source_code.contains('"walk": 6') and matt_monster_visual.source_code.contains('"attack": 6') and matt_monster_visual.source_code.contains('"fire": 3'), "Matt-ijuana playback must use the expanded authored animation cells."): return
	var matt_monster_transform := load("res://scripts/mattijuana_monster_transform_visual.gd") as GDScript
	var matt_monster_fire := load("res://scripts/mattijuana_monster_fire_visual.gd") as GDScript
	if not _check(matt_monster_visual.source_code.contains("Vector2(320.0, 320.0)") and matt_monster_transform.source_code.contains("Vector2(320.0, 320.0)") and matt_monster_fire.source_code.contains("Vector2(320.0, 320.0)") and FileAccess.get_file_as_string("res://tools/prepare_mattijuana.py").contains("frame_size=FRAME") and FileAccess.get_file_as_string("res://tools/prepare_mattijuana.py").contains('"mattijuana_monster_attack.png",320)'), "Demon-form animation cells must use the expanded 320px frame canvases to preserve extended attack poses."): return
	var death_screen_start := davy_script_text.find("func _show_death_screen()")
	var death_screen_end := davy_script_text.find("func ", death_screen_start + 8)
	var death_screen_block := davy_script_text.substr(death_screen_start, death_screen_end - death_screen_start)
	var return_start := davy_script_text.find("func _complete_game_return(destination: String)")
	var return_end := davy_script_text.find("func ", return_start + 8)
	var return_block := davy_script_text.substr(return_start, return_end - return_start)
	if not _check(death_screen_block.contains("mattijuana_boss_hud_layer.visible = false") and return_block.contains("mattijuana_boss_hud_layer.visible = false"), "Matt-ijuana's boss name and health meter must be hidden immediately on death and before any return-to-map transition."): return
	var matt_cleanup_start := davy_script_text.find("func _clear_mattijuana_encounter(")
	var matt_cleanup_end := davy_script_text.find("func _build_game(", matt_cleanup_start)
	var matt_cleanup_block := davy_script_text.substr(matt_cleanup_start, matt_cleanup_end - matt_cleanup_start)
	var menu_cleanup_start := davy_script_text.find("func _clear_gameplay_for_menu()")
	var menu_cleanup_end := davy_script_text.find("func _resurrect_to_mission_select()", menu_cleanup_start)
	var menu_cleanup_block := davy_script_text.substr(menu_cleanup_start, menu_cleanup_end - menu_cleanup_start)
	var waiting_start := davy_script_text.find("func _create_mattijuana_waiting()")
	var waiting_end := davy_script_text.find("func _maybe_begin_mattijuana_entrance()", waiting_start)
	var waiting_block := davy_script_text.substr(waiting_start, waiting_end - waiting_start)
	var build_game_start := davy_script_text.find("func _build_game(")
	var build_game_end := davy_script_text.find("\nfunc ", build_game_start + 1)
	var build_game_block := davy_script_text.substr(build_game_start, build_game_end - build_game_start)
	if not _check(build_game_block.contains('if current_street == "WOODLAWN PARK PLAYGROUND":') and build_game_block.contains("_create_mattijuana_waiting()"), "Direct Mission Select loading of Woodlawn Park must create the same fresh waiting Matt-ijuana encounter as the continuous transition."): return
	var mattijuana_prep_source := FileAccess.get_file_as_string("res://tools/prepare_mattijuana.py")
	var mattijuana_preview_source := FileAccess.get_file_as_string("res://tools/create_mattijuana_previews.py")
	if not _check(mattijuana_prep_source.contains("strip.alpha_composite(canvas,(i*frame_size,0))") and not mattijuana_prep_source.contains("strip.alpha_composite(canvas,(i*FRAME,0))") and mattijuana_preview_source.contains("generated 320px frame") and mattijuana_preview_source.contains("bbox[2] >= frame_size"), "Matt-ijuana's 320px animation cells must be laid out at the correct interval and validated against clipping."): return
	if not _check(mattijuana_prep_source.contains("DEMON_ROW3_SPLIT_X = 700") and mattijuana_prep_source.contains('if label=="demon" and r==2:') and mattijuana_preview_source.contains('name == "monster_attack" and i == 2') and mattijuana_preview_source.contains("bbox[2] - bbox[0] < 240"), "The demon attack extraction must preserve the overhanging third pose and reject a clipped regression."): return
	var monster_attack_texture := load("res://images/sprites/mattijuana_monster_attack.png") as Texture2D
	var monster_attack_image := monster_attack_texture.get_image()
	var monster_attack_frame_3 := Image.create(320, 320, false, Image.FORMAT_RGBA8)
	var monster_attack_frame_4 := Image.create(320, 320, false, Image.FORMAT_RGBA8)
	monster_attack_frame_3.blit_rect(monster_attack_image, Rect2i(640, 0, 320, 320), Vector2i.ZERO)
	monster_attack_frame_4.blit_rect(monster_attack_image, Rect2i(960, 0, 320, 320), Vector2i.ZERO)
	var attack_frame_3_bounds := monster_attack_frame_3.get_used_rect()
	var attack_frame_4_bounds := monster_attack_frame_4.get_used_rect()
	if not _check(attack_frame_3_bounds.size.x >= 240 and attack_frame_4_bounds.position.x >= 60, "Demon attack frames 3 and 4 must not crop the extended hand or carry its fragments into the next pose."): return
	for monster_strip in [{"file": "mattijuana_monster_idle.png", "frames": 2}, {"file": "mattijuana_monster_walk.png", "frames": 6}, {"file": "mattijuana_monster_attack.png", "frames": 6}, {"file": "mattijuana_monster_fire_breath.png", "frames": 3}, {"file": "mattijuana_monster_recovery.png", "frames": 3}]:
		var monster_texture := load("res://images/sprites/" + str(monster_strip["file"])) as Texture2D
		if not _check(monster_texture != null and monster_texture.get_width() == int(monster_strip["frames"]) * 320 and monster_texture.get_height() == 320, "Matt-ijuana monster animation strip has incorrect frame dimensions: " + str(monster_strip["file"])): return
	if not _check(matt_cleanup_block.contains("mattijuana_boss.free()") and matt_cleanup_block.contains("mattijuana_boss_state = \"inactive\"") and menu_cleanup_block.contains("_clear_mattijuana_encounter(true)") and waiting_block.contains("_clear_mattijuana_encounter(true)") and waiting_block.contains("Vector2(110.0, 360.0)") and davy_script_text.contains("if mattijuana_boss_state != \"waiting\" or not rivals.is_empty()"), "Continue must synchronously clear the previous Matt-ijuana encounter, and every playground entry must recreate him at the upper-left waiting point until the final regular enemy is defeated."): return
	var matt_entrance_start := davy_script_text.find("func _begin_mattijuana_entrance()")
	var matt_entrance_end := davy_script_text.find("func _transition_mattijuana_to_joint()", matt_entrance_start)
	var matt_entrance_block := davy_script_text.substr(matt_entrance_start, matt_entrance_end - matt_entrance_start)
	if not _check(davy_script_text.contains("const MATTIJUANA_ENTRANCE_START_SCALE := 0.22") and davy_script_text.contains("const MATTIJUANA_HUMAN_FIGHT_SCALE := 0.62") and waiting_block.contains("MATTIJUANA_ENTRANCE_START_SCALE") and waiting_block.contains("128.0 * (MATTIJUANA_HUMAN_FIGHT_SCALE - MATTIJUANA_ENTRANCE_START_SCALE)") and matt_entrance_block.contains("create_tween().bind_node(mattijuana_boss)") and matt_entrance_block.contains('tween_property(mattijuana_boss_visual, "scale", Vector2(MATTIJUANA_HUMAN_FIGHT_SCALE, MATTIJUANA_HUMAN_FIGHT_SCALE), duration)') and matt_entrance_block.contains('tween_property(mattijuana_boss_visual, "position:y", -105.0, duration)') and davy_script_text.contains("mattijuana_boss_visual.scale = Vector2(0.62, 0.62)"), "Matt-ijuana must scale smoothly from distant park perspective to the exact human combat scale, keep his feet grounded, and bind the approach tween to the boss lifetime."): return
	if not _check(ResourceLoader.exists("res://images/10_Angel With The Scabbed Wings.mp3"), "Matt-ijuana's supplied entrance soundtrack is missing."): return
	if not _check(davy_script_text.contains("func _transition_mattijuana_to_joint") and davy_script_text.contains("func _transition_mattijuana_to_monster") and davy_script_text.contains("func _show_mattijuana_fire_breath") and davy_script_text.contains("func _finish_mattijuana_encounter") and davy_script_text.contains("mattijuana_boss_state in [\"human_fight\", \"joint_fight\", \"monster_fight\"]"), "Matt-ijuana must have three connected combat phases, fire breath, and a victory sequence."): return
	var matt_boss_source_text := FileAccess.get_file_as_string("res://scripts/main.gd")
	var matt_boss_update_start := matt_boss_source_text.find("func _update_mattijuana_boss(")
	var matt_boss_update_end := matt_boss_source_text.find("func _finish_mattijuana_encounter(", matt_boss_update_start)
	var matt_boss_update_block := matt_boss_source_text.substr(matt_boss_update_start, matt_boss_update_end - matt_boss_update_start)
	if not _check(matt_boss_update_block.contains("MONSTER_FIRE_MAX_RANGE := 110.0") and matt_boss_update_block.contains("MONSTER_FIRE_DEPTH_RANGE := 18.0") and matt_boss_update_block.contains("var preferred_distance := 76.0") and matt_boss_update_block.contains("absf(dx) <= 82.0") and not matt_boss_update_block.contains("else 145.0") and matt_boss_update_block.contains("absf(dx) <= MONSTER_FIRE_MAX_RANGE") and not matt_boss_update_block.contains("absf(dx) <= 235.0"), "Demon fire damage must stay inside its bounded lane and must not be overridden by another animation."): return
	if not _check(matt_monster_fire.source_code.contains("const FRAME_COUNT := 3"), "The standalone demon fire-breath player must include all three authored frames."): return
	for phone_asset in ["scene 1.jpeg", "scene 2.jpeg", "1 ringing phone.mp3", "2 Gil phone answer.mp3", "3 Johnny Phone.mp3", "4 Gil Phone.mp3"]:
		if not _check(ResourceLoader.exists("res://images/john_gil_cinematic/" + phone_asset), "Post-boss phone cinematic asset missing: " + phone_asset): return
	if not _check(davy_script_text.contains("func _show_mattijuana_victory_cutscene") and davy_script_text.contains("MATTIJUANA_VICTORY_IMAGE") and davy_script_text.contains("MATTIJUANA_VICTORY_AUDIO") and davy_script_text.contains("MATTIJUANA_VICTORY_DIALOGUE") and davy_script_text.contains("JohnnyCarnivalRollingFog") and davy_script_text.contains("func _play_post_boss_phone_cinematic") and davy_script_text.contains("POST_BOSS_PHONE_RING") and davy_script_text.contains("POST_BOSS_PHONE_GIL_ANSWER") and davy_script_text.contains("POST_BOSS_PHONE_JOHNNY_LINE") and davy_script_text.contains("POST_BOSS_PHONE_GIL_REPLY") and davy_script_text.contains("STRETCH_KEEP_ASPECT_COVERED") and davy_script_text.contains("GilBedroomSmoke") and davy_script_text.contains("JohnnyCarnivalEmbers") and davy_script_text.contains("func _set_phone_speaker_focus") and davy_script_text.contains("0.52 if gil_active"), "Post-boss cinematic must play all four supplied audio tracks in order, fill the viewport, and add independent speaker/atmosphere treatments."): return
	for asset_name in ["davy_human_walk.png", "davy_human_idle.png", "davy_human_attack.png", "davy_human_fall.png", "davy_human_entrance.png", "davy_transformation.png", "davy_octopus_walk.png", "davy_octopus_attack.png"]:
		if not _check(ResourceLoader.exists("res://images/sprites/" + asset_name), "Davy Jones animation asset missing: " + asset_name): return
	if not _check(ResourceLoader.exists("res://images/Davy Jones.mp3") and davy_script_text.contains('const DAVY_INTRO_VOICE := preload("res://images/Davy Jones.mp3")') and davy_script_text.contains("Johnny Redeye, you little bitch! You think you can just waltz in my neighbourhood and use the secret path leading to Woodlawn Park? I don't think so. Not on my watch. You think this octopus is for show? I'm gonna send you to Davy Jones's locker, bitch!") and not davy_script_text.contains("heygen-speech.wav") and not davy_script_text.contains("Ha ha ha, did you really think"), "Davy Jones must use the newly supplied MP3 and approved replacement dialogue, not the old intro."): return
	var davy_visual_script := load("res://scripts/davy_jones_visual.gd") as GDScript
	var davy_death_audio := load("res://images/Davy Death.mp3") as AudioStream
	if not _check(davy_death_audio != null and davy_death_audio.get_length() > 0.0, "Davy's final defeat sound must exist and expose a valid duration."): return
	var reverse_test_visual := Sprite2D.new()
	reverse_test_visual.set_script(davy_visual_script)
	game.add_child(reverse_test_visual)
	reverse_test_visual.set_process(false)
	var transform_frame_count := int(reverse_test_visual.call("get_animation_frame_count", "transformation"))
	reverse_test_visual.call("play_animation_reversed", "transformation", 4.0)
	if not _check(transform_frame_count > 1 and int(reverse_test_visual.get("frame_index")) == transform_frame_count - 1, "Davy's reverse transformation must begin on the final authored octopus-form frame."): return
	for _frame in range(transform_frame_count):
		reverse_test_visual.call("_process", 0.26)
	if not _check(bool(reverse_test_visual.get("finished")) and int(reverse_test_visual.get("frame_index")) == 0, "Davy's reverse transformation must finish on the original human-form frame without looping."): return
	reverse_test_visual.call("play_animation", "transformation", 4.0, false)
	reverse_test_visual.call("_process", 0.26)
	var forward_frame_before_repeat := int(reverse_test_visual.get("frame_index"))
	reverse_test_visual.call("play_animation", "transformation", 4.0, false)
	if not _check(forward_frame_before_repeat == 1 and int(reverse_test_visual.get("frame_index")) == forward_frame_before_repeat, "Existing forward animation calls must not restart an already-running animation."): return
	reverse_test_visual.queue_free()
	if not _check(davy_script_text.contains('const DAVY_DEATH_AUDIO := preload("res://images/Davy Death.mp3")') and davy_script_text.contains('davy_boss_state = "octopus_defeat_transform"') and davy_script_text.contains('boss_visual.call("play_animation_reversed", "transformation", 4.0)') and davy_script_text.contains('davy_boss_state == "octopus_defeat_fall"') and davy_script_text.contains('fall_fps = float(fall_frame_count) / audio_duration') and davy_script_text.contains('davy_death_audio_finished') and davy_script_text.contains('davy_death_impact_frame_presented') and davy_script_text.contains('visual.call("play_animation", "human_fall", fall_fps, false)'), "Davy's final defeat must reverse-transform, play the human fall with duration-matched death audio, and wait for both endpoints before transitioning."): return
	if not _check(davy_visual_script != null and davy_visual_script.source_code.contains('"human_idle": preload("res://images/sprites/davy_human_idle.png")') and davy_script_text.contains('visual.call("play_animation", "human_idle", 2.4, true)') and davy_script_text.contains('davy_boss.get_child(0).call("play_animation", "side_walk", 7.0, true)'), "Davy must settle into the authored standing idle during his spoken introduction and resume walking only when the fight starts."): return
	if not _check(ResourceLoader.exists("res://images/01 - Falling Apart (Prologue).ogg"), "Davy Jones boss music is missing."): return
	if not _check(davy_script_text.contains("davy_human_hits_since_knockdown = 0") and davy_script_text.contains("davy_boss_health = 10"), "Davy human knockdown cadence and ten-hit health must reset cleanly for every encounter."): return
	if not _check(davy_script_text.contains("boss_hud_layer.visible = false") and davy_script_text.contains("_set_davy_boss_hud_visible(true)") and davy_script_text.contains("if is_instance_valid(davy_boss_hud_layer):") and davy_script_text.contains("davy_boss_hud_layer.queue_free()") and not davy_script_text.contains('BONK! WATCH OUT FOR THE OTHER KIDS!'), "Davy's name and health HUD must only appear during the active fight, be freed on defeat or encounter reset, and the legacy hit warning must be removed."): return
	if not _check(davy_script_text.contains("func _begin_davy_boss_encounter") and davy_script_text.contains("rivals.is_empty()") and davy_script_text.contains("davy_boss_health = 10") and davy_script_text.contains('davy_boss_health_bar.call("update_health", davy_boss_health, davy_boss_phase, 12)') and davy_script_text.contains("davy_boss_health = 12") and davy_script_text.contains('davy_boss_state = "human_defeat_fall"') and davy_script_text.contains('davy_boss_state == "human_defeat_fall"') and davy_script_text.contains("davy_human_hits_since_knockdown % 3 == 0") and davy_script_text.contains("set_entrance_depth") and davy_script_text.contains("davy_boss_health <= 0") and davy_script_text.contains("func _restore_davy_music_after_victory") and davy_script_text.contains("music_player.play(davy_saved_music_position)") and davy_script_text.contains("music_player.stream = DAVY_BOSS_MUSIC") and davy_script_text.contains("music_player.volume_db = DAVY_DIALOGUE_MUSIC_VOLUME_DB") and davy_script_text.contains("func _on_davy_voice_finished") and davy_script_text.contains('davy_boss_state = "fight"'), "Davy Jones must have ten human hits, twelve fresh octopus hits, complete the human fall before transformation, and preserve the existing music handoffs."): return
	for expected_lives in [2, 1, 0]:
		if not _check(bool(game.call("_lose_life_or_end_run")) and int(game.get("player_lives")) == expected_lives, "Each of the first three depleted heart sets must consume one life, including the transition to zero, and allow recovery."): return
		game.call("_reset_player_health")
		if not _check(int(game.get("player_health")) == 5 and not bool(game.get("game_over_pending")), "Every life loss, including the final life dropping to zero, must restore all five hearts without ending the run."): return
	game.set("player_health", 0)
	if not _check(not bool(game.call("_lose_life_or_end_run")) and int(game.get("player_lives")) == 0 and bool(game.get("game_over_pending")), "Only depleting the restored heart set while already at zero lives may enter game-over."): return
	game.set("player_lives", 3)
	game.set("game_over_pending", false)
	var title_art := title_layer.find_child("TitleArtwork", true, false) as TextureRect
	if not _check(title_art != null and title_art.texture.resource_path == "res://images/Gemini_Generated_Image_p080dtp080dtp080.jpeg" and title_art.texture.get_width() > 1000 and title_art.texture.get_height() > 400, "The newly supplied Johnny Redeye title artwork must be installed."): return
	var art_ratio := float(title_art.texture.get_width()) / float(title_art.texture.get_height())
	var displayed_ratio := title_art.size.x / maxf(title_art.size.y, 1.0)
	var visible_size: Vector2 = (game as Node2D).get_viewport_rect().size
	# The artwork rect is uniformly scaled to cover the viewport. Its ratio must
	# match the source, while its overscan is clipped by the display edges.
	if not _check(absf(art_ratio - displayed_ratio) < 0.01, "Title artwork must preserve the supplied image aspect ratio."): return
	if not _check(title_art.size.x >= visible_size.x - 1.0 and title_art.size.y >= visible_size.y - 1.0 and title_art.position.x <= 1.0 and title_art.position.y <= 1.0, "Title artwork must cover the screen without side-fill or empty margins."): return
	var backdrop := title_layer.find_child("TitleArtworkBackdrop", true, false) as TextureRect
	if not _check(backdrop == null and title_art.material == null, "The supplied artwork must render directly without a blurred or stretched backdrop."): return
	var sword_glow := title_layer.find_child("TitleSwordGlow", true, false) as ColorRect
	var sword_material := sword_glow.material as ShaderMaterial if sword_glow != null else null
	if not _check(sword_material != null and sword_material.shader.code.contains("blend_add") and sword_material.shader.code.contains("0.68 + pulse * 0.27") and sword_material.shader.code.contains("blade_d") and sword_material.shader.code.contains("vec2(0.540, 0.530)") and sword_material.shader.code.contains("vec2(0.570, 0.485)") and sword_material.shader.code.contains("vec2(0.596, 0.435)") and sword_material.shader.code.contains("vec2(0.620, 0.375)") and sword_material.shader.code.contains("vec2(0.642, 0.310)") and sword_material.shader.code.contains("ground_bloom") and not sword_material.shader.code.contains("ring_glow") and not sword_material.shader.code.contains("ring_halo") and not sword_material.shader.code.contains("ring_distance") and not sword_material.shader.code.contains("title_texture") and not sword_material.shader.code.contains("SCREEN_UV") and title_art.material == null, "Sword ember must track the inspected blade centerline from tip to crossguard, keep the supplied art opaque, and avoid drawing a second fire ring."): return
	var logo_glow := title_layer.find_child("TitleLogoFireGlow", true, false) as ColorRect
	var logo_material := logo_glow.material as ShaderMaterial if logo_glow != null else null
	if not _check(logo_material != null and logo_material.shader.code.contains("gold_mask") and logo_material.shader.code.contains("blend_add") and logo_material.shader.code.contains("subtitle_halo") and logo_material.shader.code.contains("letter_glow") and logo_material.shader.code.contains("title_texture") and logo_material.get_shader_parameter("title_texture") == title_art.texture, "Title illumination must sample the new artwork's gold lettering."): return
	var haze := title_layer.find_child("TitleAtmosphericHaze", true, false) as ColorRect
	var light_spill := title_layer.find_child("TitlePracticalLightSpill", true, false) as ColorRect
	var embers := title_layer.find_child("TitleRisingEmbers", true, false) as CPUParticles2D
	var smoke := title_layer.find_child("TitleDriftingSmoke", true, false) as CPUParticles2D
	if not _check(haze != null and haze.material is ShaderMaterial and (haze.material as ShaderMaterial).shader.code.contains("wisps") and light_spill != null and light_spill.material is ShaderMaterial and (light_spill.material as ShaderMaterial).shader.code.contains("moon"), "The title screen must include animated haze and practical-light spill."): return
	if not _check(embers != null and embers.emitting and embers.amount >= 35 and smoke != null and smoke.emitting and smoke.amount >= 10, "The title screen must include animated ember and smoke particle layers."): return
	var viewport_size: Vector2 = game.get_viewport().get_visible_rect().size
	var art_rect := Rect2(title_art.position, title_art.size)
	var expected_hitboxes := [
		["NewGameHitbox", 0.708, 0.445, 0.866, 0.520],
		["ContinueHitbox", 0.708, 0.530, 0.866, 0.605],
		["SettingsHitbox", 0.708, 0.615, 0.866, 0.690],
		["ExitGameHitbox", 0.708, 0.700, 0.866, 0.765]
	]
	for expected in expected_hitboxes:
		var hitbox := title_layer.find_child(str(expected[0]), true, false) as Button
		var expected_top_left: Vector2 = game.call("_title_art_anchor", art_rect, viewport_size, float(expected[1]), float(expected[2]))
		var expected_bottom_right: Vector2 = game.call("_title_art_anchor", art_rect, viewport_size, float(expected[3]), float(expected[4]))
		if not _check(hitbox != null and is_equal_approx(hitbox.anchor_left, expected_top_left.x) and is_equal_approx(hitbox.anchor_top, expected_top_left.y) and is_equal_approx(hitbox.anchor_right, expected_bottom_right.x) and is_equal_approx(hitbox.anchor_bottom, expected_bottom_right.y) and hitbox.modulate.a == 0.0, "Invisible title hitbox must remain aligned to the corresponding artwork label: " + str(expected[0])): return

	var title_voice := game.get("title_sting_player") as AudioStreamPlayer
	if not _check(ResourceLoader.exists("res://images/title_screen_voice.mp3") and title_voice != null and title_voice.stream != null and title_voice.stream.resource_path == "res://images/title_screen_voice.mp3" and title_voice.playing and title_voice.name == "TitleScreenVoiceoverPlayer", "The title-screen voiceover must start automatically as a one-shot when the title screen first loads."): return
	if not _check(game.get_script().source_code.contains("func _play_title_screen_voice_once()") and game.get_script().source_code.contains("_play_title_screen_voice_once()") and not game.get_script().source_code.contains("title_sting_player.finished.connect"), "The title-screen voiceover must not loop or be re-triggered by title-screen return routes."): return
	var title_music := game.get("music_player") as AudioStreamPlayer
	if not _check(title_music != null and title_music.stream != null, "Title music missing."): return
	var title_script := game.get_script() as GDScript
	if not _check(is_equal_approx(title_music.volume_db, -18.0), "Title music must sit below the title click sound."): return
	if not _check(title_script.source_code.contains("const TITLE_CLICK_VOLUME_DB := -2.0") and title_script.source_code.contains("await sfx_player.finished") and not title_script.source_code.contains("create_timer(0.05)"), "Title buttons must play the complete louder click sound and transition immediately afterward."): return
	if not _check(title_script.source_code.contains('slot_button.pressed.connect(_run_title_button_action.bind(slot_button, Callable(self, "_on_save_slot_selected").bind(i, for_new_game)))') and title_script.source_code.contains("_run_title_button_action(new_game, _start_new_game)") and title_script.source_code.contains("_run_title_button_action(continue_game, _continue_game)") and title_script.source_code.contains("_run_title_button_action(settings, _open_settings)") and title_script.source_code.contains("_run_title_button_action(exit_game, _exit_game)"), "All four title buttons must use the shared audio-then-action handler."): return

	game.call("_start_new_game")
	await get_tree().process_frame
	var intro_layer: CanvasLayer = game.get("intro_layer")
	var intro_audio := game.get("intro_audio_player") as AudioStreamPlayer
	if not _check(intro_layer != null and intro_layer.name == "CinematicIntroLayer" and intro_audio != null and intro_audio.stream != null and bool(game.get("intro_active")), "New Game must play the supplied cinematic intro before Mission Select."): return
	var intro_current := intro_layer.find_child("IntroImageCurrent", true, false) as TextureRect
	var intro_loading_text := intro_layer.find_child("LoadingText", true, false) as Label
	var intro_flame_spinner := intro_layer.find_child("LoadingFlameSpinner", true, false) as Control
	var intro_progress := intro_layer.find_child("IntroProgressFill", true, false) as ColorRect
	if not _check(intro_current != null and intro_current.texture.resource_path == "res://images/intro_assets/Intro1.jpg" and intro_loading_text != null and intro_loading_text.text == "LOADING" and intro_flame_spinner != null and intro_flame_spinner.get_class() == "Control" and intro_progress != null and intro_layer.find_child("IntroLoadingGraphic", true, false) == null, "Cinematic intro must show the first supplied image, native LOADING text, animated flame spinner and progress bar without the old loading artwork."): return
	if not _check(intro_layer.find_child("IntroAtmosphericHaze", true, false) != null and intro_layer.find_child("IntroPracticalLightSpill", true, false) != null and intro_layer.find_child("TitleRisingEmbers", true, false) != null and intro_layer.find_child("TitleDriftingSmoke", true, false) != null, "Cinematic intro must carry over the title screen's haze, light spill, embers and smoke."): return
	game.call("_finish_intro_sequence")
	await get_tree().create_timer(0.55).timeout
	var stage_select: CanvasLayer = game.get("stage_select_layer")
	if not _check(stage_select != null and game.get("map_layer") == null and not bool(game.get("game_started")) and game.get("intro_layer") == null, "New Game must open Stage Select after the cinematic intro finishes."): return
	var stage_art := stage_select.find_child("StageSelectArtwork", true, false) as TextureRect
	var stage_select_heading := stage_select.find_child("StageSelectHeading", true, false) as Label
	var stage_button := stage_select.find_child("WoodlawnSuburbsStageButton", true, false) as Button
	var stage_glow := stage_select.find_child("StageSelectSubtitleGlow", true, false) as ColorRect
	var stage_viewport: Vector2 = game.get_viewport().get_visible_rect().size
	if not _check(stage_art != null and stage_art.texture.resource_path == "res://images/stage select screen.jpeg" and stage_art.stretch_mode == TextureRect.STRETCH_SCALE, "Stage Select must use the original supplied panorama without distorting its proportions."): return
	var stage_ratio := float(stage_art.texture.get_width()) / maxf(float(stage_art.texture.get_height()), 1.0)
	var stage_display_ratio := stage_art.size.x / maxf(stage_art.size.y, 1.0)
	if not _check(absf(stage_ratio - stage_display_ratio) < 0.01, "Stage Select background must preserve the original image aspect ratio."): return
	if not _check(stage_select_heading != null and stage_select_heading.text == "STAGE SELECT" and stage_select_heading.position.x > stage_viewport.x * 0.50 and stage_button != null and stage_button.text == "STAGE 1 – WOODLAWN SUBURBS" and stage_button.position.x > stage_viewport.x * 0.50, "Stage Select heading and stage name must use the approved right-side hierarchy."): return
	if not _check(stage_select.find_child("StageSelectPanel", true, false) == null and stage_glow != null and stage_glow.material is ShaderMaterial and (stage_glow.material as ShaderMaterial).shader.code.contains("sin(TIME"), "Stage Select must have no menu box and must use a soft animated white selection glow."): return
	if not _check(stage_button.flat and stage_button.get_theme_stylebox("normal") is StyleBoxEmpty and stage_button.get_theme_stylebox("hover") is StyleBoxEmpty and stage_button.get_theme_stylebox("pressed") is StyleBoxEmpty, "Stage selection must be a text-only interactive element without a button panel or border."): return
	if not _check(game.get_script().source_code.contains('const TITLE_CLICK_SOUND := preload("res://images/freesound_community-game-start-6104.mp3")') and game.get_script().source_code.contains('_run_title_button_action(stage_button, Callable(self, "_on_stage_selected").bind("woodlawn_suburbs"))'), "Selecting Stage 1 must reuse the exact existing briefing-screen click audio path."): return
	# Stage Two must be unavailable before Matt-ijuana is defeated, then
	# use the uploaded map and the same Stage Select / Mission Select presentation.
	var stage_two_button := stage_select.find_child("StageTwoButton", true, false) as Button
	if not _check(stage_two_button != null and stage_two_button.disabled and stage_two_button.text == "STAGE 2 — DEATH DRIVE — LOCKED" and not bool(game.get("active_slot_unlocked_stage2")), "Stage 2 must remain visibly locked until Matt-ijuana is defeated."): return
	if not _check(ResourceLoader.exists("res://images/Stage 2 map.jpg") and davy_script_text.contains('const STAGE_TWO_MAP_IMAGE := preload("res://images/Stage 2 map.jpg")') and davy_script_text.contains("active_slot_unlocked_stage2 = true") and davy_script_text.contains('cfg.set_value(section, "unlocked_stage2", active_slot_unlocked_stage2)'), "Stage 2 map asset and persistent boss-defeat unlock must be wired into the game."): return
	game.set("active_slot_unlocked_stage2", true)
	game.call("_show_stage_select_screen")
	await get_tree().process_frame
	stage_select = game.get("stage_select_layer")
	stage_two_button = stage_select.find_child("StageTwoButton", true, false) as Button
	if not _check(stage_two_button != null and not stage_two_button.disabled and stage_two_button.text == "STAGE 2 — DEATH DRIVE" and stage_two_button.flat and stage_two_button.get_theme_stylebox("normal") is StyleBoxEmpty and stage_two_button.get_theme_stylebox("hover") is StyleBoxEmpty and stage_two_button.get_theme_stylebox("pressed") is StyleBoxEmpty, "Unlocked Stage 2 must use the same text-only presentation as Stage 1."): return
	game.call("_on_stage_selected", "stage_two")
	await get_tree().process_frame
	var stage_two_map_layer := game.get("map_layer") as CanvasLayer
	var stage_two_map_art := stage_two_map_layer.find_child("StageTwoMapArtwork", true, false) as TextureRect
	var stage_two_header_location := stage_two_map_layer.find_child("MissionSelectLocationTitle", true, false) as Label
	if not _check(stage_two_map_layer != null and stage_two_map_art != null and stage_two_map_art.texture.resource_path == "res://images/Stage 2 map.jpg" and stage_two_header_location != null and stage_two_header_location.text == "DEATH DRIVE" and stage_two_map_layer.get_node_or_null("JohnHouseCheckpointMarker") == null and stage_two_map_layer.get_node_or_null("McRaeCheckpointMarker") == null, "Selecting Stage 2 must display its own map and header without Stage 1 checkpoint markers."): return
	var stage_two_marker := stage_two_map_layer.find_child("StageTwoMissionOneMarker", true, false) as TextureRect
	var stage_two_hitbox := stage_two_map_layer.find_child("StageTwoMissionOneHitbox", true, false) as Button
	if not _check(davy_script_text.contains("hitbox.pressed.connect(_play_map_click)\n\thitbox.pressed.connect(_show_stage_two_mission_one_briefing)") and stage_two_marker != null and is_equal_approx(stage_two_marker.anchor_left, 0.873) and is_equal_approx(stage_two_marker.anchor_right, 0.943) and is_equal_approx(stage_two_marker.anchor_top, 0.1625) and is_equal_approx(stage_two_marker.anchor_bottom, 0.3025) and stage_two_hitbox != null and is_equal_approx(stage_two_hitbox.anchor_left, 0.83) and is_equal_approx(stage_two_hitbox.anchor_right, 0.99) and is_equal_approx(stage_two_hitbox.anchor_top, 0.12) and is_equal_approx(stage_two_hitbox.anchor_bottom, 0.35) and stage_two_hitbox.is_connected("pressed", game._show_stage_two_mission_one_briefing), "Stage 2 Mission 1 must have a pulsing first X marker that opens the briefing."): return
	for stage_two_asset in ["Stage 2 cinematic cutscene.jpg", "Stage 2 mission brief .jpg", "stage 2 cutscene cinematic.mp3"]:
		if not _check(ResourceLoader.exists("res://images/stage2_mission1_assets/" + stage_two_asset), "Stage 2 Mission 1 supplied asset missing: " + stage_two_asset): return
	if not _check(davy_script_text.contains("func _start_stage_two_opening_cinematic") and davy_script_text.contains("func _on_stage_two_cinematic_audio_finished") and davy_script_text.contains("func _show_stage_two_mission_one_briefing") and davy_script_text.contains("Make your way from Woodlawn Park to meet with Al at Toke Cannabis.") and davy_script_text.contains("STAGE 2  —  DEATH DRIVE") and davy_script_text.contains("CLICK HERE TO BEGIN MISSION") and davy_script_text.contains("STAGE_TWO_OPENING_CUTSCENE_DIALOGUE") and davy_script_text.contains("STAGE 2 — OPENING SCENE | GIL") and davy_script_text.contains("StageTwoCutsceneDialoguePanel") and davy_script_text.contains("func _run_stage2_pipeline_one_preload()") and davy_script_text.contains("stage2_pipeline_one_ready") and davy_script_text.contains("_await_stage2_resource_paths") and not davy_script_text.contains("create_cutscene_atmosphere_material(true, 1.0, true)") and davy_script_text.contains("_create_transition_briefing_panel(") and davy_script_text.contains("hitbox.pressed.connect(_show_stage_two_mission_one_briefing)") and davy_script_text.contains("_start_stage2_driving()"), "Stage 2 briefing-to-cinematic-to-driving sequence, shared popup/button template, or approved copy is missing."): return
	game.call("_show_stage_two_mission_one_briefing")
	await get_tree().process_frame
	var mission_one_briefing_start := davy_script_text.find("func _show_stage_two_mission_one_briefing()")
	var mission_one_briefing_end := davy_script_text.find("\nfunc ", mission_one_briefing_start + 8)
	var mission_one_briefing_block := davy_script_text.substr(mission_one_briefing_start, mission_one_briefing_end - mission_one_briefing_start)
	var stage_two_draw_start := davy_script_text.find("func _draw_stage2_driving() -> void:")
	var stage_two_draw_end := davy_script_text.find("\nfunc ", stage_two_draw_start + 8)
	var stage_two_draw_block := davy_script_text.substr(stage_two_draw_start, stage_two_draw_end - stage_two_draw_start)
	if not _check(game.get("stage2_blended_panorama") == null and mission_one_briefing_block.contains("stage2_blended_panorama = null") and not mission_one_briefing_block.contains("_build_stage2_blended_panorama()") and not stage_two_draw_block.contains("_build_stage2_blended_panorama()") and davy_script_text.contains("# Reuse the panorama and atmosphere prepared behind the opening cinematic."), "Mission One panorama must be built only by Pipeline One; the briefing and draw callback must not launch an unawaited fallback build."): return
	var stage_two_briefing := game.get("splash_layer") as CanvasLayer
	var stage_two_objective := stage_two_briefing.find_child("StageObjective", true, false) as Label if stage_two_briefing != null else null
	var stage_two_start_button := stage_two_briefing.find_child("StageBeginButton", true, false) as Button if stage_two_briefing != null else null
	if not _check(stage_two_briefing != null and stage_two_briefing.name == "StageTwoMissionOneBriefing" and stage_two_briefing.find_child("StageTwoBriefingArtwork", true, false) != null and stage_two_objective != null and stage_two_objective.text == "Make your way from Woodlawn Park to meet with Al at Toke Cannabis." and stage_two_start_button != null and stage_two_start_button.text == "CLICK HERE TO BEGIN MISSION", "Stage 2 Mission 1 briefing must appear first with the approved objective and start button."): return
	game.call("_start_stage_two_opening_cinematic")
	await get_tree().process_frame
	var pipeline_one_wait_frames := 0
	while not bool(game.get("stage2_pipeline_one_ready")) and not bool(game.get("stage2_pipeline_one_failed")) and pipeline_one_wait_frames < 1200:
		await get_tree().process_frame
		pipeline_one_wait_frames += 1
	var pipeline_one_start := davy_script_text.find("func _run_stage2_pipeline_one_preload()")
	var pipeline_one_end := davy_script_text.find("\nfunc ", pipeline_one_start + 8)
	var pipeline_one_block := davy_script_text.substr(pipeline_one_start, pipeline_one_end - pipeline_one_start)
	var stage_two_cinematic := game.get("stage_two_cutscene_layer") as CanvasLayer
	var stage_two_audio := game.get("stage_two_cutscene_audio_player") as AudioStreamPlayer
	var prebuilt_hud := game.get("stage2_drive_hud") as CanvasLayer
	var prebuilt_truck_layer := game.get("stage2_truck_layer") as CanvasLayer
	var prebuilt_clown_layer := game.get("stage2_drive_clown_layer") as Node2D
	var prebuilt_menu_layer := game.get("stage2_menu_layer") as CanvasLayer
	if not _check(game.get("splash_layer") == null and stage_two_cinematic != null and stage_two_cinematic.name == "StageTwoOpeningCinematic" and stage_two_cinematic.find_child("StageTwoCinematicArtwork", true, false) != null and stage_two_audio != null and stage_two_audio.stream.resource_path == "res://images/stage2_mission1_assets/stage 2 cutscene cinematic.mp3" and prebuilt_hud != null and prebuilt_truck_layer != null and prebuilt_clown_layer != null and prebuilt_menu_layer != null and not prebuilt_hud.visible and not prebuilt_truck_layer.visible and not prebuilt_clown_layer.visible and not prebuilt_menu_layer.visible and game.get("stage2_truck_root") != null and game.get("stage2_drive_clowns").size() >= 12 and bool(game.get("stage2_pipeline_one_started")) and bool(game.get("stage2_pipeline_one_ready")) and (game.get("stage2_pipeline_one_golden_textures") as Dictionary).size() == 4 and pipeline_one_block.contains("res://images/Golden Variety Cut Scene 4.jpg") and pipeline_one_block.contains("res://images/mission 2 brief.jpg") and pipeline_one_block.contains('STAGE2_STREET_1 = load("res://images/Street 1.jpg") as Texture2D') and pipeline_one_block.contains("await _build_stage2_blended_panorama()") and not pipeline_one_block.contains("Pig 1.png") and not pipeline_one_block.contains("Woodlawn 1.jpg") and not davy_script_text.contains('preload("res://images/Street 1.jpg")') and not davy_script_text.contains('preload("res://images/Pig 1.png")') and not davy_script_text.contains('preload("res://images/Woodlawn 1.jpg")') and not is_instance_valid(game.get("stage2_police_layer")), "Gil's cinematic must prepare Mission One, all four Golden Variety stills and the next briefing, without preloading Mission Two driving or police."): return
	game.call("_on_stage_two_cinematic_audio_finished")
	if not _check(stage_two_cinematic != null and not stage_two_cinematic.visible, "Gil's cinematic artwork must be hidden synchronously as soon as its audio-finished signal fires."): return
	await get_tree().process_frame
	if not _check(game.get("stage_two_cutscene_layer") == null and game.get("splash_layer") == null and bool(game.get("stage2_driving_active")) and prebuilt_hud.visible and prebuilt_truck_layer.visible and prebuilt_clown_layer.visible and prebuilt_menu_layer.visible and game.get("stage2_truck_root") != null and game.get("stage2_drive_clowns").size() >= 12 and not davy_script_text.contains("STAGE 2 TEST DRIVE") and not davy_script_text.contains("EXIT TEST"), "Finishing Gil's cinematic must reveal the already-built truck, clown wave, HUD and menu immediately, with no loading blank or test shortcuts."): return
	
	var stage_two_menu_layer := game.get("stage2_menu_layer") as CanvasLayer
	var stage_two_menu_button := stage_two_menu_layer.find_child("Stage2DrivingHamburgerButton", true, false) as Button if stage_two_menu_layer != null else null
	var stage_two_dropdown := stage_two_menu_layer.find_child("Stage2DrivingDropdownPanel", true, false) as PanelContainer if stage_two_menu_layer != null else null
	var stage_two_menu_contents := stage_two_dropdown.get_child(0) as VBoxContainer if stage_two_dropdown != null else null
	if not _check(stage_two_menu_layer != null and stage_two_menu_layer.layer > int(game.get("stage2_truck_layer").layer) and stage_two_menu_button != null and stage_two_menu_button.position == Vector2(32, 24) and stage_two_dropdown != null and stage_two_dropdown.position == Vector2(32, 74) and stage_two_menu_contents != null and stage_two_menu_contents.get_child_count() == 3 and (stage_two_menu_contents.get_child(0) as Button).text == "RETURN TO TITLE SCREEN" and (stage_two_menu_contents.get_child(1) as Button).text == "RETURN TO STAGE SELECT" and (stage_two_menu_contents.get_child(2) as Button).text == "RETURN TO MISSION SELECT" and not stage_two_dropdown.visible, "Stage 2 driving must include the Stage One top-left dropdown above the truck, with all three navigation actions in the established order."): return
	stage_two_menu_button.emit_signal("pressed")
	if not _check(stage_two_dropdown.visible, "The Stage 2 hamburger control must open its dropdown panel."): return
	stage_two_menu_button.emit_signal("pressed")
	if not _check(not stage_two_dropdown.visible, "The Stage 2 hamburger control must close its dropdown panel."): return
	var stage_two_clown_layer := game.get("stage2_drive_clown_layer") as Node2D
	var stage_two_clowns: Array = game.get("stage2_drive_clowns")
	var stage_two_start_cue := game.find_child("Stage2DrivingStartCue", true, false) as AudioStreamPlayer
	var stage_two_driving_func_index := davy_script_text.find("func _start_stage2_driving(mission_two: bool = false) -> void:")
	var stage_two_prebuild_func_index := davy_script_text.find("func _prepare_stage2_driving_scene(prepare_clowns: bool = true, prepare_truck: bool = true) -> void:")
	var stage_two_pipeline_one_func_index := davy_script_text.find("func _run_stage2_pipeline_one_preload() -> void:")
	var stage_two_audio_play_index := davy_script_text.find("stage_two_cutscene_audio_player.play()", davy_script_text.find("func _start_stage_two_opening_cinematic() -> void:"))
	var stage_two_pipeline_one_call_index := davy_script_text.find("_run_stage2_pipeline_one_preload()", davy_script_text.find("func _start_stage_two_opening_cinematic() -> void:"))
	var stage_two_prebuild_call_index := davy_script_text.find("_prepare_stage2_driving_scene()", stage_two_pipeline_one_func_index)
	var stage_two_yippee_start_index := davy_script_text.find("_play_stage2_one_shot(STAGE2_DRIVING_START_CUE", stage_two_driving_func_index)
	if not _check(stage_two_start_cue != null and stage_two_start_cue.playing and stage_two_start_cue.stream != null and stage_two_start_cue.stream.resource_path == "res://images/Yippee.mp3" and stage_two_prebuild_func_index > 0 and stage_two_pipeline_one_func_index > 0 and stage_two_pipeline_one_call_index > stage_two_audio_play_index and stage_two_prebuild_call_index > stage_two_pipeline_one_func_index and stage_two_yippee_start_index > stage_two_driving_func_index, "Pipeline One must start behind Gil's cinematic, prebuild the Mission One driving scene there, and start Yippee only in the immediate driving handoff."): return
	if not _check(davy_script_text.contains("var stage2_driving_start_cue_player: AudioStreamPlayer") and davy_script_text.contains("_stop_stage2_driving_start_cue()") and davy_script_text.contains("stage2_driving_start_cue_player.stop()") and davy_script_text.contains("stage2_driving_start_cue_player.queue_free()"), "Stage 2 teardown must explicitly stop and free the Mission 1 Yippee one-shot."): return
	game.call("_stop_stage2_driving_start_cue")
	if not _check(not stage_two_start_cue.playing and game.get("stage2_driving_start_cue_player") == null, "Leaving Stage 2 must stop and release the Yippee opening cue immediately."): return
	if not _check(ResourceLoader.exists("res://images/Yippee.mp3") and ResourceLoader.exists("res://images/universfield-character-fall-impact-352287.mp3") and ResourceLoader.exists("res://images/universfield-slime-impact-352473.mp3") and ResourceLoader.exists("res://images/universfield-wet-squelch-impact-352302.mp3"), "All four supplied Stage 2 audio assets must be packaged."): return
	if not _check(stage_two_clown_layer != null and stage_two_clown_layer.get_parent() == game.get("stage2_truck_layer") and stage_two_clowns.size() >= 20 and stage_two_clowns.size() <= 34, "Stage 2 driving must place a dense stream of at least twelve clown enemies along the road beneath the truck layer."): return
	if not _check(davy_script_text.contains('encounter_count = clampi(int(ceil(road_scroll_limit / 78.0)) + 8, 20, 34)'), "Mission Two must preserve its denser 16–30 enemy encounter stream."): return
	var first_drive_clown: Dictionary = stage_two_clowns[0]
	var first_drive_clown_visual := first_drive_clown.get("visual") as Sprite2D
	var driving_truck := game.get("stage2_truck_root") as Control
	var truck_animation := driving_truck.get_node_or_null("Stage2TruckAnimatedSprite") as AnimatedSprite2D
	var rear_hubcap := truck_animation.get_node_or_null("RearHubcap") as Sprite2D if truck_animation != null else null
	var front_hubcap := truck_animation.get_node_or_null("FrontHubcap") as Sprite2D if truck_animation != null else null
	if not _check(truck_animation != null and truck_animation.sprite_frames != null and truck_animation.sprite_frames.get_frame_count("drive") == 8 and truck_animation.is_playing(), "The supplied truck sprite sheet must play all eight baked-wheel animation cells in a continuous loop."): return
	if not _check(truck_animation.sprite_frames.has_animation("swerve_up") and truck_animation.sprite_frames.has_animation("swerve_down") and truck_animation.sprite_frames.get_frame_count("swerve_up") == 4 and truck_animation.sprite_frames.get_frame_count("swerve_down") == 4 and not truck_animation.sprite_frames.get_animation_loop("swerve_up") and not truck_animation.sprite_frames.get_animation_loop("swerve_down") and is_equal_approx(float(game.get("stage2_truck_swerve_scales").get("swerve_up", 0.0)), float(game.get("stage2_truck_swerve_scales").get("swerve_down", -1.0))) and is_equal_approx(float(game.get("stage2_truck_swerve_scales").get("swerve_up", 0.0)), float(game.get("stage2_truck_drive_scale")) ), "Both steering directions must retain four eased frames and use one identical display scale to prevent the truck changing size when switching lanes."): return
	var swerve_speed := truck_animation.sprite_frames.get_animation_speed("swerve_up")
	var swerve_duration := 0.0
	for frame_index in range(4):
		swerve_duration += truck_animation.sprite_frames.get_frame_duration("swerve_up", frame_index) / swerve_speed
	if not _check(is_equal_approx(swerve_duration, 0.52) and truck_animation.sprite_frames.get_frame_duration("swerve_up", 1) > truck_animation.sprite_frames.get_frame_duration("swerve_up", 0) and truck_animation.sprite_frames.get_frame_duration("swerve_up", 2) > truck_animation.sprite_frames.get_frame_duration("swerve_up", 3), "The four swerve frames must take exactly the eased lane-shift duration, with the two middle steering poses held longer."): return
	if not _check(rear_hubcap == null and front_hubcap == null and truck_animation.get_child_count() == 0, "The truck must not create separate hubcap overlay nodes; the rotating artwork must be part of the truck frames."): return
	if not _check(davy_script_text.contains("func _rotate_stage2_truck_wheel_in_frame(") and davy_script_text.contains("var source_image := frame_image.duplicate()") and davy_script_text.contains("destination_offset.rotated(-angle)") and davy_script_text.contains("var hubcap_radius := 22.5"), "Each wheel's complete original-art area must be rotated in-place within its own truck frame, preserving the original opaque body instead of cutting a hole."): return
	var first_drive_image := truck_animation.sprite_frames.get_frame_texture("drive", 0).get_image()
	var drive_frames_have_consistent_size := first_drive_image != null
	if first_drive_image != null:
		for drive_frame_index in range(1, truck_animation.sprite_frames.get_frame_count("drive")):
			var drive_frame_image := truck_animation.sprite_frames.get_frame_texture("drive", drive_frame_index).get_image()
			if drive_frame_image == null or drive_frame_image.get_size() != first_drive_image.get_size():
				drive_frames_have_consistent_size = false
				break
	if not _check(drive_frames_have_consistent_size and first_drive_image.get_height() > 0 and davy_script_text.contains("var frame_alignment_y := 37 if row == 1 else 0") and davy_script_text.contains("truck_art.position = Vector2(165.0, 69.5 + 18.5 * stage2_truck_drive_scale)"), "All eight baked-wheel frames must share the same wheel-contact baseline and canvas dimensions without shifting the truck during the drive loop."): return
	var truck_lane_bounds: Vector2 = game.call("_get_stage2_truck_lane_bounds", get_viewport().get_visible_rect().size.y)
	var viewport_height := get_viewport().get_visible_rect().size.y
	var road_top_y := 0.86 * viewport_height
	var road_bottom_y := 0.995 * viewport_height
	var road_center_y := (road_top_y + road_bottom_y) * 0.5
	var expected_upper_offset := road_top_y + 6.0 - road_center_y
	var expected_lower_offset := road_bottom_y - 6.0 - road_center_y
	if not _check(is_equal_approx(truck_lane_bounds.x, expected_upper_offset) and is_equal_approx(truck_lane_bounds.y, expected_lower_offset) and truck_lane_bounds.x < -10.0 and truck_lane_bounds.y > 10.0, "Truck steering must use the full geometry-derived asphalt depth while keeping six pixels of tire-contact clearance at both edges."): return
	var truck_base_y := float(game.get("stage2_drive_base_y"))
	if not _check(is_equal_approx(float(game.get("stage2_drive_lane")), 0.0) and is_equal_approx(truck_base_y + 139.0, road_center_y), "The expanded steering range must preserve the original centred starting position."): return
	if not _check(is_equal_approx(truck_base_y + 139.0 + truck_lane_bounds.x, road_top_y + 6.0) and is_equal_approx(truck_base_y + 139.0 + truck_lane_bounds.y, road_bottom_y - 6.0), "The upper and lower steering stops must keep the truck's wheel-contact line just inside the real road edges."): return
	var saved_test_lane := float(game.get("stage2_drive_lane"))
	var saved_test_shift_active := bool(game.get("stage2_drive_lane_shift_active"))
	var lane_bounds: Vector2 = game.call("_get_stage2_truck_lane_bounds", get_viewport().get_visible_rect().size.y)
	var middle_lane := (lane_bounds.x + lane_bounds.y) * 0.5
	game.set("stage2_drive_lane", middle_lane)
	game.set("stage2_drive_lane_target", middle_lane)
	game.set("stage2_drive_lane_shift_active", false)
	game.set("stage2_truck_lane_index", 1)
	game.call("_request_stage2_truck_lane_shift", "move_up")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), lane_bounds.x) and String(truck_animation.animation) == "swerve_up", "UP must move from middle to upper lane with the upward swerve animation."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_request_stage2_truck_lane_shift", "move_down")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), middle_lane) and String(truck_animation.animation) == "swerve_down", "DOWN must move from upper to middle lane with the downward swerve animation."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_request_stage2_truck_lane_shift", "move_down")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), lane_bounds.y), "DOWN must move from middle to bottom lane."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_request_stage2_truck_lane_shift", "move_up")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), middle_lane), "UP must allow the truck to exit the bottom lane into the middle lane."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_request_stage2_truck_lane_shift", "move_up")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), lane_bounds.x), "UP must move from middle to upper lane."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_request_stage2_truck_lane_shift", "move_up")
	if not _check(not bool(game.get("stage2_drive_lane_shift_active")), "UP at the upper boundary must not move out of bounds."): return
	game.call("_request_stage2_truck_lane_shift", "move_down")
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_request_stage2_truck_lane_shift", "move_down")
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_request_stage2_truck_lane_shift", "move_down")
	if not _check(not bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane")), lane_bounds.y), "DOWN at the bottom boundary must not move out of bounds."): return

	var saved_mission_for_police_test := int(game.get("stage2_current_mission"))
	game.set("stage2_current_mission", 2)
	game.call("_start_stage2_mission_two_preload")
	var police_pipeline_wait_frames := 0
	while not bool(game.get("stage2_mission_two_preload_ready")) and not bool(game.get("stage2_mission_two_preload_failed")) and police_pipeline_wait_frames < 1800:
		await get_tree().process_frame
		police_pipeline_wait_frames += 1
	if not _check(bool(game.get("stage2_mission_two_preload_ready")) and not bool(game.get("stage2_mission_two_preload_failed")), "Pipeline Two must load Mission Two police sprite assets before police encounter tests run."): return
	game.call("_start_stage2_driving", true)
	if not _check(bool(game.get("stage2_driving_active")), "Mission Two driving must begin only after Pipeline Two has completed."): return
	# Pipeline Two replaces the Mission One clown layer and clears/repopulates
	# the shared encounter array. The dictionary captured above belongs to the
	# retired Mission One wave, so reacquire both the live array entry and its
	# visual after the preload handoff before running any clown assertions.
	stage_two_clowns = game.get("stage2_drive_clowns")
	if not _check(stage_two_clowns.size() >= 20 and stage_two_clowns.size() <= 34, "Mission Two must expose its complete preloaded clown wave after the Pipeline Two handoff."): return
	first_drive_clown = stage_two_clowns[0]
	first_drive_clown_visual = first_drive_clown.get("visual") as Sprite2D
	if not _check(is_instance_valid(first_drive_clown_visual) and first_drive_clown_visual.get_parent() == game.get("stage2_drive_clown_layer"), "Mission Two clown regression checks must use a live visual from the replacement clown layer."): return
	game.set("stage2_drive_lane", middle_lane)
	game.set("stage2_drive_lane_target", middle_lane)
	game.set("stage2_drive_lane_shift_active", false)
	game.set("stage2_truck_lane_index", 1)
	game.call("_create_stage2_police_encounter")
	var police_root := game.get("stage2_police_root") as Node2D
	var police_sprite := game.get("stage2_police_sprite") as AnimatedSprite2D
	if not _check(police_root != null and police_sprite != null and police_sprite.animation == "drive" and float(game.get("stage2_police_screen_x")) < (game.get("stage2_truck_root") as Control).position.x, "The police car must spawn behind the truck using its normal driving animation."): return
	var truck_depth_root := game.get("stage2_truck_root") as Control
	var first_depth_encounter: Dictionary = (game.get("stage2_drive_clowns") as Array)[0]
	var first_depth_clown := first_depth_encounter.get("visual") as Sprite2D
	if not _check(truck_depth_root.get_canvas() == police_root.get_canvas() and truck_depth_root.get_canvas() == first_depth_clown.get_canvas() and int((game.get("stage2_truck_layer") as CanvasLayer).layer) == 24 and int(truck_depth_root.z_index) == roundi(float(game.call("_stage2_ground_contact_y", int(game.get("stage2_truck_lane_index"))))) and int(police_root.z_index) == roundi(float(game.call("_stage2_ground_contact_y", int(game.get("stage2_police_lane_index"))))), "Truck, police, and clown road actors must share one canvas and sort by their wheel/foot ground-contact depth."): return
	if not _check(int(game.get("stage2_police_hp")) == 1, "The Stage Two police car must begin with exactly one hit point."): return
	var police_start_x := float(game.get("stage2_police_screen_x"))
	game.call("_update_stage2_police_encounter", 0.5)
	if not _check(float(game.get("stage2_police_screen_x")) > police_start_x and float(game.get("stage2_police_screen_x")) < (game.get("stage2_truck_root") as Control).position.x - 100.0, "The police car must approach from behind and remain behind the truck."): return
	var police_lane_for_steering := int(game.get("stage2_police_lane_index"))
	var safe_lane_direction := "move_down" if police_lane_for_steering == 0 else "move_up"
	game.call("_request_stage2_truck_lane_shift", safe_lane_direction)
	if not _check(police_lane_for_steering != 1 and bool(game.get("stage2_drive_lane_shift_active")), "Police presence must allow ordinary steering into the other unoccupied lane without steering the truck into the police lane."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_update_stage2_police_encounter", 0.016)
	game.call("_stage2_enforce_police_lane_invariant")
	# The police is allowed to be between lane centres while its Swerve is
	# running; settle the authored transition before asserting its final lane.
	game.call("_stage2_update_police_lane_swerve", 0.52)
	# The interpolation helper updates its visual-Y state; the scene root is
	# synchronized by the normal frame update, so mirror that step in this test.
	game.call("_update_stage2_police_root_position")
	var current_player_lane := int(game.get("stage2_truck_lane_index"))
	var first_police_lane_y: Array[float] = game.call("_stage2_lane_y_positions")
	var first_min_y: float = minf(first_police_lane_y[0], first_police_lane_y[2])
	var first_max_y: float = maxf(first_police_lane_y[0], first_police_lane_y[2])
	var first_police_lane := int(game.get("stage2_police_lane_index"))
	print("[POLICE LANE DEBUG] player=%d police=%d police_y=%.3f min_y=%.3f max_y=%.3f lane_y=%s" % [current_player_lane, first_police_lane, police_root.position.y, first_min_y, first_max_y, str(first_police_lane_y)])
	if not _check(current_player_lane in [0, 1, 2] and first_police_lane in [0, 1, 2], "Player and police lane indices must remain within [0,1,2]."): return
	if not _check(first_police_lane != current_player_lane, "Police and player must never occupy the same lane after a lane change."): return
	if not _check(police_root.position.y >= first_min_y - POLICE_Y_BOUND_TOLERANCE and police_root.position.y <= first_max_y + POLICE_Y_BOUND_TOLERANCE, "Police Y must remain within the top-to-bottom road bounds."): return
	if not _check(absf(police_root.position.y - first_police_lane_y[first_police_lane]) <= 0.5, "Police Y must equal the Y coordinate of its selected lane."): return
	var player_zero_options := {1: false, 2: false}
	var player_one_options := {0: false, 2: false}
	var player_two_options := {0: false, 1: false}
	for sample in range(128):
		var lane_for_top_player := int(game.call("_stage2_random_police_lane_for_player", 0))
		var lane_for_middle_player := int(game.call("_stage2_random_police_lane_for_player", 1))
		var lane_for_bottom_player := int(game.call("_stage2_random_police_lane_for_player", 2))
		if not _check(lane_for_top_player in [1, 2] and lane_for_middle_player in [0, 2] and lane_for_bottom_player in [0, 1], "Police choices must be exactly the two lanes other than the player's lane."): return
		player_zero_options[lane_for_top_player] = true
		player_one_options[lane_for_middle_player] = true
		player_two_options[lane_for_bottom_player] = true
	if not _check(player_zero_options[1] and player_zero_options[2] and player_one_options[0] and player_one_options[2] and player_two_options[0] and player_two_options[1], "Uniform police selection must exercise both valid alternatives for all three player lanes."): return
	# Sample the single post-update invariant pass on every rendered frame,
	# including corrupt indices and forced overlaps during rapid lane changes.
	for frame in range(180):
		var player_lane := frame % 3
		game.set("stage2_truck_lane_index", player_lane)
		game.set("stage2_drive_lane", game.call("_stage2_lane_offset_for_index", player_lane))
		game.set("stage2_drive_lane_target", game.get("stage2_drive_lane"))
		game.set("stage2_drive_lane_shift_active", false)
		game.set("stage2_police_lane_index", player_lane if frame % 3 == 0 else (4 if frame % 3 == 1 else -3))
		var lane_y: Array[float] = game.call("_stage2_lane_y_positions")
		# Keep the police's visual starting pose consistent with its authored
		# pre-invariant lane. This ensures a forced same-lane correction has a
		# real distance to travel instead of starting on the alternate target.
		var pre_invariant_police_lane := clampi(int(game.get("stage2_police_lane_index")), 0, 2)
		police_root.position.y = lane_y[pre_invariant_police_lane]
		# Run the invariant synchronously; headless tests must not wait for render signals.
		game.call("_stage2_enforce_police_lane_invariant")
		var actual_player_lane := int(game.get("stage2_truck_lane_index"))
		var police_lane := int(game.get("stage2_police_lane_index"))
		var min_y: float = minf(lane_y[0], lane_y[2])
		var max_y: float = maxf(lane_y[0], lane_y[2])
		var police_y := police_root.position.y
		if not _check(actual_player_lane in [0, 1, 2] and police_lane in [0, 1, 2], "Player and police lane indices must remain within [0,1,2] on every sampled frame."): return
		if not _check(police_lane != actual_player_lane, "Police and truck must have zero same-lane overlap on every sampled frame."): return
		var police_swerve_active := bool(game.get("stage2_police_lane_swerve_active"))
		if police_swerve_active:
			var swerve_start_y := police_y
			game.call("_stage2_update_police_lane_swerve", 0.26)
			game.call("_update_stage2_police_root_position")
			var halfway_y := police_root.position.y
			var halfway_target_y := float(game.get("stage2_police_lane_swerve_target_y"))
			if not _check(absf(halfway_y - swerve_start_y) > 0.5 and absf(halfway_y - halfway_target_y) > 0.5, "Police lane changes must travel through intermediate Y positions instead of snapping directly to the destination lane."): return
			game.call("_stage2_update_police_lane_swerve", 0.26)
			game.call("_update_stage2_police_root_position")
			police_y = police_root.position.y
		var police_y_in_bounds := police_y >= min_y and police_y <= max_y
		var police_y_matches_lane := absf(police_y - lane_y[police_lane]) <= 0.5
		if not police_y_in_bounds or not police_y_matches_lane:
			print("[POLICE FRAME DEBUG] frame=%d player=%d police=%d y=%.6f min=%.6f max=%.6f lane_y=%s" % [frame, actual_player_lane, police_lane, police_y, min_y, max_y, str(lane_y)])
		if not _check(police_y_in_bounds, "Police Y must stay within the top-to-bottom lane bounds."): return
		if not _check(police_y_matches_lane, "Police Y must match its selected lane coordinate."): return
	# Rapid back-to-back UP/DOWN changes: force a collision with each destination
	# before issuing input, then assert the dodge before completing the swerve.
	for step in range(12):
		var from_lane := int(game.get("stage2_truck_lane_index"))
		var action := "move_down" if from_lane == 0 else "move_up" if from_lane == 2 else ("move_down" if step % 2 == 0 else "move_up")
		var destination_lane := from_lane + 1 if action == "move_down" else from_lane - 1
		game.set("stage2_police_lane_index", destination_lane)
		game.call("_request_stage2_truck_lane_shift", action)
		game.call("_stage2_enforce_police_lane_invariant")
		var player_lane_after_input := int(game.get("stage2_truck_lane_index"))
		var police_lane_after_input := int(game.get("stage2_police_lane_index"))
		var lane_y_after_input: Array[float] = game.call("_stage2_lane_y_positions")
		var min_y_after_input: float = minf(lane_y_after_input[0], lane_y_after_input[2])
		var max_y_after_input: float = maxf(lane_y_after_input[0], lane_y_after_input[2])
		if not _check(player_lane_after_input in [0, 1, 2] and police_lane_after_input in [0, 1, 2] and police_lane_after_input != player_lane_after_input, "Police separation must hold after every sampled rapid lane change."): return
		if not _check(police_root.position.y >= min_y_after_input and police_root.position.y <= max_y_after_input, "Police must remain within road bounds while smoothly changing lanes during rapid truck swerves."): return
		game.call("_stage2_update_police_lane_swerve", 0.52)
		game.call("_update_stage2_police_root_position")
		if not _check(absf(police_root.position.y - lane_y_after_input[police_lane_after_input]) <= 0.5, "Police must settle precisely into its new lane when its Swerve animation completes."): return
		game.call("_complete_stage2_truck_lane_shift")
		game.call("_stage2_enforce_police_lane_invariant")
		var settled_lane := int(game.get("stage2_truck_lane_index"))
		var settled_police_lane := int(game.get("stage2_police_lane_index"))
		if not _check(settled_lane in [0, 1, 2] and settled_police_lane in [0, 1, 2] and settled_police_lane != settled_lane, "Player and police must remain in separate canonical lanes after each completed rapid lane change."): return
		var settled_lane_y: Array[float] = game.call("_stage2_lane_y_positions")
		var settled_min_y: float = minf(settled_lane_y[0], settled_lane_y[2])
		var settled_max_y: float = maxf(settled_lane_y[0], settled_lane_y[2])
		if not _check(police_root.position.y >= settled_min_y and police_root.position.y <= settled_max_y and absf(police_root.position.y - settled_lane_y[settled_police_lane]) <= 0.5, "Police Y must remain in bounds and match its lane after each completed rapid lane change."): return
	# Exercise the real right-RAM contact path, not a direct damage shortcut.
	game.set("stage2_police_lane_index", int(game.get("stage2_truck_lane_index")))
	var expected_hit_lane := int(game.get("stage2_police_lane_index"))
	game.set("stage2_truck_ram_intent_active", true)
	game.set("stage2_police_ram_hit_applied", false)
	game.set("stage2_police_contact_bump_elapsed", 0.22)
	var ram_truck_root := game.get("stage2_truck_root") as Control
	var ram_truck_art := game.get("stage2_truck_art") as AnimatedSprite2D
	var ram_truck_center_x := ram_truck_root.position.x + ram_truck_art.position.x
	var ram_lane_positions: Array[float] = game.call("_stage2_lane_y_positions")
	var ram_police_sprite := game.get("stage2_police_sprite") as AnimatedSprite2D
	var ram_truck_texture := ram_truck_art.sprite_frames.get_frame_texture(ram_truck_art.animation, ram_truck_art.frame)
	var ram_police_texture := ram_police_sprite.sprite_frames.get_frame_texture(ram_police_sprite.animation, ram_police_sprite.frame)
	var ram_truck_edge: Rect2 = game.call("_stage2_texture_horizontal_contact_edge", ram_truck_texture, true)
	var ram_police_edge: Rect2 = game.call("_stage2_texture_horizontal_contact_edge", ram_police_texture, false)
	var ram_truck_front_from_root := ram_truck_art.to_global(Vector2(ram_truck_edge.end.x, 0.0)).x - ram_truck_root.global_position.x
	var ram_police_rear_from_root := ram_police_sprite.to_global(Vector2(ram_police_edge.position.x, 0.0)).x - (game.get("stage2_police_root") as Node2D).global_position.x
	var ram_contact_x := ram_truck_root.global_position.x + ram_truck_front_from_root - ram_police_rear_from_root - 8.0
	game.set("stage2_police_screen_x", ram_contact_x + 500.0)
	game.call("_update_stage2_police_root_position", ram_lane_positions[expected_hit_lane])
	game.call("_stage2_apply_ram_damage_if_aligned")
	if not _check(not bool(game.get("stage2_police_wrecked")) and not bool(game.get("stage2_police_ram_hit_applied")), "A same-lane RAM must not damage police while the alpha-trimmed vehicle bounds are horizontally separated."): return
	game.set("stage2_police_screen_x", ram_contact_x)
	game.call("_update_stage2_police_root_position", ram_lane_positions[expected_hit_lane])
	game.call("_stage2_apply_ram_damage_if_aligned")
	var police_explosion := game.get("stage2_police_explosion_sprite") as AnimatedSprite2D
	var police_hit_x := float(game.get("stage2_police_screen_x"))
	var destruction_lane := clampi(int(game.get("stage2_police_wreck_lane_index")), 0, 2)
	var lane_positions: Array[float] = game.call("_stage2_lane_y_positions")
	var expected_wreck_y := lane_positions[destruction_lane]
	if not _check(bool(game.get("stage2_police_wrecked")) and int(game.get("stage2_police_hp")) == 0 and police_explosion != null and police_explosion.animation == "explosion" and police_explosion.is_playing() and game.get_node_or_null("Stage2PoliceExplosionSFX") is AudioStreamPlayer and is_equal_approx(float(game.get("stage2_police_contact_bump_elapsed")), 0.0), "A single real RAM contact must trigger the one-hit explosion, crash sound, and reset the impact recoil timer."): return
	if not _check(int(game.get("stage2_police_lane_index")) == expected_hit_lane and int(game.get("stage2_police_wreck_lane_index")) == expected_hit_lane and absf(float(game.get("stage2_police_wreck_y")) - expected_wreck_y) < 0.01 and absf(police_root.position.y - expected_wreck_y) < 0.01, "The explosion must preserve the exact impact lane and driving lane Y without lane knockback or a wheel-offset snap."): return
	var driving_police := game.get("stage2_police_sprite") as AnimatedSprite2D
	var driving_bottom_offset := float(game.call("_stage2_texture_bottom_offset", driving_police.sprite_frames.get_frame_texture("drive", driving_police.frame)))
	var explosion_bottom_offsets: Array[float] = game.get("stage2_police_explosion_bottom_offsets")
	for frame_index in range(police_explosion.sprite_frames.get_frame_count("explosion")):
		police_explosion.frame = frame_index
		game.call("_update_stage2_police_explosion_frame_alignment")
		var expected_frame_offset := driving_bottom_offset - explosion_bottom_offsets[frame_index]
		if not _check(absf(police_explosion.offset.y - expected_frame_offset) < 0.01, "Every explosion and final-rubble frame must align its visible bottom to the driving car's road plane."): return
	police_explosion.frame = 0
	game.call("_update_stage2_police_explosion_frame_alignment")
	game.call("_update_stage2_police_encounter", 0.05)
	var expected_bump := sin(0.05 / 0.22 * PI)
	if not _check(float(game.get("stage2_police_screen_x")) > police_hit_x and absf(police_root.position.x - float(game.get("stage2_police_screen_x"))) < 0.1 and int(game.get("stage2_police_lane_index")) == expected_hit_lane and absf(police_root.position.y - expected_wreck_y) < 0.01, "The police destruction must carry forward on X while remaining exactly in the impact lane with no lateral or vertical knockback."): return
	game.set("stage2_police_contact_bump_elapsed", 0.22)
	game.call("_on_stage2_police_explosion_animation_finished")
	var wreck_slide_x_before_finish := float(game.get("stage2_police_screen_x"))
	game.call("_update_stage2_police_encounter", 2.0)
	if not _check(bool(game.get("stage2_police_explosion_finished")) and float(game.get("stage2_police_screen_x")) > wreck_slide_x_before_finish and float(game.get("stage2_police_destroy_elapsed")) >= 12.0 / 7.5 and int(game.get("stage2_police_lane_index")) == expected_hit_lane and absf(police_root.position.y - expected_wreck_y) < 0.01, "The police wreck must continue its original forward slide until the destruction travel completes, even after the explosion animation ends."): return
	var wreck_x_before_scroll := float(game.get("stage2_police_screen_x"))
	game.call("_update_stage2_police_encounter", 0.1)
	if not _check(is_equal_approx(float(game.get("stage2_police_screen_x")), wreck_x_before_scroll) and float(game.get("stage2_police_rubble_hold_remaining")) > 0.0 and int(game.get("stage2_police_lane_index")) == expected_hit_lane and int(game.get("stage2_police_wreck_lane_index")) == expected_hit_lane and absf(police_root.position.y - expected_wreck_y) < 0.01, "The final charred frame must hold briefly at the impact lane after the forward slide completes."): return
	game.call("_update_stage2_police_encounter", 0.1)
	game.call("_update_stage2_police_encounter", 0.016)
	if not _check(float(game.get("stage2_police_screen_x")) < wreck_x_before_scroll and int(game.get("stage2_police_lane_index")) == expected_hit_lane and int(game.get("stage2_police_wreck_lane_index")) == expected_hit_lane and absf(police_root.position.y - expected_wreck_y) < 0.01, "After its brief hold, the completed wreck must scroll left while preserving the original impact lane and fixed Y."): return
	game.set("stage2_police_rubble_hold_remaining", 0.0)
	game.set("stage2_police_screen_x", -1000.0)
	game.call("_update_stage2_police_encounter", 0.016)
	var respawned_police_root := game.get("stage2_police_root") as Node2D
	if not _check(not bool(game.get("stage2_police_wrecked")) and int(game.get("stage2_police_hp")) == 1 and respawned_police_root != null and int(game.get("stage2_police_lane_index")) != int(game.get("stage2_truck_lane_index")), "Clearing the rubble past the left edge must automatically respawn a one-hit police car in a non-truck lane."): return
	game.call("_clear_stage2_police_encounter", true)
	game.set("stage2_current_mission", saved_mission_for_police_test)
	if not _check(davy_script_text.contains("var truck_wheel_y := stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y") and davy_script_text.contains("var same_lane := absf(requested_lane_offset - stage2_drive_lane) <= lane_match_tolerance") and davy_script_text.contains("var clown_ground_y := clampf(wheel_y + requested_lane_offset"), "Clown collisions must compare their assigned road-depth lanes against the truck lane to avoid false mismatches at clamped road edges, while police positioning remains anchored to the true wheel-contact depth."): return
	var stage_two_direction_buttons: Dictionary = game.get("direction_touch_buttons")
	var stage_two_up_button := stage_two_direction_buttons["move_up"] as Button
	var stage_two_down_button := stage_two_direction_buttons["move_down"] as Button
	var stage_two_ram_up_button := stage_two_direction_buttons["ram_up"] as Button
	var stage_two_ram_down_button := stage_two_direction_buttons["ram_down"] as Button
	var stage_two_up_style := stage_two_up_button.get_theme_stylebox("normal") as StyleBoxFlat
	# These controls are bottom-anchored. Their position values are anchor offsets,
	# not absolute canvas coordinates; assert those offsets and anchors directly.
	var stage2_hud_layer := (game.get("stage2_drive_hud") as CanvasLayer).layer
	if not _check(stage2_hud_layer == 60, "Stage 2 driving HUD must render on CanvasLayer 60."): return
	if not _check(stage_two_up_button.size == Vector2(58, 58) and stage_two_down_button.size == Vector2(58, 58) and stage_two_ram_up_button.size == Vector2(82, 58) and stage_two_ram_down_button.size == Vector2(82, 58), "Stage 2 driving touch controls must retain their specified 58x58 and 82x58 hit sizes."): return
	if not _check(stage_two_up_button.get_offset(SIDE_LEFT) == 10.0 and stage_two_up_button.get_offset(SIDE_TOP) == -156.0 and stage_two_down_button.get_offset(SIDE_LEFT) == 10.0 and stage_two_down_button.get_offset(SIDE_TOP) == -84.0, "Left lane controls must retain their 10px left inset and 72px vertical spacing."): return
	if not _check(stage_two_ram_up_button.get_offset(SIDE_RIGHT) == -10.0 and stage_two_ram_up_button.get_offset(SIDE_TOP) == -156.0 and stage_two_ram_down_button.get_offset(SIDE_RIGHT) == -10.0 and stage_two_ram_down_button.get_offset(SIDE_TOP) == -84.0, "Right RAM controls must retain their 10px right inset and 72px vertical spacing."): return
	if not _check(stage_two_up_button.get_anchor(SIDE_LEFT) == 0.0 and stage_two_up_button.get_anchor(SIDE_RIGHT) == 0.0 and stage_two_down_button.get_anchor(SIDE_LEFT) == 0.0 and stage_two_down_button.get_anchor(SIDE_RIGHT) == 0.0 and stage_two_ram_up_button.get_anchor(SIDE_LEFT) == 1.0 and stage_two_ram_up_button.get_anchor(SIDE_RIGHT) == 1.0 and stage_two_ram_down_button.get_anchor(SIDE_LEFT) == 1.0 and stage_two_ram_down_button.get_anchor(SIDE_RIGHT) == 1.0 and stage_two_up_button.get_anchor(SIDE_TOP) == 1.0 and stage_two_up_button.get_anchor(SIDE_BOTTOM) == 1.0 and stage_two_down_button.get_anchor(SIDE_TOP) == 1.0 and stage_two_down_button.get_anchor(SIDE_BOTTOM) == 1.0 and stage_two_ram_up_button.get_anchor(SIDE_TOP) == 1.0 and stage_two_ram_up_button.get_anchor(SIDE_BOTTOM) == 1.0 and stage_two_ram_down_button.get_anchor(SIDE_TOP) == 1.0 and stage_two_ram_down_button.get_anchor(SIDE_BOTTOM) == 1.0, "Stage 2 touch controls must remain anchored to their intended screen edges."): return
	if not _check(stage_two_up_style != null and is_equal_approx(float(stage_two_up_style.corner_radius_top_left), 34.0), "Stage 2 touch controls must retain the rounded Stage One button style."): return
	game.set("stage2_drive_lane", middle_lane)
	game.set("stage2_drive_lane_target", middle_lane)
	game.set("stage2_drive_lane_shift_active", false)
	stage_two_up_button.emit_signal("button_down")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), lane_bounds.x) and String(truck_animation.animation) == "swerve_up", "The native UP button press must trigger the upper-lane swerve."): return
	game.call("_complete_stage2_truck_lane_shift")
	stage_two_down_button.emit_signal("button_down")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), middle_lane) and String(truck_animation.animation) == "swerve_down", "The native DOWN button press must trigger the middle-lane swerve."): return
	game.call("_complete_stage2_truck_lane_shift")
	stage_two_ram_up_button.emit_signal("button_down")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), lane_bounds.x) and String(truck_animation.animation) == "swerve_up" and not bool(game.get("stage2_truck_ram_intent_active")) and game.get("stage2_police_root") == null, "RAM UP must swerve the truck into the upper lane even when no police car is present, without arming a police hit."): return
	game.call("_complete_stage2_truck_lane_shift")
	stage_two_ram_down_button.emit_signal("button_down")
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and is_equal_approx(float(game.get("stage2_drive_lane_target")), middle_lane) and String(truck_animation.animation) == "swerve_down" and not bool(game.get("stage2_truck_ram_intent_active")) and game.get("stage2_police_root") == null, "RAM DOWN must swerve the truck back to the middle lane on an empty road, without arming a police hit."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_update_stage2_drive_clowns", 0.016)
	var road_contact_y := float(game.get("stage2_drive_base_y")) + 139.0
	if not _check(first_drive_clown_visual != null and first_drive_clown_visual.texture != null and str(first_drive_clown_visual.get("current_frame_key")).begins_with("clown_walk:") and bool(first_drive_clown_visual.get("walking")) and first_drive_clown_visual.position.x > driving_truck.position.x + 300.0 and first_drive_clown_visual.position.x < get_viewport().get_visible_rect().size.x and first_drive_clown_visual.position.y < get_viewport().get_visible_rect().size.y - 48.0 and absf((first_drive_clown_visual.position.y + float(first_drive_clown_visual.call("get_ground_contact_offset"))) - (road_contact_y + float(first_drive_clown.get("current_lane_offset", first_drive_clown["lane_offset"])))) < 1.0, "Stage 2 must visibly spawn an actual clown walk animation cell ahead of the truck on the road."): return
	# Start from a known gait phase. Earlier setup ticks may have advanced
	# the visual before the measured-scroll assertion begins.
	first_drive_clown_visual.set("is_rival", true)
	first_drive_clown_visual.set("clown_walk_distance", 0.0)
	first_drive_clown_visual.set("clown_walk_frame_index", 0)
	first_drive_clown_visual.set("walking", true)
	first_drive_clown_visual.set("action_kind", "")
	first_drive_clown_visual.call("_update_pose")
	var clown_stride_frame_before_scroll := int(first_drive_clown_visual.get("clown_walk_frame_index"))
	# Exercise the visual's distance-driven gait directly. The gameplay update
	# can legitimately return early when its driving layer has been torn down
	# by another smoke-test transition; that must not make this animation test
	# silently measure a no-op.
	first_drive_clown_visual.call("advance_clown_walk_distance", 35.0)
	var clown_stride_frame_after_scroll := int(first_drive_clown_visual.get("clown_walk_frame_index"))
	var clown_stride_distance_after_scroll := float(first_drive_clown_visual.get("clown_walk_distance"))
	print("Stage 2 clown stride diagnostics: before=", clown_stride_frame_before_scroll, " after=", clown_stride_frame_after_scroll, " distance=", clown_stride_distance_after_scroll, " walking=", first_drive_clown_visual.get("walking"), " action=", first_drive_clown_visual.get("action_kind"), " key=", first_drive_clown_visual.get("current_frame_key"), " hit=", first_drive_clown.get("hit"), " scroll=", game.get("stage2_drive_scroll"))
	var stage2_clown_update_start := davy_script_text.find("func _update_stage2_drive_clowns(")
	var stage2_clown_update_end := davy_script_text.find("\nfunc ", stage2_clown_update_start + 8)
	var stage2_clown_update_block := davy_script_text.substr(stage2_clown_update_start, stage2_clown_update_end - stage2_clown_update_start)
	if not _check(stage2_clown_update_block.contains("absf(horizontal_travel)") and stage2_clown_update_block.contains('clown_visual.call("advance_clown_walk_distance", clown_gait_distance)') and is_equal_approx(clown_stride_distance_after_scroll, 35.0) and clown_stride_frame_before_scroll == 0 and clown_stride_frame_after_scroll == 1 and str(first_drive_clown_visual.get("current_frame_key")).begins_with("clown_walk:"), "Stage 2 clown stride must pass measured road-scroll distance into the visual gait and advance from a known walk phase by 35 pixels."): return
	# Freeze the driving controller and detach the visual from the live
	# encounter layer before awaiting a frame. Other smoke-test transitions can
	# tear down that layer independently of the driving flag; keeping the visual
	# under this test node makes the transform assertion genuinely isolated.
	game.set("stage2_driving_active", false)
	if not _check(is_instance_valid(first_drive_clown_visual) and first_drive_clown_visual.get_parent() != null, "The Stage 2 clown visual must exist before its isolated transform regression check."): return
	var expected_clown_x := float(first_drive_clown["world_x"]) - float(game.get("stage2_drive_scroll"))
	var expected_clown_y := road_contact_y + float(first_drive_clown.get("current_lane_offset", first_drive_clown["lane_offset"])) - float(first_drive_clown_visual.call("get_ground_contact_offset"))
	first_drive_clown_visual.reparent(self, true)
	# The isolated test node uses viewport road coordinates. Rebase the visual
	# to the expected road point in that new parent's local coordinate space.
	first_drive_clown_visual.position = Vector2(expected_clown_x, expected_clown_y)
	first_drive_clown_visual.set("base_position", first_drive_clown_visual.position)
	# CharacterVisual updates its own transform every frame; this catches a
	# regression where a driving clown briefly appears, then snaps to (0, 0).
	await get_tree().process_frame
	if not _check(is_instance_valid(first_drive_clown_visual), "The isolated Stage 2 clown visual must remain alive during its transform regression check."): return
	if not _check(first_drive_clown_visual.visible and first_drive_clown_visual.position.distance_to(Vector2(expected_clown_x, expected_clown_y)) < 1.0, "Stage 2 clown sprites must remain visible on the road after CharacterVisual processes its next frame."): return
	first_drive_clown["world_x"] = driving_truck.position.x + 304.0 + float(game.get("stage2_drive_scroll")) + 50.0
	first_drive_clown["lane_offset"] = float(game.get("stage2_drive_lane"))
	first_drive_clown["current_lane_offset"] = float(game.get("stage2_drive_lane"))
	var test_lane_bounds: Vector2 = game.call("_get_stage2_truck_lane_bounds", get_viewport().get_visible_rect().size.y)
	if not _check(float(first_drive_clown["lane_offset"]) >= test_lane_bounds.x and float(first_drive_clown["lane_offset"]) <= test_lane_bounds.y, "The attack regression must assign the clown to a valid full-depth three-lane centre."): return
	first_drive_clown["elapsed"] = 0.0
	first_drive_clown["attacking"] = false
	first_drive_clown["attack_elapsed"] = 0.0
	first_drive_clown["attack_cooldown"] = 0.0
	stage_two_clowns[0] = first_drive_clown
	game.call("_update_stage2_drive_clowns", 0.016)
	var attack_lunge_base: Vector2 = first_drive_clown_visual.get("base_position")
	var expected_attack_screen_x := float(first_drive_clown["world_x"]) - float(game.get("stage2_drive_scroll"))
	print("Clown attack regression diagnostics: action=", first_drive_clown_visual.get("action_kind"), " frame=", first_drive_clown_visual.get("current_frame_key"), " base=", attack_lunge_base, " expected_x=", expected_attack_screen_x, " world_x=", first_drive_clown.get("world_x"), " scroll=", game.get("stage2_drive_scroll"), " truck_front=", driving_truck.position.x + 304.0, " lane=", first_drive_clown.get("current_lane_offset"), " truck_lane=", game.get("stage2_drive_lane"), " truck_y=", driving_truck.position.y, " attack_elapsed=", first_drive_clown.get("attack_elapsed"), " cooldown=", first_drive_clown.get("attack_cooldown"))
	if not _check(str(first_drive_clown_visual.get("action_kind")) == "attack" and str(first_drive_clown_visual.get("current_frame_key")).begins_with("clown_attack:") and attack_lunge_base.x < expected_attack_screen_x, "A road clown reaching the truck in its lane must use the same Stage One attack animation and a forward lunge."): return
	first_drive_clown["world_x"] = driving_truck.position.x + 304.0 + float(game.get("stage2_drive_scroll"))
	first_drive_clown["attacking"] = false
	first_drive_clown["attack_elapsed"] = 0.0
	first_drive_clown["attack_cooldown"] = 0.0
	stage_two_clowns[0] = first_drive_clown
	game.call("_update_stage2_drive_clowns", 0.016)
	var impact_sfx_players := game.find_children("Stage2ClownImpactSFX", "AudioStreamPlayer", true, false)
	var impact_sfx_path := ""
	if not impact_sfx_players.is_empty():
		var impact_sfx_player := impact_sfx_players[impact_sfx_players.size() - 1] as AudioStreamPlayer
		if impact_sfx_player.stream != null:
			impact_sfx_path = impact_sfx_player.stream.resource_path
	if not _check(bool(stage_two_clowns[0].get("hit", false)) and first_drive_clown_visual != null and str(first_drive_clown_visual.get("action_kind")) == "death" and str(first_drive_clown_visual.get("current_frame_key")).begins_with("clown_death:") and float(first_drive_clown_visual.get("facing")) < 0.0 and is_equal_approx(first_drive_clown_visual.scale.x, 0.5), "A truck collision must use the exact Stage One clown death animation and scale, not the separate truck-impact art."): return
	if not _check(impact_sfx_path in ["res://images/universfield-character-fall-impact-352287.mp3", "res://images/universfield-slime-impact-352473.mp3", "res://images/universfield-wet-squelch-impact-352302.mp3"], "A real truck/clown collision must randomly play one of the three supplied impact sounds."): return
	var death_frame_timer := float(first_drive_clown_visual.get("action_timer"))
	first_drive_clown_visual.call("_process", death_frame_timer)
	if not _check(str(first_drive_clown_visual.get("action_kind")) == "death_hold" and stage_two_clowns.has(first_drive_clown), "The struck clown must remain in the road on the final blood-pool pose after all six fall frames."): return
	first_drive_clown_visual.call("_process", 0.84)
	if not _check(stage_two_clowns.has(first_drive_clown), "The fallen clown must remain visible throughout the full Stage One grounded-pose hold."): return
	first_drive_clown_visual.call("_process", 0.02)
	if not _check(not stage_two_clowns.has(first_drive_clown), "The struck clown may be removed only after its death-finished signal fires."): return
	# A missed clown must survive the truck's pass while any part of its sprite
	# remains visible, then be removed only after scrolling fully off the left.
	var missed_clown: Dictionary = stage_two_clowns[0]
	var missed_visual := missed_clown.get("visual") as Sprite2D
	missed_clown["world_x"] = float(game.get("stage2_drive_scroll")) + 10.0
	missed_clown["lane_offset"] = 42.0
	missed_clown["current_lane_offset"] = 42.0
	missed_clown["attacking"] = false
	missed_clown["attack_cooldown"] = 5.0
	stage_two_clowns[0] = missed_clown
	game.call("_update_stage2_drive_clowns", 0.016)
	if not _check(stage_two_clowns.has(missed_clown) and is_instance_valid(missed_visual), "A missed enemy must remain alive after passing the truck while still partly on-screen."): return
	game.set("stage2_drive_scroll", float(game.get("stage2_drive_scroll")) + 80.0)
	game.call("_update_stage2_drive_clowns", 0.016)
	if not _check(not stage_two_clowns.has(missed_clown), "A missed enemy may be cleaned up only after its complete sprite scrolls beyond the left edge."): return
	if not _check(ResourceLoader.exists("res://videos/stage2_street3_cinematic.ogv") and davy_script_text.contains("STAGE2_STREET3_CINEMATIC") and davy_script_text.contains("_play_stage2_street3_cinematic()") and davy_script_text.contains("_on_stage2_street3_cinematic_finished"), "The uploaded Street 3 cinematic must be converted, packaged, and connected to the end of the driving sequence."): return
	var street3_cue_start := davy_script_text.find("func _run_stage2_street3_cinematic_sound_cues(")
	var street3_cue_end := davy_script_text.find("func _on_stage2_street3_cinematic_finished()", street3_cue_start)
	var street3_cue_block := davy_script_text.substr(street3_cue_start, street3_cue_end - street3_cue_start)
	var street3_finished_start := street3_cue_end
	var street3_finished_end := davy_script_text.find("\nfunc ", street3_finished_start + 8)
	var street3_finished_block := davy_script_text.substr(street3_finished_start, street3_finished_end - street3_finished_start)
	if not _check(davy_script_text.contains("STAGE2_STREET3_CINEMATIC_DURATION") and davy_script_text.contains("STAGE2_GOLDEN_VARIETY_FIRST_BELL_TIME := 50.75") and davy_script_text.contains("STAGE2_CASH_REGISTER_TIME := 81.75") and street3_cue_block.contains("video_time >= STAGE2_GOLDEN_VARIETY_FIRST_BELL_TIME") and street3_cue_block.contains("video_time >= STAGE2_CASH_REGISTER_TIME") and street3_cue_block.contains("STAGE2_GOLDEN_VARIETY_BELL.get_length()") and street3_cue_block.contains("cinematic_duration - final_bell_duration") and street3_cue_block.contains("video_time >= final_bell_start_time") and street3_cue_block.contains("StageTwoStreetThreeVideoEndFade") and street3_cue_block.contains("while is_instance_valid(video) and not stage2_street3_cinematic_finished") and street3_cue_block.contains("if video.is_playing()") and not street3_cue_block.contains("diagnostic") and not street3_cue_block.contains("PLAYER_DAMAGE_SOUND") and not davy_script_text.contains("StageTwoStreetThreeAudioDiagnosticPanel") and street3_finished_block.contains("stage2_street3_cinematic_finished = true") and street3_finished_block.contains("_run_stage2_golden_variety_exit_sequence()") and not street3_finished_block.contains("_show_map_screen()") and not street3_finished_block.contains("await tween.finished"), "Street 3 bells and cash-register sound must retain their measured timing and hand off to the Golden Variety exit sequence instead of returning to the map."): return
	# The isolated clown transform check paused the driving controller above.
	# Resume the real mission state before exercising its end-of-road transition;
	# _finish_stage2_driving_sequence() correctly ignores calls outside driving.
	game.set("stage2_driving_active", true)
	# Pipeline Two was deliberately exercised earlier by the police smoke tests.
	# Street 3 explicitly resets its readiness flags so the real Mission Two
	# briefing can start a fresh preload; it must not replace the cached panorama.
	var mission_two_panorama_before_street3: Variant = game.get("stage2_mission_two_panorama")
	game.call("_finish_stage2_driving_sequence")
	await get_tree().create_timer(1.2).timeout
	var street_three_cinematic := game.get("stage2_street3_cinematic_layer") as CanvasLayer
	var street_three_video := street_three_cinematic.find_child("StageTwoStreetThreeVideo", true, false) as VideoStreamPlayer if street_three_cinematic != null else null
	if not _check(not bool(game.get("stage2_driving_active")) and street_three_cinematic != null and street_three_cinematic.name == "StageTwoStreetThreeCinematic" and street_three_video != null and street_three_video.stream != null and street_three_video.stream.resource_path == "res://videos/stage2_street3_cinematic.ogv" and game.get("map_layer") == null, "Reaching Golden Variety at the end of Street 3 must play the uploaded cinematic before returning to Mission Select."): return
	if not _check(not bool(game.get("stage2_mission_two_preload_started")) and not bool(game.get("stage2_mission_two_lightweight_ready")) and not bool(game.get("stage2_mission_two_preload_ready")) and not bool(game.get("stage2_mission_two_preload_failed")) and game.get("stage2_mission_two_panorama") == mission_two_panorama_before_street3 and davy_script_text.contains("func _start_stage2_mission_two_preload()"), "Street 3 must leave Pipeline Two reset for its real briefing trigger without replacing the cached panorama."): return
	if not _check(davy_script_text.contains("func _run_stage2_pipeline_one_preload()") and davy_script_text.contains("func _start_stage2_mission_two_preload()") and davy_script_text.contains("func _start_stage2_south_pelham_preload()"), "All three Stage Two loading pipelines must have dedicated readiness-driven entry points."): return
	if is_instance_valid(street_three_cinematic):
		street_three_cinematic.queue_free()
	game.set("stage2_street3_cinematic_layer", null)
	game.call("_show_stage_two_mission_two_briefing")
	var mission_two_briefing_wait := 0
	while not bool(game.get("stage2_mission_two_preload_started")) and mission_two_briefing_wait < 180:
		await get_tree().process_frame
		mission_two_briefing_wait += 1
	var mission_two_briefing_layer := game.get("splash_layer") as CanvasLayer
	if not _check(mission_two_briefing_layer != null and mission_two_briefing_layer.name == "StageTwoMissionTwoBriefing" and bool(game.get("stage2_mission_two_preload_started")), "Pipeline Two must begin only after the Mission Two briefing image is displayed."): return
	var mission_two_preload_frames := 0
	while not bool(game.get("stage2_mission_two_preload_ready")) and not bool(game.get("stage2_mission_two_preload_failed")) and mission_two_preload_frames < 1500:
		await get_tree().process_frame
		mission_two_preload_frames += 1
	var preloaded_mission_two_hud := game.get("stage2_drive_hud") as CanvasLayer
	var preloaded_mission_two_truck := game.get("stage2_truck_layer") as CanvasLayer
	var preloaded_mission_two_menu := game.get("stage2_menu_layer") as CanvasLayer
	var preloaded_mission_two_clowns := game.get("stage2_drive_clown_layer") as Node2D
	var preloaded_mission_two_clown_data: Array = game.get("stage2_drive_clowns")
	if not _check(preloaded_mission_two_clowns != null, "Pipeline Two must construct the complete clown node layer before reporting readiness."): return
	if not _check(not davy_script_text.contains("_spawn_stage2_late_drive_clowns") and not davy_script_text.contains("Stage2DrivingClown_Late_") and preloaded_mission_two_clown_data.size() >= 20 and preloaded_mission_two_clown_data.size() <= 34, "Pipeline Two must prepare every Mission Two clown, including final-stretch enemies, before driving starts."): return
	if not _check(preloaded_mission_two_clown_data.size() == preloaded_mission_two_clowns.get_child_count(), "Every Mission Two preload data entry must already have a corresponding enemy node."): return
	if not _check(float(preloaded_mission_two_clown_data[preloaded_mission_two_clown_data.size() - 1].get("world_x")) > float(preloaded_mission_two_clown_data[0].get("world_x")), "Mission Two preloaded clown positions must span the panorama through the final stretch."): return
	if not _check(bool(game.get("stage2_mission_two_preload_ready")) and game.get("stage2_mission_two_panorama") != null and game.get("stage2_blended_panorama") == game.get("stage2_mission_two_panorama") and preloaded_mission_two_clowns != null and preloaded_mission_two_clown_data.size() >= 20 and preloaded_mission_two_clown_data.size() <= 34 and is_instance_valid(game.get("stage2_police_layer")) and is_instance_valid(preloaded_mission_two_hud) and is_instance_valid(preloaded_mission_two_truck) and is_instance_valid(preloaded_mission_two_menu), "Pipeline Two must finish the Woodlawn panorama, full clown wave, police animation/encounter and driving controls before the briefing handoff."): return
	var mission_two_sequence_start := davy_script_text.find("func _run_stage2_golden_variety_exit_sequence()")
	var mission_two_sequence_end := davy_script_text.find("func _build_stage2_mission_two_panorama()", mission_two_sequence_start)
	var mission_two_sequence_block := davy_script_text.substr(mission_two_sequence_start, mission_two_sequence_end - mission_two_sequence_start)
	var mission_two_exit_end := davy_script_text.find("\nfunc ", mission_two_sequence_start + 8)
	var mission_two_exit_block := davy_script_text.substr(mission_two_sequence_start, mission_two_exit_end - mission_two_sequence_start)
	var mission_two_door_index := mission_two_sequence_block.find("_play_stage2_door_close_transition(art, effects)")
	var mission_two_scene_two_index := mission_two_sequence_block.find("_play_stage2_door_close_transition(art, effects)")
	var mission_two_dialogue_index := mission_two_sequence_block.find("STAGE2_GOLDEN_VARIETY_DIALOGUE_AUDIO")
	var mission_two_scene_three_index := mission_two_sequence_block.find("_set_stage2_golden_variety_scene(art, effects, 3)")
	var mission_two_overlap_index := mission_two_sequence_block.find("_play_stage2_truck_start_with_lets_roll()")
	var mission_two_scene_four_index := mission_two_sequence_block.find("_play_stage2_golden_variety_scene_with_audio")
	var mission_two_screech_index := mission_two_sequence_block.find("_play_stage2_golden_variety_scene_with_audio")
	var truck_roll_start := davy_script_text.find("func _play_stage2_truck_start_with_lets_roll()")
	var truck_roll_end := davy_script_text.find("\nfunc ", truck_roll_start + 8)
	var truck_roll_block := davy_script_text.substr(truck_roll_start, truck_roll_end - truck_roll_start)
	var truck_start_play_index := truck_roll_block.find("truck_player.play()")
	var roll_play_index := truck_roll_block.find("roll_player.play()")
	var truck_finished_index := truck_roll_block.find("await roll_player.finished")
	if not _check(mission_two_door_index >= 0 and mission_two_door_index == mission_two_scene_two_index and mission_two_scene_two_index < mission_two_dialogue_index and mission_two_dialogue_index < mission_two_scene_three_index and mission_two_scene_three_index < mission_two_overlap_index and mission_two_overlap_index < mission_two_scene_four_index and mission_two_scene_four_index == mission_two_screech_index and truck_start_play_index >= 0 and roll_play_index > truck_start_play_index and truck_finished_index > roll_play_index and truck_roll_block.contains("STAGE2_GOLDEN_VARIETY_TRUCK_START_AUDIO") and truck_roll_block.contains("STAGE2_GOLDEN_VARIETY_LETS_ROLL_AUDIO") and truck_roll_block.contains("STAGE2_GOLDEN_VARIETY_TRUCK_START_TAIL_SECONDS") and truck_roll_block.contains("truck_player.stop()") and not truck_roll_block.contains("await truck_player.finished") and davy_script_text.contains("STAGE2_GOLDEN_VARIETY_DOOR_CLOSE_LEAD_SECONDS") and davy_script_text.contains("func _play_stage2_door_close_transition") and davy_script_text.contains("func _play_stage2_golden_variety_scene_with_audio"), "Golden Variety must switch to the closed-door image at the measured door-close cue, stop the engine-start bed two seconds after Gil finishes, and start the tire screech with the pull-out image."): return
	if not _check(not davy_script_text.contains("STAGE2_GOLDEN_VARIETY_EXIT_IMAGE") and davy_script_text.contains("STAGE2_GOLDEN_VARIETY_SCENE_PATHS") and davy_script_text.contains("stage2_pipeline_one_golden_textures.get(image_path)") and ResourceLoader.exists("res://scripts/golden_variety_effects.gd") and ResourceLoader.exists("res://images/Golden Variety Cut Scene 1.jpg") and ResourceLoader.exists("res://images/Golden Variety Cut Scene 2.jpg") and ResourceLoader.exists("res://images/Golden Variety Cut Scene 3.jpg") and ResourceLoader.exists("res://images/Golden Variety Cut Scene 4.jpg") and ResourceLoader.exists("res://images/car door open and close.mp3") and ResourceLoader.exists("res://images/Golden Variety Cut Scene.mp3") and ResourceLoader.exists("res://images/Truck Start.mp3") and ResourceLoader.exists("res://images/lets roll.mp3") and ResourceLoader.exists("res://images/pull out screech.mp3") and ResourceLoader.exists("res://images/mission 2 brief.jpg") and ResourceLoader.exists("res://images/03 - Rob Zombie - Dragula.mp3") and ResourceLoader.exists("res://images/Woodlawn 1.jpg") and ResourceLoader.exists("res://images/Woodlawn 2.jpg") and ResourceLoader.exists("res://images/Woodlawn 3.jpg") and ResourceLoader.exists("res://images/Woodlawn 4.jpg") and ResourceLoader.exists("res://images/Woodlawn 5.jpg") and ResourceLoader.exists("res://images/South Pelham brief.png"), "The four new cutscene images, lightweight effects script, audio and Mission Two assets must be packaged, with the old single image removed from active use."): return
	var effects_script_text := FileAccess.get_file_as_string("res://scripts/golden_variety_effects.gd")
	var effects_script := load("res://scripts/golden_variety_effects.gd") as Script
	if not _check(effects_script != null and effects_script.can_instantiate(), "Golden Variety effects script must parse and be instantiable before visual-state tests run."): return
	if not _check(effects_script_text.contains("Vector2(634.0, 500.0)") and effects_script_text.contains("Vector2(1121.0, 531.0)") and effects_script_text.contains("Vector2(1275.0, 386.0)") and effects_script_text.contains("Vector2(1428.0, 375.0)") and effects_script_text.contains("Vector2(267.0, 328.0)") and effects_script_text.contains("radius_x * 0.79") and effects_script_text.contains("range(30)") and effects_script_text.contains("range(18)") and effects_script_text.contains("Color(0.43, 0.08, 1.0") and not effects_script_text.contains("letter_cells") and not effects_script_text.contains("sign_center"), "Golden Variety effects must use reference-centred elliptical wheel overlays, accurately placed brighter pulsing headlights, vivid OPEN neon, enlarged tire smoke, and no Golden Variety sign illumination."): return
	var effects_instance := effects_script.new() as Control
	if not _check(effects_instance != null, "Golden Variety effects controller must instantiate as a Control."): return
	add_child(effects_instance)
	effects_instance.set_size(Vector2(960.0, 540.0))
	for scene_index in range(1, 5):
		effects_instance.call("set_scene_index", scene_index)
		if not _check(int(effects_instance.get("scene_index")) == scene_index, "Golden Variety effects must accept each of the four scene states."): return
	effects_instance.queue_free()
	if not _check(davy_script_text.contains("func _build_stage2_mission_two_panorama()") and davy_script_text.contains("STAGE2_MISSION_TWO_WOODLAWN_3_IMAGE") and davy_script_text.contains("STAGE2_MISSION_TWO_WOODLAWN_4_IMAGE") and davy_script_text.contains("STAGE2_MISSION_TWO_WOODLAWN_5_IMAGE") and not davy_script_text.contains("STAGE2_MISSION_TWO_WOODLAWN_6_IMAGE,") and davy_script_text.contains("var source_textures: Array[Texture2D]") and davy_script_text.contains("panorama.blit_rect(") and davy_script_text.contains("stage2_drive_scroll = 0.0") and davy_script_text.contains("var frame_drive_speed := _get_stage2_drive_speed_for_frame(delta)") and davy_script_text.contains("stage2_drive_scroll += frame_drive_speed * delta") and davy_script_text.contains("draw_texture_rect(stage2_blended_panorama, Rect2(-stage2_drive_scroll"), "Mission Two must stitch Woodlawn 1 through 5 in order, exclude Woodlawn 6, and retain the existing left-to-right driving scroll."): return
	var mission_two_briefing_start := davy_script_text.find("func _show_stage_two_mission_two_briefing()")
	var mission_two_briefing_end := davy_script_text.find("func _complete_stage2_mission_two_briefing()", mission_two_briefing_start)
	var mission_two_briefing_block := davy_script_text.substr(mission_two_briefing_start, mission_two_briefing_end - mission_two_briefing_start)
	var mission_two_preload_start := davy_script_text.find("func _start_stage2_mission_two_preload()")
	var mission_two_preload_end := davy_script_text.find("func _stage2_mission_two_scene_is_prepared()", mission_two_preload_start)
	var mission_two_preload_block := davy_script_text.substr(mission_two_preload_start, mission_two_preload_end - mission_two_preload_start)
	var street_three_video_start := davy_script_text.find("func _play_stage2_street3_cinematic()")
	var street_three_video_end := davy_script_text.find("func _play_stage2_street3_cinematic_cue(", street_three_video_start)
	var street_three_video_block := davy_script_text.substr(street_three_video_start, street_three_video_end - street_three_video_start)
	if not _check(not davy_script_text.contains("STAGE2_MISSION_TWO_PRELOAD_DELAY_SECONDS") and street_three_video_block.contains("video.play()") and not street_three_video_block.contains("_start_stage2_mission_two_preload()") and mission_two_preload_block.contains("_await_stage2_resource_paths") and mission_two_preload_block.find("_prepare_stage2_driving_scene(false, false)") >= 0 and mission_two_preload_block.find("_prepare_stage2_driving_truck()") > mission_two_preload_block.find("_prepare_stage2_driving_scene(false, false)") and mission_two_preload_block.find("_prepare_stage2_police_sprite_assets()") > mission_two_preload_block.find("_prepare_stage2_driving_truck()") and mission_two_preload_block.find("_build_stage2_mission_two_panorama()") > mission_two_preload_block.find("_prepare_stage2_police_sprite_assets()") and mission_two_preload_block.contains("_create_stage2_drive_clowns()") and mission_two_preload_block.contains("_create_stage2_police_encounter()") and mission_two_preload_block.contains("res://images/South Pelham brief.png") and mission_two_preload_block.contains('STAGE2_POLICE_CAR_SPRITE_SHEET = load("res://images/Pig 1.png") as Texture2D') and mission_two_preload_block.contains('STAGE2_MISSION_TWO_LEFT_IMAGE = load("res://images/Woodlawn 1.jpg") as Texture2D') and mission_two_preload_block.contains("stage2_mission_two_panorama = null") and not mission_two_preload_block.contains("res://images/South Pelham.png") and mission_two_briefing_block.find("_start_stage2_mission_two_preload()") > mission_two_briefing_block.find("await reveal.finished") and mission_two_briefing_block.contains("while not stage2_mission_two_preload_ready") and mission_two_preload_block.contains("stage2_mission_two_preload_ready = _stage2_mission_two_scene_is_prepared()") and not mission_two_sequence_block.contains("stage2_mission_two_lightweight_ready"), "Pipeline Two must start on the Mission Two briefing and prepare the complete Woodlawn drive, clown wave and police encounter before its transition."): return
	var mission_two_completion_end := davy_script_text.find("\nfunc ", mission_two_briefing_end + 8)
	var mission_two_completion_block := davy_script_text.substr(mission_two_briefing_end, mission_two_completion_end - mission_two_briefing_end)
	# Music playback is configured by the shared helper, outside the briefing
	# function; keep those assertions scoped to the full source file.
	if not _check(davy_script_text.contains("BRIEFING_DISPLAY_SECONDS := 3.0") and davy_script_text.contains('cover.tween_property(fade, "color:a", 1.0, 0.45)') and mission_two_briefing_block.contains('reveal.tween_property(fade, "color:a", 0.0, 0.55)') and mission_two_completion_block.contains("await cover.finished") and mission_two_completion_block.contains("StageTwoMissionTwoBriefingFade") and davy_script_text.contains("STAGE2_MISSION_TWO_MUSIC") and mission_two_briefing_block.contains('STAGE2_MISSION_TWO_MUSIC = load("res://images/03 - Rob Zombie - Dragula.mp3") as AudioStream') and davy_script_text.contains("stage2_mission_two_music_player.play()") and mission_two_briefing_block.contains("_create_road_transition_briefing_panel(") and mission_two_briefing_block.contains("Woodlawn Road to South Pelham") and mission_two_briefing_block.contains("Continue down Woodlawn Road and make your way to South Pelham. Al is still waiting for you at Toke Cannabis.") and not mission_two_briefing_block.contains("CLICK HERE TO CONTINUE") and mission_two_briefing_block.contains("_complete_stage2_mission_two_briefing") and mission_two_briefing_block.find("_create_road_transition_briefing_panel(") < mission_two_briefing_block.find("splash_layer.add_child(fade)"), "Mission Two must show the exact route objective in the shared Stage One briefing panel above the shared fade, retain the established timed fades, and continue into gameplay with Dragula already playing."): return
	if not _check(mission_two_sequence_block.contains("STAGE2_GOLDEN_VARIETY_PULL_OUT_AUDIO") and mission_two_sequence_block.contains("exit_layer.hide()") and mission_two_sequence_block.contains("exit_layer.queue_free()") and mission_two_sequence_block.find("STAGE2_GOLDEN_VARIETY_PULL_OUT_AUDIO") < mission_two_sequence_block.find("exit_layer.hide()") and mission_two_sequence_block.find("exit_layer.hide()") < mission_two_sequence_block.find("_show_stage_two_mission_two_briefing()") and not mission_two_sequence_block.contains("var cover := create_tween()"), "The Mission Two briefing must replace the Golden Variety image immediately after the pull-out screech, without an additional outgoing black-cover pause."): return
	var south_pelham_brief_start := davy_script_text.find("func _show_stage_two_south_pelham_briefing()")
	var south_pelham_brief_end := davy_script_text.find("\nfunc ", south_pelham_brief_start + 8)
	var south_pelham_brief_block := davy_script_text.substr(south_pelham_brief_start, south_pelham_brief_end - south_pelham_brief_start)
	var stage2_physics_start := davy_script_text.find("func _physics_process(delta: float) -> void:")
	var stage2_physics_end := davy_script_text.find("\nfunc ", stage2_physics_start + 8)
	var stage2_physics_block := davy_script_text.substr(stage2_physics_start, stage2_physics_end - stage2_physics_start)
	if not _check(stage2_physics_block.contains("_is_stage2_truck_fully_offscreen(viewport.x)") and stage2_physics_block.contains("_finish_stage2_driving_sequence()"), "The Stage Two completion handler must be reached only after the truck is fully off-screen."):
		return
	var finish_sequence_start := davy_script_text.find("func _finish_stage2_driving_sequence()")
	var finish_sequence_end := davy_script_text.find("\nfunc ", finish_sequence_start + 8)
	var finish_sequence_block := davy_script_text.substr(finish_sequence_start, finish_sequence_end - finish_sequence_start)
	var south_pelham_drive_start := davy_script_text.find("func _begin_stage2_south_pelham_driving()")
	var south_pelham_drive_end := davy_script_text.find("\nfunc ", south_pelham_drive_start + 8)
	var south_pelham_drive_block := davy_script_text.substr(south_pelham_drive_start, south_pelham_drive_end - south_pelham_drive_start)
	var south_pelham_preload_start := davy_script_text.find("func _start_stage2_south_pelham_preload()")
	var south_pelham_preload_end := davy_script_text.find("\nfunc ", south_pelham_preload_start + 8)
	var south_pelham_preload_block := davy_script_text.substr(south_pelham_preload_start, south_pelham_preload_end - south_pelham_preload_start)
	if not _check(south_pelham_preload_block.contains("res://images/Riding 1.jpg") and south_pelham_preload_block.contains("res://images/Riding 15.jpg") and south_pelham_preload_block.contains("res://images/tune radio.mp3") and south_pelham_preload_block.contains("res://images/John and Gill rollin.mp3") and south_pelham_preload_block.contains("res://images/Ridin Dirty - Chamillionaire.mp3") and south_pelham_preload_block.contains("res://scripts/cutscene_controller.gd") and south_pelham_preload_block.contains("res://shaders/cutscene_fx.gdshader"), "Pipeline Three must preload all fifteen finale frames, all three audio tracks, the controller and its shader before the truck reaches the end of South Pelham."): return
	var mission_one_cinematic_start := davy_script_text.find("func _start_stage_two_opening_cinematic()")
	var mission_one_cinematic_end := davy_script_text.find("func _on_stage_two_cinematic_audio_finished()", mission_one_cinematic_start)
	var mission_one_cinematic_block := davy_script_text.substr(mission_one_cinematic_start, mission_one_cinematic_end - mission_one_cinematic_start)
	if not _check(not mission_one_cinematic_block.contains("cutscene_controller.gd") and not mission_one_cinematic_block.contains("start_cutscene") and davy_script_text.contains('stage_two_cutscene_layer.name = "StageTwoFinaleDrivingCinematic"'), "The Riding montage must be absent from Mission One's opening and wired only as the Stage Two finale."): return
	if not _check(mission_one_cinematic_block.contains("stage_two_cutscene_audio_player.stream.get_length()") and mission_one_cinematic_block.contains('call_deferred("_run_stage_one_briefing_loading_timer", stage_two_cutscene_layer, dialogue_duration)') and mission_one_cinematic_block.find("dialogue_duration") < mission_one_cinematic_block.find("stage_two_cutscene_audio_player.play()"), "Stage Two Mission One must show the shared loading bar on Gil's opening dialogue and complete it against the spoken audio duration."): return
	if not _check(mission_two_briefing_block.contains("await _run_stage_one_briefing_loading_timer(splash_layer, BRIEFING_DISPLAY_SECONDS)") and mission_two_briefing_block.find("_start_stage2_mission_two_preload()") < mission_two_briefing_block.find("_run_stage_one_briefing_loading_timer") and mission_two_briefing_block.contains("while not stage2_mission_two_preload_ready"), "Mission Two must display its loading bar during the existing briefing segment while Pipeline Two prepares, then wait for real readiness."): return
	if not _check(south_pelham_brief_block.contains("STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE") and south_pelham_brief_block.contains('STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE = load("res://images/South Pelham brief.png") as Texture2D') and south_pelham_brief_block.contains("South Pelham Road") and south_pelham_brief_block.contains("_create_road_transition_briefing_panel(") and south_pelham_brief_block.contains("await _run_stage_one_briefing_loading_timer(splash_layer, BRIEFING_DISPLAY_SECONDS)") and south_pelham_brief_block.find("_start_stage2_south_pelham_preload()") > south_pelham_brief_block.find("await reveal.finished") and south_pelham_brief_block.contains("while not stage2_south_pelham_preload_ready") and south_pelham_brief_block.contains("_begin_stage2_south_pelham_driving()") and not south_pelham_brief_block.contains("_show_map_screen()") and not south_pelham_brief_block.contains("unlock_only") and south_pelham_brief_block.contains("active_slot_unlocked_stage2_mission_three = true") and south_pelham_brief_block.contains("_save_slot_progress()"), "South Pelham briefing must show its loading bar during Pipeline Three, unlock Mission Three at briefing display, and launch driving only after readiness."): return
	if not _check(finish_sequence_block.contains("not stage2_south_pelham_segment_active") and finish_sequence_block.contains("_show_stage_two_south_pelham_briefing()") and finish_sequence_block.find("_show_stage_two_south_pelham_briefing(true)") < finish_sequence_block.find("stage2_truck_layer.queue_free()") and finish_sequence_block.contains("_start_stage2_finale_cinematic()"), "Woodlawn completion must preserve the reusable driving scene for Mission Three, and Mission Three completion must start the finale cinematic after truck exit."): return
	if not _check(south_pelham_drive_block.contains("STAGE2_SOUTH_PELHAM_DRIVING_IMAGE") and south_pelham_drive_block.contains("stage2_south_pelham_preload_ready") and south_pelham_drive_block.contains("stage2_drive_clown_layer.visible = true") and south_pelham_drive_block.contains("stage2_truck_root") and not south_pelham_drive_block.contains("_create_stage2_police_encounter()") and south_pelham_preload_block.contains("res://images/South Pelham.png") and south_pelham_preload_block.contains('STAGE2_SOUTH_PELHAM_DRIVING_IMAGE = load("res://images/South Pelham.png") as Texture2D') and not south_pelham_preload_block.contains("Pig 1.png") and davy_script_text.contains("var STAGE2_SOUTH_PELHAM_DRIVING_IMAGE: Texture2D") and not davy_script_text.contains('preload("res://images/South Pelham.png")'), "South Pelham must reuse the prepared truck and clown systems on its supplied panorama without pulling Mission Two police assets into Pipeline Three."): return

	if not _check(davy_script_text.contains('cfg.set_value(section, "unlocked_stage2_mission_three", active_slot_unlocked_stage2_mission_three)') and davy_script_text.contains('cfg.get_value(section, "unlocked_stage2_mission_three", false)') and davy_script_text.contains('cfg.set_value(section, "progress_label", active_slot_progress_label)') and davy_script_text.contains('cfg.get_value(section, "progress_label", _slot_summary(cfg, slot_index))') and davy_script_text.contains('active_slot_progress_label = "Stage 2 — Mission 2: Woodlawn to South Pelham"') and davy_script_text.contains('active_slot_progress_label = "Stage 2 — Mission 3: South Pelham — Make your way to Toke Cannabis"'), "Stage Two mission-three unlock and Continue progress description must persist per save slot."): return
	if not _check(davy_script_text.contains('edit.pressed.connect(_show_save_slot_editor)') and davy_script_text.contains('delete.pressed.connect(_show_delete_save_confirmation.bind(i))') and davy_script_text.contains('yes.pressed.connect(_delete_save_slot.bind(slot_index))') and davy_script_text.contains('no.pressed.connect(_show_save_slot_editor)') and davy_script_text.contains('cfg.erase_section(section)') and davy_script_text.contains('trash_icon.name = "DeleteTrashCanIcon"') and davy_script_text.contains('panel.anchor_top = 0.22') and davy_script_text.contains('panel.anchor_bottom = 0.78'), "Save-slot Edit must reuse the regular slot labels, show a drawn trash-can icon, use the tightened layout, and retain explicit Yes/No deletion."): return
	if not _check(davy_script_text.contains('var marker := _make_checkpoint_marker(0.455, 0.14, 0.525, 0.28, false)'), "Mission Two map marker must move down while preserving its horizontal placement."): return
	if not _check(davy_script_text.contains('cfg.set_value(section, "unlocked_stage2_mission_two", active_slot_unlocked_stage2_mission_two)') and davy_script_text.contains('cfg.get_value(section, "unlocked_stage2_mission_two", false)') and davy_script_text.contains("active_slot_unlocked_stage2_mission_two = true"), "Mission Two checkpoint unlock must be saved at briefing appearance and restored with the save slot."): return
	# Verify the second checkpoint is hidden before the briefing unlock and
	# appears beside Mission One afterward; Missions Three and Four stay absent.
	if is_instance_valid(street_three_cinematic):
		street_three_cinematic.queue_free()
	game.set("stage2_street3_cinematic_layer", null)
	game.set("stage2_street3_cinematic_finished", true)
	game.set("active_slot_unlocked_stage2_mission_two", false)
	game.call("_show_map_screen")
	await get_tree().process_frame
	var stage_two_return_map := game.get("map_layer") as CanvasLayer
	if not _check(stage_two_return_map != null and stage_two_return_map.find_child("StageTwoMissionOneMarker", true, false) != null and stage_two_return_map.find_child("StageTwoMissionTwoMarker", true, false) == null and stage_two_return_map.find_child("StageTwoMissionThreeMarker", true, false) == null and stage_two_return_map.find_child("StageTwoMissionFourMarker", true, false) == null, "Before Mission Two briefing appears, only the first Stage Two X must be visible."): return
	stage_two_return_map.queue_free()
	game.set("map_layer", null)
	game.set("active_slot_unlocked_stage2_mission_two", true)
	game.call("_show_map_screen")
	await get_tree().process_frame
	stage_two_return_map = game.get("map_layer") as CanvasLayer
	var stage_two_mission_two_marker := stage_two_return_map.find_child("StageTwoMissionTwoMarker", true, false) as TextureRect if stage_two_return_map != null else null
	var stage_two_mission_two_hitbox := stage_two_return_map.find_child("StageTwoMissionTwoHitbox", true, false) as Button if stage_two_return_map != null else null
	if not _check(davy_script_text.contains("hitbox.pressed.connect(_play_map_click)\n\thitbox.pressed.connect(_show_stage_two_mission_two_briefing)") and stage_two_return_map != null and stage_two_return_map.find_child("StageTwoMissionOneMarker", true, false) != null and stage_two_mission_two_marker != null and is_equal_approx(stage_two_mission_two_marker.anchor_left, 0.455) and is_equal_approx(stage_two_mission_two_marker.anchor_right, 0.525) and is_equal_approx(stage_two_mission_two_marker.anchor_top, 0.14) and is_equal_approx(stage_two_mission_two_marker.anchor_bottom, 0.28) and stage_two_mission_two_hitbox != null and stage_two_mission_two_hitbox.is_connected("pressed", game._show_stage_two_mission_two_briefing) and is_equal_approx(stage_two_mission_two_hitbox.anchor_top, 0.09) and is_equal_approx(stage_two_mission_two_hitbox.anchor_bottom, 0.29) and davy_script_text.contains("if not active_slot_unlocked_stage2_mission_two:") and stage_two_return_map.find_child("StageTwoMissionThreeMarker", true, false) == null and stage_two_return_map.find_child("StageTwoMissionFourMarker", true, false) == null, "Once Mission One is complete, the second X must sit lower on the road, become the only pulsing mission marker, and remain clickable while future X markers stay hidden."): return
	stage_two_return_map.queue_free()
	game.set("map_layer", null)
	game.set("active_slot_unlocked_stage2_mission_three", false)
	game.call("_show_map_screen")
	await get_tree().process_frame
	stage_two_return_map = game.get("map_layer") as CanvasLayer
	if not _check(stage_two_return_map != null and stage_two_return_map.find_child("StageTwoMissionThreeMarker", true, false) == null, "Mission Three must remain hidden until its South Pelham briefing is actually displayed."): return
	stage_two_return_map.queue_free()
	game.set("map_layer", null)
	game.set("active_slot_unlocked_stage2_mission_three", true)
	game.call("_show_map_screen")
	await get_tree().process_frame
	stage_two_return_map = game.get("map_layer") as CanvasLayer
	var stage_two_mission_three_marker := stage_two_return_map.find_child("StageTwoMissionThreeMarker", true, false) as TextureRect if stage_two_return_map != null else null
	var stage_two_mission_three_hitbox := stage_two_return_map.find_child("StageTwoMissionThreeHitbox", true, false) as Button if stage_two_return_map != null else null
	if not _check(stage_two_mission_three_marker != null and is_equal_approx(stage_two_mission_three_marker.anchor_left, 0.0113) and is_equal_approx(stage_two_mission_three_marker.anchor_right, 0.0813) and is_equal_approx(stage_two_mission_three_marker.anchor_top, 0.1680) and is_equal_approx(stage_two_mission_three_marker.anchor_bottom, 0.3080) and stage_two_mission_three_hitbox != null and stage_two_mission_three_hitbox.is_connected("pressed", game._show_stage_two_mission_three_briefing), "Mission Three X must be centred on the Woodlawn/South Pelham junction and open the South Pelham briefing."): return
	if not _check(davy_script_text.contains('stage2_current_mission = 3') and davy_script_text.contains('if stage2_current_mission == 3 and stage2_south_pelham_segment_active:') and davy_script_text.contains('stage2_south_pelham_segment_active = false') and davy_script_text.contains('func _show_stage_two_mission_three_briefing()') and davy_script_text.contains('func _start_stage2_south_pelham_preload()'), "South Pelham must run as an independently selectable third mission with its own briefing-started preload pipeline."): return
	game.call("_show_stage_two_mission_three_briefing")
	await get_tree().process_frame
	var south_pelham_briefing_layer := game.get("splash_layer") as CanvasLayer
	var south_pelham_pipeline_wait := 0
	while not bool(game.get("stage2_south_pelham_preload_ready")) and not bool(game.get("stage2_south_pelham_preload_failed")) and south_pelham_pipeline_wait < 600:
		await get_tree().process_frame
		south_pelham_pipeline_wait += 1
	if not _check(south_pelham_briefing_layer != null and south_pelham_briefing_layer.name == "StageTwoSouthPelhamBriefing" and bool(game.get("stage2_south_pelham_preload_started")) and bool(game.get("stage2_south_pelham_preload_ready")) and game.get("stage2_blended_panorama") == game.get("stage2_mission_two_panorama") and is_instance_valid(game.get("stage2_truck_root")) and is_instance_valid(game.get("stage2_drive_clown_layer")) and game.get("stage2_drive_clowns").size() >= 12, "Pipeline Three must prepare the South Pelham road, truck, controls and complete clown wave while its briefing is displayed."): return
	if is_instance_valid(game.get("splash_layer")):
		(game.get("splash_layer") as CanvasLayer).queue_free()
	game.set("splash_layer", null)
	if is_instance_valid(stage_two_return_map) and not stage_two_return_map.is_queued_for_deletion():
		stage_two_return_map.queue_free()
	game.set("map_layer", null)
	# Both real briefing methods above are asynchronous: Pipeline Two's briefing
	# can finish its display timer and enter driving, while Pipeline Three's
	# briefing is still waiting on its own display timer. Removing the briefing
	# layer makes the latter return safely; drain that timer before changing the
	# shared game instance to Stage One/save-slot tests.
	await get_tree().create_timer(3.75).timeout
	# Start Mission Three's real prepared drive, then exercise the same off-screen
	# completion handler used when the truck fully clears the right edge.
	game.call("_begin_stage2_south_pelham_driving")
	await get_tree().process_frame
	if not _check(bool(game.get("stage2_driving_active")) and bool(game.get("stage2_south_pelham_segment_active")), "Mission Three must enter the prepared South Pelham driving sequence before its finale can trigger."): return
	game.call("_finish_stage2_driving_sequence")
	await get_tree().process_frame
	var stage_two_finale := game.get("stage_two_cutscene_layer") as CanvasLayer
	var stage_two_finale_radio := stage_two_finale.get_node_or_null("RadioPlayer") as AudioStreamPlayer if stage_two_finale != null else null
	if not _check(stage_two_finale != null and stage_two_finale.name == "StageTwoFinaleDrivingCinematic" and stage_two_finale_radio != null and stage_two_finale_radio.playing and game.get("map_layer") == null and not bool(game.get("stage2_driving_active")), "Only after the Mission Three truck exits the screen must the 15-frame finale begin, before returning to the Stage Two map."): return
	stage_two_finale.call("_on_radio_finished")
	stage_two_finale.call("_on_dialogue_finished")
	await get_tree().process_frame
	if not _check(game.get("stage_two_cutscene_layer") == null and game.get("map_layer") != null and game.get("map_layer").find_child("StageTwoMapArtwork", true, false) != null, "The Stage Two map must return only after the finale dialogue completes and all finale audio is stopped."): return
	# Use the game's normal driving teardown to release its live actors, police,
	# music players and invalidate all three pipeline readiness states. The
	# preload-only warmup and atmosphere nodes are separate from that teardown.
	game.call("_clear_stage2_driving_layers")
	# Release cached police atlases and the two large panorama references as
	# well; the runtime keeps these caches for replay, but this smoke-test game
	# instance is about to leave Stage Two permanently.
	game.call("_clear_stage2_police_encounter", true)
	game.set("stage2_mission_two_panorama", null)
	game.set("stage2_blended_panorama", null)
	for stage_two_node_property in ["stage2_enemy_sprite_warmup_layer", "horror_atmosphere"]:
		var stage_two_node := game.get(stage_two_node_property) as Node
		if is_instance_valid(stage_two_node) and not stage_two_node.is_queued_for_deletion():
			stage_two_node.queue_free()
		game.set(stage_two_node_property, null)
	# One-shot impact/cinematic players are sometimes parented to the game root
	# rather than a driving sub-layer. Stop and release every remaining Stage 2
	# player so no playback or stream reference survives this boundary.
	for stage_two_audio_node in game.find_children("*", "AudioStreamPlayer", true, false):
		var stage_two_audio_player := stage_two_audio_node as AudioStreamPlayer
		if stage_two_audio_player != null and (stage_two_audio_player.name.begins_with("Stage2") or stage_two_audio_player.name.begins_with("StageTwo")):
			stage_two_audio_player.stop()
			stage_two_audio_player.stream = null
			if not stage_two_audio_player.is_queued_for_deletion():
				stage_two_audio_player.queue_free()
	game.set("stage2_driving_active", false)
	game.set("game_started", false)
	game.set("stage2_current_mission", saved_mission_for_police_test)
	game.set("stage2_street3_cinematic_finished", false)
	# Mission Two/Three briefings save unlocks as soon as they appear. Restore
	# and persist the Stage One baseline before the independent-slot assertions;
	# changing only the in-memory flags left slot_1 marked as a Stage Two save.
	game.set("active_stage_id", "woodlawn_suburbs")
	game.set("active_slot_unlocked_stage2", false)
	game.set("active_slot_unlocked_stage2_mission_two", false)
	game.set("active_slot_unlocked_stage2_mission_three", false)
	game.set("active_slot_progress_label", "Stage 1 — Newleaf Crescent")
	game.set("active_slot_area", "Newleaf Crescent")
	if not _check(bool(game.call("_save_slot_progress")), "Stage Two smoke-test teardown must persist the restored Stage One save-slot baseline."): return
	game.call("_show_stage_select_screen")
	await get_tree().process_frame
	stage_select = game.get("stage_select_layer")
	stage_button = stage_select.find_child("WoodlawnSuburbsStageButton", true, false) as Button if stage_select != null else null
	if not _check(stage_select != null and stage_button != null, "Returning from the Stage 2 briefing must restore Stage Select."): return
	game.call("_on_stage_selected", "woodlawn_suburbs")
	await get_tree().process_frame
	var map_layer: CanvasLayer = game.get("map_layer")
	if not _check(map_layer != null and game.get("stage_select_layer") == null and not bool(game.get("game_started")), "Selecting Woodlawn Suburbs must open the existing Mission Select screen."): return
	var stage_return_button := map_layer.find_child("ReturnToStageSelectButton", true, false) as Button
	if not _check(davy_script_text.contains("stage_return.pressed.connect(_run_title_button_action.bind(stage_return, _return_to_stage_select))") and stage_return_button != null and stage_return_button.text == "RETURN TO STAGE SELECT" and stage_return_button.flat and stage_return_button.get_theme_stylebox("normal") is StyleBoxEmpty and stage_return_button.get_theme_stylebox("hover") is StyleBoxEmpty and stage_return_button.get_theme_stylebox("pressed") is StyleBoxEmpty and game.get_script().source_code.contains("stage_return_pulse"), "Mission Select must show a text-only white pulsing Return to Stage Select shortcut in the top-right corner."): return
	var map_art := map_layer.get_child(0) as TextureRect
	if not _check(map_art != null and map_art.texture.resource_path == "res://images/stage 1 map.jpeg", "New Mission Select artwork missing."): return
	if not _check(map_art.stretch_mode == TextureRect.STRETCH_SCALE and map_art.anchor_left == 0.0 and map_art.anchor_top == 0.0 and map_art.anchor_right == 1.0 and map_art.anchor_bottom == 1.0, "Mission artwork must fill widescreen without cropping."): return
	var mission_header := map_layer.find_child("MissionSelectHeaderOverlay", true, false) as Control
	var mission_stage_title := map_layer.find_child("MissionSelectStageTitle", true, false) as Label
	var mission_location_title := map_layer.find_child("MissionSelectLocationTitle", true, false) as Label
	var mission_screen_title := map_layer.find_child("MissionSelectScreenTitle", true, false) as Label
	if not _check(mission_header != null and is_equal_approx(mission_header.offset_bottom, 52.0) and mission_header.mouse_filter == Control.MOUSE_FILTER_IGNORE, "Mission Select must use a shallow 52px full-width header that does not intercept map taps."): return
	if not _check(mission_stage_title != null and mission_stage_title.text == "STAGE ONE" and mission_location_title != null and mission_location_title.text == "WOODLAWN SUBURBS" and mission_screen_title != null and mission_screen_title.text == "MISSION SELECT" and game.get_script().source_code.contains("func _create_mission_select_header(stage_title: String, location_title: String, screen_title: String)"), "Mission Select header must use the approved three-line copy and a reusable stage-title template."): return
	var john_marker := map_layer.get_child(1) as TextureRect
	if not _check(john_marker != null and john_marker.name == "JohnHouseCheckpointMarker" and john_marker.texture.resource_path == "res://images/map_checkpoint_x.svg", "John's Silvan Drive checkpoint marker is missing."): return
	var marker_button := map_layer.get_child(2) as Button
	if not _check(marker_button != null and marker_button.name == "JohnHouseCheckpointHitbox" and is_equal_approx(marker_button.anchor_left, 0.79) and is_equal_approx(marker_button.anchor_right, 0.835) and is_equal_approx(marker_button.anchor_top, 0.745) and is_equal_approx(marker_button.anchor_bottom, 0.855), "John's marker tap area must match the marker between the fourth and fifth houses right of SILVAN DR."): return
	if not _check(game.get_script().source_code.contains("john_hitbox.pressed.connect(_show_stage_one_splash)") and game.get_script().source_code.contains("john_hitbox.pressed.connect(_play_map_click)"), "Tapping John's checkpoint must play the map click and open the selected mission."): return
	if not _check(map_layer.get_child_count() == 5, "A new save must show the map, one John checkpoint marker, its matching tap target, and the Stage Select shortcut."): return
	if not _check(map_art.material == null and not game.get_script().source_code.contains("func _remove_old_david_house_marker"), "The clean supplied Mission Select artwork must be displayed directly without old-marker cleanup."): return
	if not _check(game.get_script().source_code.contains("if active_slot_unlocked_mcrae:") and not game.get_script().source_code.contains("LeasideCheckpointMarker") and game.get_script().source_code.contains("func _slot_section(slot_index: int)") and game.get_script().source_code.contains("func _show_overwrite_confirmation"), "Separate checkpoint visibility and three-slot save management are missing."): return
	var slot_cfg := ConfigFile.new()
	if not _check(slot_cfg.load("user://dorval_save.cfg") == OK and bool(slot_cfg.get_value("slot_1", "available", false)) and not bool(slot_cfg.get_value("slot_1", "unlocked_leaside", true)) and int(slot_cfg.get_value("slot_1", "lives", -1)) == 3, "New Game must create a fresh first slot with only John's House unlocked and three lives."): return
	game.call("_begin_fresh_save_slot", 1)
	await get_tree().process_frame
	# _begin_fresh_save_slot is a real New Game path and starts the full intro.
	# Finish it here rather than leaving its soundtrack/tween running while the
	# next slot is created and the shared instance moves into Continue tests.
	game.call("_finish_intro_sequence")
	await get_tree().create_timer(0.55).timeout
	if not _check(slot_cfg.load("user://dorval_save.cfg") == OK and bool(slot_cfg.get_value("slot_1", "available", false)) and bool(slot_cfg.get_value("slot_2", "available", false)), "Creating a second save slot must preserve the first slot."): return
	game.call("_begin_fresh_save_slot", 2)
	await get_tree().process_frame
	game.call("_finish_intro_sequence")
	await get_tree().create_timer(0.55).timeout
	if not _check(slot_cfg.load("user://dorval_save.cfg") == OK and bool(slot_cfg.get_value("slot_1", "available", false)) and bool(slot_cfg.get_value("slot_2", "available", false)) and bool(slot_cfg.get_value("slot_3", "available", false)), "Creating the third save slot must preserve both existing slots."): return
	game.set("active_save_slot", 2)
	game.set("active_slot_unlocked_leaside", true)
	game.set("active_slot_unlocked_mcrae", false)
	game.set("active_slot_area", "Leaside Drive")
	game.set("has_slingshot", true)
	game.set("player_lives", 2)
	game.call("_save_slot_progress")
	game.call("_on_save_slot_selected", 2, false)
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	if not _check(int(game.get("active_save_slot")) == 2 and bool(game.get("active_slot_unlocked_leaside")) and not bool(game.get("active_slot_unlocked_mcrae")) and bool(game.get("has_slingshot")) and str(game.get("active_slot_area")) == "Leaside Drive" and int(game.get("player_lives")) == 2 and map_layer != null and map_layer.get_child_count() == 5, "Continue before McRae must restore progress and inventory without showing a second map marker."): return
	game.set("active_slot_unlocked_mcrae", true)
	game.call("_save_slot_progress")
	game.call("_on_save_slot_selected", 2, false)
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	if not _check(bool(game.get("active_slot_unlocked_leaside")) and bool(game.get("active_slot_unlocked_mcrae")) and map_layer != null and map_layer.get_child_count() == 7 and map_layer.get_node_or_null("McRaeCheckpointMarker") != null, "Continue after McRae must restore exactly one additional intersection marker."): return
	var saved_cfg := ConfigFile.new()
	if not _check(saved_cfg.load("user://dorval_save.cfg") == OK and bool(saved_cfg.get_value("slot_3", "unlocked_leaside", false)) and bool(saved_cfg.get_value("slot_3", "unlocked_mcrae", false)), "Both checkpoint unlocks must persist independently in the save slot."): return
	game.call("_on_save_slot_selected", 0, false)
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	if not _check(int(game.get("active_save_slot")) == 0 and not bool(game.get("active_slot_unlocked_leaside")) and not bool(game.get("has_slingshot")) and map_layer != null and map_layer.get_child_count() == 5, "Selecting another slot must load its independent progress without leaking another slot's unlocks or inventory."): return
	# Continue must restore the stage map from the selected slot without rewriting its saved progress.
	game.set("active_slot_unlocked_stage2", true)
	game.set("active_slot_progress_label", "Stage 2 — Mission 2: Woodlawn to South Pelham")
	if not _check(bool(game.call("_save_slot_progress")), "Stage Two unlock must save to the selected slot before the Continue regression."): return
	game.call("_on_save_slot_selected", 0, false)
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	map_art = map_layer.get_child(0) as TextureRect if map_layer != null else null
	if not _check(str(game.get("active_stage_id")) == "stage_two" and map_art != null and map_art.texture.resource_path == "res://images/Stage 2 map.jpg" and str(game.get("active_slot_progress_label")) == "Stage 2 — Mission 2: Woodlawn to South Pelham", "Continue must reopen the Stage Two map and preserve the selected slot progress label."): return
	game.set("active_slot_unlocked_stage2", false)
	game.set("active_slot_progress_label", "Stage 1 — Newleaf Crescent")
	if not _check(bool(game.call("_save_slot_progress")), "Restoring the Stage One test slot must save successfully."): return
	game.call("_on_save_slot_selected", 0, false)
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	map_art = map_layer.get_child(0) as TextureRect if map_layer != null else null
	if not _check(str(game.get("active_stage_id")) == "woodlawn_suburbs" and map_art != null and map_art.texture.resource_path == "res://images/stage 1 map.jpeg", "Continue must keep a Stage One save on the Stage One map."): return
	game.set("active_slot_unlocked_leaside", true)
	game.call("_show_map_screen")
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	if not _check(map_layer != null and map_layer.get_child_count() == 5 and map_layer.get_node_or_null("McRaeCheckpointMarker") == null, "Leaside progress alone must not add a second mission marker."): return
	game.set("active_slot_unlocked_leaside", false)
	game.set("active_slot_unlocked_mcrae", false)
	game.call("_show_map_screen")
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	marker_button = map_layer.get_child(2) as Button
	if not _check(map_layer.get_child_count() == 5, "A slot without the Leaside unlock must show only the John checkpoint X."): return
	game.set("active_slot_unlocked_leaside", true)
	game.set("active_slot_unlocked_mcrae", false)
	game.call("_show_map_screen")
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	if not _check(map_layer.get_child_count() == 5 and map_layer.get_node_or_null("McRaeCheckpointMarker") == null, "Reaching Leaside must still show only the John house marker."): return
	game.set("active_slot_unlocked_mcrae", true)
	game.call("_show_map_screen")
	await get_tree().process_frame
	map_layer = game.get("map_layer")
	var mcrae_marker := map_layer.get_node_or_null("McRaeCheckpointMarker") as TextureRect
	if not _check(map_layer.get_child_count() == 7 and mcrae_marker != null and mcrae_marker.texture != null and mcrae_marker.texture.resource_path == "res://images/map_checkpoint_x.svg" and is_equal_approx(mcrae_marker.anchor_left, 0.528) and is_equal_approx(mcrae_marker.anchor_right, 0.608) and is_equal_approx(mcrae_marker.anchor_top, 0.62) and is_equal_approx(mcrae_marker.anchor_bottom, 0.75), "Reaching McRae must add exactly one red X at the Leeside–McRae intersection."): return
	var mcrae_checkpoint_start := davy_script_text.find("func _show_mcrae_checkpoint_from_map()")
	var mcrae_checkpoint_end := davy_script_text.find("\nfunc ", mcrae_checkpoint_start + 8)
	var mcrae_checkpoint_block := davy_script_text.substr(mcrae_checkpoint_start, mcrae_checkpoint_end - mcrae_checkpoint_start)
	var newleaf_checkpoint_start := davy_script_text.find("func _show_newleaf_checkpoint_from_map()")
	var newleaf_checkpoint_end := davy_script_text.find("\nfunc ", newleaf_checkpoint_start + 8)
	var newleaf_checkpoint_block := davy_script_text.substr(newleaf_checkpoint_start, newleaf_checkpoint_end - newleaf_checkpoint_start)
	var woodlawn_checkpoint_start := davy_script_text.find("func _show_woodlawn_checkpoint_from_map()")
	var woodlawn_checkpoint_end := davy_script_text.find("\nfunc ", woodlawn_checkpoint_start + 8)
	var woodlawn_checkpoint_block := davy_script_text.substr(woodlawn_checkpoint_start, woodlawn_checkpoint_end - woodlawn_checkpoint_start)
	var playground_checkpoint_start := davy_script_text.find("func _show_woodlawn_park_checkpoint_from_map()")
	var playground_checkpoint_end := davy_script_text.find("\nfunc ", playground_checkpoint_start + 8)
	var playground_checkpoint_block := davy_script_text.substr(playground_checkpoint_start, playground_checkpoint_end - playground_checkpoint_start)
	if not _check(game.get_script().source_code.contains("mcrae_hitbox.pressed.connect(_show_mcrae_checkpoint_from_map)") and mcrae_checkpoint_block.contains('_start_game(world_end - 45.0, 475.0)') and mcrae_checkpoint_block.contains('player.get_child(0).set("facing", -1.0)') and newleaf_checkpoint_block.contains('_start_game(55.0, 475.0)') and newleaf_checkpoint_block.contains('player.get_child(0).set("facing", 1.0)') and woodlawn_checkpoint_block.contains('_start_game(world_end - 320.0, 475.0)') and woodlawn_checkpoint_block.contains('player.get_child(0).set("facing", -1.0)') and playground_checkpoint_block.contains('_start_game(world_end - 320.0, 475.0)') and playground_checkpoint_block.contains('player.get_child(0).set("facing", -1.0)'), "Direct Mission Select checkpoint loads must preserve the correct entry side and facing for McRae, Newleaf, Woodlawn and the playground."): return
	var map_music := game.get("music_player") as AudioStreamPlayer
	if not _check(map_music != null and map_music.stream.resource_path == "res://images/28. Holy Sanctuary.wav", "Sanctuary background music missing."): return

	marker_button.emit_signal("pressed")
	await get_tree().process_frame
	var map_sfx := game.get("sfx_player") as AudioStreamPlayer
	if not _check(map_sfx != null and map_sfx.stream.resource_path == "res://images/sword-shine.mp3", "Red X sword click sound missing."): return
	var splash: CanvasLayer = game.get("splash_layer")
	if not _check(splash != null and not bool(game.get("game_started")), "John's House briefing missing."): return
	var house_art := splash.get_node_or_null("StageOneBackground") as TextureRect
	var house_material := house_art.material as ShaderMaterial if house_art != null else null
	if not _check(house_art != null and house_art.texture.resource_path == "res://images/Stage 1 Begin Mission.jpg", "New John's House briefing artwork missing."): return
	if not _check(house_art.stretch_mode == TextureRect.STRETCH_KEEP_ASPECT_COVERED and house_material != null and house_material.shader.code.contains("fog_alpha") and game.get_script().source_code.contains("ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material()"), "Stage One house artwork must use the shared transition-screen framing and atmospheric treatment."): return
	var stage_panel := splash.get_node_or_null("StageOneBriefingPanel") as PanelContainer
	var stage_heading := stage_panel.find_child("StageOneHeading", true, false) as Label if stage_panel != null else null
	if not _check(stage_heading != null and stage_heading.text == "STAGE 1  —  JOHN'S HOUSE", "Stage heading incorrect."): return
	var mission_text := stage_panel.find_child("StageOneObjective", true, false) as Label if stage_panel != null else null
	if not _check(mission_text != null and mission_text.text == "Make your way along Leaside Drive to Woodlawn Park.", "Mission description incorrect."): return
	var begin_button := stage_panel.find_child("StageOneBeginButton", true, false) as Button if stage_panel != null else null
	if not _check(stage_panel != null and begin_button != null and begin_button.text == "CLICK HERE TO BEGIN MISSION", "Stage briefing must use the shared transition panel and a visible, functional begin button."): return
	if not _check(splash.get_child_count() == 2 and game.get_script().source_code.contains("func _create_transition_briefing_panel("), "Stage One must use the reusable transition briefing layout intended for future stages."): return
	var stage_panel_style := stage_panel.get_theme_stylebox("panel") as StyleBoxFlat
	if not _check(stage_panel_style != null and stage_panel_style.bg_color == Color("#08070c") and stage_panel_style.border_color == Color("#b10e2d") and stage_panel_style.get_corner_radius(0) == 9, "Stage One briefing panel must match the established dark crimson transition-screen frame."): return
	begin_button.emit_signal("pressed")
	var start_sfx := game.get("sfx_player") as AudioStreamPlayer
	if not _check(start_sfx != null and start_sfx.stream.resource_path == "res://images/freesound_community-game-start-6104.mp3", "Start Mission must use the title-screen game-start click sound."): return
	if start_sfx.playing:
		var start_sfx_wait := maxf(start_sfx.stream.get_length() + 2.0, 2.0)
		await get_tree().create_timer(start_sfx_wait).timeout
		if not _check(not start_sfx.playing, "The game-start click must finish within its measured stream duration."): return
	for _frame in range(10):
		await get_tree().process_frame
		var pending_audio := game.get("stage_one_cutscene_audio_player") as AudioStreamPlayer
		if is_instance_valid(pending_audio) and pending_audio.playing:
			break
	var cutscene_layer := game.get("stage_one_cutscene_layer") as CanvasLayer
	var cutscene_audio := game.get("stage_one_cutscene_audio_player") as AudioStreamPlayer
	var cutscene_artwork := cutscene_layer.get_node_or_null("StageOneCutsceneArtwork") as TextureRect if is_instance_valid(cutscene_layer) else null
	var cutscene_material := cutscene_artwork.material as ShaderMaterial if cutscene_artwork != null else null
	var cutscene_dialogue := cutscene_layer.find_child("StageOneCutsceneDialogue", true, false) as Label if is_instance_valid(cutscene_layer) else null
	if not _check(bool(game.get("stage_one_cutscene_active")) and not bool(game.get("game_started")) and is_instance_valid(cutscene_audio) and cutscene_audio.playing, "Start Mission must show the opening cutscene and play its voice track before gameplay begins."): return
	for _frame in range(3):
		await get_tree().process_frame
	var cutscene_loading_indicator := cutscene_layer.get_node_or_null("BriefingLoadingIndicator") as HBoxContainer
	var cutscene_progress_track := cutscene_layer.get_node_or_null("IntroProgressTrack") as ColorRect
	var cutscene_progress_fill := cutscene_layer.get_node_or_null("IntroProgressFill") as ColorRect
	if not _check(cutscene_loading_indicator != null and cutscene_loading_indicator.find_child("LoadingText", true, false) != null and cutscene_progress_track != null and cutscene_progress_fill != null and game.get_script().source_code.contains('var dialogue_duration := maxf(stage_one_cutscene_audio_player.stream.get_length(), 0.1)') and game.get_script().source_code.contains('call_deferred("_run_stage_one_briefing_loading_timer", stage_one_cutscene_layer, dialogue_duration)'), "The Stage One opening cutscene must show the standard LOADING indicator and bottom progress bar, timed to the spoken dialogue audio duration."): return
	var cutscene_finish_block_start: int = game.get_script().source_code.find("func _on_stage_one_cutscene_audio_finished()")
	var cutscene_finish_block_end: int = game.get_script().source_code.find("\nfunc ", cutscene_finish_block_start + 8)
	var cutscene_finish_block: String = game.get_script().source_code.substr(cutscene_finish_block_start, cutscene_finish_block_end - cutscene_finish_block_start)
	if not _check(cutscene_finish_block.contains('progress_fill.offset_right = get_viewport_rect().size.x') and cutscene_finish_block.contains("await get_tree().process_frame") and cutscene_finish_block.find("progress_fill.offset_right") < cutscene_finish_block.find("_begin_stage_one_mission()"), "The opening progress bar must reach 100% for a visible frame before the cutscene transitions into gameplay."): return
	if not _check(cutscene_artwork != null and cutscene_artwork.texture.resource_path == "res://images/stage1_cutscene/cutscene stage 1.jpeg" and cutscene_material != null and bool(cutscene_material.get_shader_parameter("sword_glow_enabled")), "The original Stage One cutscene image must use the atmospheric treatment with its localized sword glow."): return
	if not _check(cutscene_dialogue != null and cutscene_dialogue.text == "Welland's a sweaty demon orgy and the big top's burning—so clench up, cocksuckers, because I'm turning this whole circus into a fucking bloodbath.", "The Stage One dialogue popup must display the user's exact spoken line."): return
	var cutscene_panel := cutscene_layer.get_node_or_null("StageOneCutsceneDialoguePanel") as PanelContainer
	var cutscene_panel_style := cutscene_panel.get_theme_stylebox("panel") as StyleBoxFlat if cutscene_panel != null else null
	if not _check(cutscene_panel != null and is_equal_approx(cutscene_panel.anchor_top, 0.025) and is_equal_approx(cutscene_panel.anchor_bottom, 0.225) and cutscene_panel_style != null and cutscene_panel_style.bg_color == Color("#07060b") and cutscene_panel_style.border_color == Color("#b10e2d"), "The opening dialogue must use the established top-of-screen boss dialogue panel styling."): return
	# Cache stream timing before awaiting; the cutscene can free its audio node on completion.
	var cutscene_audio_stream_length := cutscene_audio.stream.get_length()
	var cutscene_audio_wait := maxf(cutscene_audio_stream_length + 2.0, 2.0)
	await get_tree().create_timer(cutscene_audio_wait).timeout
	var current_audio := game.get("stage_one_cutscene_audio_player") as AudioStreamPlayer
	var cutscene_audio_still_playing := is_instance_valid(current_audio) and current_audio.playing
	if not _check(not cutscene_audio_still_playing, "The Stage One voice track must finish within its measured stream duration."): return
	await get_tree().process_frame
	if not _check(not bool(game.get("stage_one_cutscene_active")) and bool(game.get("game_started")), "Level One must begin only after the opening voice track has actually finished."): return
	var heart_hud: Control = game.get("health_label")
	var game_script := game.get_script() as GDScript
	if not _check(heart_hud != null and is_equal_approx(heart_hud.custom_minimum_size.y, 82.0) and int(heart_hud.get("health")) == 5 and int(heart_hud.get("lives")) == 3, "The top-right HUD must show five heart cells with X 3 directly underneath."): return
	if not _check(game.get_script().source_code.contains("func _lose_life_or_end_run()") and game.get_script().source_code.contains("if not _lose_life_or_end_run():") and game.get_script().source_code.contains("game_over_pending"), "Final heart depletion must stop gameplay for the game-over presentation."): return
	if not _check(game.get_script().source_code.contains("const DEATH_SCREEN_IMAGE") and game.get_script().source_code.contains("const DEATH_SOUND") and game.get_script().source_code.contains("func _show_death_screen()") and game.get_script().source_code.contains("func _resurrect_to_mission_select()") and game.get_script().source_code.contains("func _return_to_title_from_death()"), "Final death must play the supplied sound and expose working YES/NO destinations."): return
	if not _check(game_script.source_code.contains("DeathScreenFadeCover") and game_script.source_code.contains('"modulate:a", 0.0, 2.0') and game_script.source_code.contains("const DEATH_SCREEN_MUSIC") and game_script.source_code.contains("music_player.stream = DEATH_SCREEN_MUSIC") and game_script.source_code.contains("music_player.finished.connect") and game_script.source_code.contains("Tween.TRANS_SINE"), "Death-screen artwork must fade in smoothly after the fall."): return
	if not _check(game_script.source_code.contains("resurrection_restart_pending = true") and game_script.source_code.contains("if resurrection_restart_pending:") and game_script.source_code.contains("player_lives = 3") and game_script.source_code.contains("resurrection_restart_pending = false"), "Resurrecting from game over must reset the next checkpoint run to three lives."): return
	if not _check(game_script.source_code.contains("draw_texture_rect(street_panorama") and not game_script.source_code.contains("John's supplied house is composited into the panorama"), "The route panorama must be the continuous gameplay background without a duplicate house overlay."): return
	# A single intended movement direction must never leak onto the other axis.
	if not _check(game.call("_resolve_player_direction", Vector2(1.0, 1.0)) == Vector2.RIGHT, "Diagonal input must resolve to one axis, not move John forward and down together."): return
	if not _check(game.call("_resolve_player_direction", Vector2(0.2, -1.0)) == Vector2.UP, "The stronger depth input must remain on the depth axis only."): return
	if not _check(game.call("_resolve_player_direction", Vector2(-1.0, 0.2)) == Vector2.LEFT, "The stronger side input must remain on the side axis only."): return
	var player: CharacterBody2D = game.get("player")
	if not _check(player != null and player.get_script().resource_path == "res://scripts/fighter_base.gd", "John must use the shared FighterBase controller."): return
	var world_end: float = game.get("world_end")
	var player_collider := player.get_child(1) as CollisionShape2D
	var player_capsule := player_collider.shape as CapsuleShape2D
	if not _check(is_equal_approx(player_capsule.radius, 20.0) and is_equal_approx(player_capsule.height, 40.0) and is_equal_approx(player_collider.position.y, -20.0), "John's collision footprint must cover his visible width at car bumpers."): return
	var car_obstacles: Array[StaticBody2D] = []
	for node in game.get_children():
		if node is StaticBody2D:
			car_obstacles.append(node)
	if not _check(car_obstacles.is_empty(), "Newleaf vehicle collision blockers must not be placed on the opening Leaside street."): return
	var initial_facing: float = player.get_child(0).get("facing")
	print("[STAGE1 SAFE SPAWN DIAGNOSTIC] position=", player.position, " facing=", initial_facing, " street=", game.get("current_street"), " world_end=", world_end)
	if not _check(absf(player.position.x - 220.0) < 1.0 and absf(player.position.y - 475.0) < 1.0 and initial_facing > 0.0, "John must begin clear of the left-side mobile controls on Leaside, facing right toward McRae."): return
	var narrow_lookahead := float(game.call("_get_stage_one_camera_lookahead_x", 411.0, 1.0546875))
	var wide_lookahead := float(game.call("_get_stage_one_camera_lookahead_x", 1006.0, 1.0546875))
	if not _check(is_equal_approx(205.5 - narrow_lookahead * 1.0546875, 220.0) and is_equal_approx(wide_lookahead, 180.0), "The opening camera must keep Johnny clear of the left controls on narrow Android viewports while retaining the established wide-screen look-ahead."): return
	var camera: Camera2D
	for child in player.get_children():
		if child is Camera2D:
			camera = child
			break
	if not _check(camera != null and camera.position.x > 0.0 and is_equal_approx(camera.zoom.x, 1.0546875) and is_equal_approx(camera.zoom.y, 1.0546875), "Camera must look ahead and frame a closer section of the street."): return
	if not _check(game_script.source_code.contains("camera.limit_bottom = 512") and not game_script.source_code.contains("draw_texture_rect_region"), "Street background must cover the bottom edge without a gray viewport gap."): return
	var visual_script := load("res://scripts/character_visual.gd") as Script
	if not _check(visual_script.source_code.contains("const SIDE_WALK_FPS := 10.0") and visual_script.source_code.contains("const SIDE_WALK_FRAME_COUNT := 14") and visual_script.source_code.contains("const DEPTH_WALK_FPS := 9.0") and visual_script.source_code.contains("func set_side_walk_motion(_distance: float, _delta: float, moving_side: bool)"), "John's side gait must cycle through all 14 supplied poses at a stable cadence."): return
	if not _check(visual_script.source_code.contains("const CLOWN_WALK_DISTANCE_PER_FRAME := 24.0") and visual_script.source_code.contains("func advance_clown_walk_distance(distance: float) -> void") and visual_script.source_code.contains("CLOWN_FRAME_GROUND_LINE := 190") and game_script.source_code.contains('clown_visual.set("rival_display_scale", 0.5)') and game_script.source_code.contains("var stage2_drive_speed := 175.0") and game_script.source_code.contains("stage2_drive_scroll_delta = maxf(0.0, stage2_drive_scroll - previous_drive_scroll)") and game_script.source_code.contains("const STAGE2_CLOWN_FORWARD_SPEED := 34.0") and game_script.source_code.contains('encounter["world_x"] = _stage2_clown_forward_world_x(float(encounter["world_x"]), delta)') and game_script.source_code.contains('clown_visual.call("advance_clown_walk_distance", clown_gait_distance)') and is_equal_approx(float(game.call("_stage2_clown_forward_world_x", 1000.0, 0.5)), 983.0) and is_equal_approx(float(game.call("_stage2_clown_forward_world_x", 1000.0, 0.0)), 1000.0), "Stage 2 clowns must physically advance toward the truck at 34px/s, use matching Stage One-scaled gait travel, and preserve the truck's 175px/s panorama scroll."): return
	if not _check(game_script.source_code.contains("const STAGE1_CLOWN_WALK_DISTANCE_SCALE := 8.0") and game_script.source_code.contains("var displacement := rival.position - previous_rival_position") and game_script.source_code.contains("displacement.length() * STAGE1_CLOWN_WALK_DISTANCE_SCALE") and not game_script.source_code.contains("absf(rival.position.x - previous_rival_x)"), "Stage One clown gait must advance from scaled full 2D displacement without changing the 24-pixel pose threshold."): return
	var clown_test_visual := visual_script.new() as Sprite2D
	clown_test_visual.set("is_rival", true)
	clown_test_visual.set("rival_display_scale", 0.5)
	add_child(clown_test_visual)
	await get_tree().process_frame
	var clown_walk_sheet := load("res://images/sprites/clown_enemy/clown_walk_14.png") as Texture2D
	if not _check(clown_walk_sheet != null and clown_walk_sheet.get_width() == 2688 and clown_walk_sheet.get_height() == 192, "Dedicated clown walk sheet must be exactly 2688x192 (14 frames of 192x192)."): return
	var clown_walk_image := clown_walk_sheet.get_image()
	if not _check(clown_walk_image != null and clown_walk_image.get_format() == Image.FORMAT_RGBA8, "Dedicated clown walk sheet must use RGBA pixels."): return
	for clown_frame_index in range(14):
		clown_test_visual.call("_apply_clown_walk_frame", clown_frame_index)
		var clown_frame_texture := clown_test_visual.texture as Texture2D
		if not _check(clown_frame_texture != null and clown_frame_texture.get_width() == 192 and clown_frame_texture.get_height() == 192 and is_equal_approx(clown_test_visual.scale.x, 0.5) and is_equal_approx(clown_test_visual.scale.y, 0.5), "Every dedicated clown walk pose must retain its 192x192 canvas and 0.5 display scale."): return
		var clown_frame_image := clown_frame_texture.get_image()
		var clown_visible_bounds := clown_frame_image.get_used_rect()
		if not _check(clown_visible_bounds.has_area() and clown_visible_bounds.position.y + clown_visible_bounds.size.y == 190 and is_equal_approx(float(clown_test_visual.call("get_ground_contact_offset")), 47.0), "All 14 clown walk poses must share the Y=190 ground-contact line without flattening their natural bounce."): return
		if not _check(_frame_edges_are_clear(clown_frame_texture), "Every dedicated clown walk frame must have fully transparent outer edges and no white halo."): return
		if not _check(_clown_frame_has_single_grouped_silhouette(clown_frame_image), "Each 192x192 clown walk cell must contain one grouped silhouette with no disconnected edge fragments."): return
	if not _check(clown_test_visual.flip_h == false, "Clown walk frames must face right by default."): return
	clown_test_visual.set("facing", -1.0)
	clown_test_visual.call("_apply_clown_walk_frame", 13)
	if not _check(clown_test_visual.flip_h, "Dedicated clown walk frames must preserve horizontal facing flips."): return
	clown_test_visual.set("facing", 1.0)
	# Walk and attack cells share one measured source-pixel scale. Verify
	# every attack pose retains the same 192px canvas, 0.5 display scale,
	# and grounded baseline so a lunge cannot visibly puff larger.
	for clown_attack_index in range(6, 12):
		clown_test_visual.call("_apply_clown_sheet_frame", clown_attack_index, "clown_attack_scale_regression")
		var attack_texture := clown_test_visual.texture as Texture2D
		var attack_bounds := attack_texture.get_image().get_used_rect() if attack_texture != null else Rect2i()
		if not _check(attack_texture != null and attack_texture.get_width() == 192 and attack_texture.get_height() == 192 and is_equal_approx(clown_test_visual.scale.x, 0.5) and is_equal_approx(clown_test_visual.scale.y, 0.5) and attack_bounds.has_area() and attack_bounds.position.y + attack_bounds.size.y == 190, "Every clown attack/lunge pose must retain the shared walk/attack pixel scale, fixed 0.5 display scale, and grounded baseline."): return
	# A real walk-to-walk frame change must briefly blend the outgoing pose
	# instead of snapping abruptly to the next atlas cell.
	clown_test_visual.call("_apply_clown_walk_frame", 0)
	clown_test_visual.call("_apply_clown_walk_frame", 1)
	var walk_blend := clown_test_visual.get_node_or_null("ClownWalkPoseBlend") as Sprite2D
	if not _check(walk_blend != null and walk_blend.visible and walk_blend.texture != null and float(clown_test_visual.get("clown_walk_blend_timer")) > 0.0 and is_equal_approx(clown_test_visual.scale.x, 0.5), "Clown walk pose changes must use a brief outgoing-pose cross-fade without changing sprite scale."): return
	if not _check(is_equal_approx(float(clown_test_visual.call("get_ground_contact_offset")), 47.0), "The clown's normalized visible feet must be aligned to the exact ground-contact line."): return
	# Drive the live CharacterVisual process for one complete 14-frame cycle.
	# This verifies real timed progression rather than merely selecting cells.
	clown_test_visual.set("walking", true)
	clown_test_visual.set("action_kind", "")
	clown_test_visual.set("clown_walk_distance", 0.0)
	clown_test_visual.set("clown_walk_frame_index", 0)
	clown_test_visual.call("_process", 0.5)
	if not _check(str(clown_test_visual.get("current_frame_key")).begins_with("clown_walk:0:"), "Elapsed time alone must not advance the clown stride when its feet are not travelling across the ground."): return
	clown_test_visual.call("advance_clown_walk_distance", 12.0)
	clown_test_visual.call("_process", 0.016)
	if not _check(str(clown_test_visual.get("current_frame_key")).begins_with("clown_walk:0:"), "A partial 12-pixel stride must hold the current foot pose until the next ground-distance threshold."): return
	clown_test_visual.call("advance_clown_walk_distance", 12.0)
	clown_test_visual.call("_process", 0.016)
	if not _check(str(clown_test_visual.get("current_frame_key")).begins_with("clown_walk:1:"), "The next walk pose must begin exactly after 24 pixels of horizontal ground travel."): return
	clown_test_visual.set("clown_walk_distance", 0.0)
	clown_test_visual.set("clown_walk_frame_index", 0)
	var observed_clown_walk_frames: Array[int] = []
	for walk_tick in range(14):
		clown_test_visual.call("advance_clown_walk_distance", 24.0)
		clown_test_visual.call("_process", 0.016)
		var walk_key_parts: PackedStringArray = str(clown_test_visual.get("current_frame_key")).split(":")
		observed_clown_walk_frames.append(int(walk_key_parts[1]))
		if not _check(is_equal_approx(float(clown_test_visual.call("get_ground_contact_offset")), 47.0), "The ground-contact baseline must remain fixed throughout the complete 14-frame walk cycle."): return
	if not _check(observed_clown_walk_frames == [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 0], "The clown walk controller must advance through all 14 dedicated cells in order at 24-pixel stride intervals and loop smoothly."): return
	clown_test_visual.queue_free()
	await get_tree().process_frame
	if not _check(visual_script.source_code.contains("const JOHN_WALK := preload(\"res://images/sprites/john_walk.png\")") and visual_script.source_code.contains("const PUNCH_FRAME_COUNT := 14") and visual_script.source_code.contains("const JOHN_PUNCH := preload") and visual_script.source_code.contains("const HURT_FRAME_COUNT := 14"), "John's new 14-frame walk, punch/kick, and fall/recovery sheets must be wired into the animation system."): return
	if not _check(visual_script.source_code.contains("john_walk_toward.png") and visual_script.source_code.contains("john_walk_away.png"), "Front and back walk crops must exclude the sprite-sheet heading above John."): return
	var john_visual: Sprite2D = player.get_child(0)
	if not _check(john_visual.texture != null and not john_visual.region_enabled and john_visual.texture.get_width() == 512 and john_visual.texture.get_height() == 184, "John normalized idle sprite missing or invalid."): return
	if not _check(str(john_visual.get("current_frame_key")).begins_with("john_idle:") and john_visual.texture.get_width() == 512 and john_visual.texture.get_height() == 184, "John must stand using the matching updated side-walk artwork, not the old legacy idle sprite."): return
	john_visual.set("walking", true)
	john_visual.set("depth_direction", 1.0)
	john_visual.call("_update_pose")
	if not _check(john_visual.texture.get_width() == 512 and john_visual.texture.get_height() == 184 and is_equal_approx(john_visual.scale.x, 0.5), "John forward walk pose must keep the canonical sprite size."): return

	john_visual.set("depth_direction", -1.0)
	john_visual.call("_update_pose")
	if not _check(john_visual.texture.get_width() == 512 and john_visual.texture.get_height() == 184 and is_equal_approx(john_visual.scale.x, 0.5), "John backward walk pose must keep the canonical sprite size."): return
	john_visual.set("depth_direction", 0.0)
	john_visual.set("walking", false)
	john_visual.set("facing", -1.0)
	john_visual.call("_update_pose")
	if not _check(john_visual.texture.get_width() == 512 and john_visual.texture.get_height() == 184 and is_equal_approx(john_visual.scale.x, 0.5), "John left-facing idle pose must keep the canonical sprite size."): return
	john_visual.set("facing", -1.0)
	# Player and opponents must be separate root-level fighters with distinct visual roles.
	if not _check(not bool(player.get_child(0).get("is_rival")), "John must use the player visual, never the enemy visual."): return
	for opponent in game.get("rivals"):
		if not _check(opponent.get_parent() == game and opponent != player and bool(opponent.get_child(0).get("is_rival")), "Every opponent must remain an independent enemy character, separate from John."): return
	var rivals: Array = game.get("rivals")
	if not _check(rivals.size() == 5, "Stage One must include five enemy test targets along the street."): return
	var clown_sheet := load("res://images/clown_1_new.png") as Texture2D
	var clown_sheet_image := clown_sheet.get_image() if clown_sheet != null else null
	if not _check(clown_sheet != null and clown_sheet_image != null and not clown_sheet_image.is_empty() and clown_sheet_image.get_width() == 1349 and clown_sheet_image.get_height() == 736 and clown_sheet_image.get_width() % 6 < 6 and clown_sheet_image.get_height() % 3 < 3 and clown_sheet_image.get_width() / 6 > 0 and clown_sheet_image.get_height() / 3 > 0, "The 1349x736 transparent clown atlas must load and be sliced across all 3 rows and 6 columns without discarding remainder pixels."): return
	if not _check(visual_script.source_code.contains('const CLOWN_SPRITE_SHEET := preload("res://images/clown_1_new.png")') and visual_script.source_code.contains("const CLOWN_WALK_FIRST_FRAME := 0") and visual_script.source_code.contains("const CLOWN_ATTACK_FIRST_FRAME := 6") and visual_script.source_code.contains("const CLOWN_DEATH_FIRST_FRAME := 12") and visual_script.source_code.contains("func _apply_clown_sheet_frame") and not visual_script.source_code.contains("clown_idle_") and visual_script.source_code.contains("CLOWN_WALK_DISTANCE_PER_FRAME := 24.0") and visual_script.source_code.contains("CLOWN_WALK_FRAME_COUNT := 14") and visual_script.source_code.contains("const CLOWN_WALK_SHEET") and visual_script.source_code.contains("CLOWN_DEATH_FRAME_DURATION := 0.22") and not visual_script.source_code.contains("clown_hit_") and visual_script.source_code.contains("clown_hurt") and visual_script.source_code.contains("const CLOWN_TRUCK_IMPACT := [") and visual_script.source_code.contains("const CLOWN_TRUCK_IMPACT_DISPLAY_SCALE := 0.82") and visual_script.source_code.contains("func play_death()") and visual_script.source_code.contains("func play_truck_impact()"), "The original unified clown sheet must remain connected to attack, death, idle, hit, and truck-impact behavior while the dedicated 14-frame strip drives walking."): return
	if not _check(game_script.source_code.contains("func _defeat_regular_rival") and game_script.source_code.contains("death_animation_finished") and game_script.source_code.contains("CONNECT_ONE_SHOT") and game_script.source_code.contains("func _on_regular_rival_death_animation_finished") and visual_script.source_code.contains("CLOWN_DEATH_FRAME_DURATION := 0.22") and visual_script.source_code.contains("CLOWN_DEATH_GROUND_HOLD := 0.85") and not game_script.source_code.contains("create_timer(0.82"), "Defeated regular enemies must be removed only by the one-shot completion signal after all six Row 3 frames and the grounded hold."): return
	if not _check(visual_script.source_code.contains("func play_death_fall()") and visual_script.source_code.contains("death_fall_hold"), "Final death must stop the existing fall strip on its landed pose without playing the get-up frames."): return
	if not _check(game_script.source_code.contains("player_recovery_pulse_timer = 3.0") and not game_script.source_code.contains("player.position = Vector2(maxf(40.0, world_end - 1200.0), 650.0)"), "John must recover in place with three seconds of immunity, not respawn up the road."): return
	for rival in rivals:
		if not _check(int(rival.get_child(0).get("rival_variant")) == 0, "Every enemy must use the single newly updated enemy design."): return
	var clown_frame_probe := rivals[0].get_child(0) as Sprite2D
	for clown_frame_index in range(18):
		var clown_frame_texture := clown_frame_probe.call("_clown_sheet_frame", clown_frame_index) as Texture2D
		if not _check(clown_frame_texture != null and clown_frame_texture.get_width() == 192 and clown_frame_texture.get_height() == 192 and _frame_edges_are_clear(clown_frame_texture), "Every normalized clown atlas frame must retain a 192x192 canvas with a fully transparent outer border."): return
	for rival in rivals:
		var rival_visual: Sprite2D = rival.get_child(0)
		if not _check(rival_visual.texture != null and rival_visual.texture.get_width() == 192 and rival_visual.texture.get_height() == 192 and is_equal_approx(rival_visual.scale.x, 0.5) and is_equal_approx(rival_visual.scale.y, 0.5), "Clown enemy frame must use the normalized 192x192 sprite-cell canvas and 0.5 display scale."): return
		if not _check(_frame_edges_are_clear(rival_visual.texture) and rival_visual.texture.get_image().get_pixel(0, 0).a < 0.02, "Enemy sprite must have clean transparent edges without a white background halo."): return
		rival_visual.set("walking", false)
		rival_visual.set("action_kind", "")
		rival_visual.call("_update_pose")
		if not _check(str(rival_visual.get("current_frame_key")).contains(":0:"), "Clown idle must begin on its neutral first frame."): return
		rival_visual.call("play_headbutt")
		if not _check(str(rival_visual.get("current_frame_key")).begins_with("clown_attack:"), "Clown attack animation must play its dedicated frame sequence."): return
		rival_visual.call("play_hurt")
		if not _check(str(rival_visual.get("current_frame_key")).begins_with("clown_hurt:") and rival_visual.texture != null and rival_visual.modulate != Color.WHITE, "Non-lethal clown hits must stay on the unified walk sheet and use a brief highlight instead of legacy hit sprites."): return
		rival_visual.call("play_death")
		if not _check(str(rival_visual.get("current_frame_key")).begins_with("clown_death:"), "Clown death must play its dedicated frame sequence."): return
		rival_visual.call("play_truck_impact")
		if not _check(str(rival_visual.get("current_frame_key")).begins_with("clown_truck_impact:"), "Clown truck-impact animation must load its dedicated frame sequence."): return
		rival_visual.set("walking", true)
		rival_visual.set("frame_timer", 0.1)
		rival_visual.set("action_kind", "")
		rival_visual.call("_update_pose")
		if not _check(str(rival_visual.get("current_frame_key")).begins_with("clown_walk:"), "Clown walking must use its dedicated locomotion frames."): return
		rival_visual.set("walking", false)
		rival_visual.set("frame_timer", 0.0)
		rival_visual.call("_update_pose")
	# Off-screen enemies stay idle; they begin pursuing only after entering view.
	var chasing_enemy: CharacterBody2D = rivals[0]
	var saved_player_position: Vector2 = player.position
	var saved_enemy_position: Vector2 = chasing_enemy.position
	player.position = Vector2(80.0, 500.0)
	chasing_enemy.position = Vector2(1100.0, 455.0)
	chasing_enemy.velocity = Vector2.ZERO
	game.call("_update_rivals", 0.1)
	if not _check(chasing_enemy.velocity == Vector2.ZERO and not bool(chasing_enemy.get_child(0).get("walking")), "Enemies outside the camera view must remain stationary and use their idle animation."): return
	chasing_enemy.position = Vector2(400.0, 455.0)
	game.call("_update_rivals", 0.1)
	if not _check(chasing_enemy.velocity.x < -1.0 and chasing_enemy.velocity.y > 1.0 and bool(chasing_enemy.get_child(0).get("walking")), "Enemies must begin pursuing John as soon as they enter the visible screen area."): return
	player.position = saved_player_position
	chasing_enemy.position = saved_enemy_position
	chasing_enemy.velocity = Vector2.ZERO
	chasing_enemy.get_child(0).set("walking", false)
	if not _check(is_equal_approx(john_visual.scale.x, 0.5) and is_equal_approx(john_visual.scale.y, 0.5), "John idle sprite must use the canonical scale."): return
	if not _check(int(game.get("player_health")) == 5, "Player must begin with five hearts."): return
	if not _check(game.get("mission_label") == null and game.get("location_label") == null, "Gameplay should not show mission or street text in the top-left HUD."): return
	var health_display: Control = game.get("health_label")
	if not _check(health_display != null and not health_display is Label and health_display.visible and health_display.custom_minimum_size.x >= 228 and int(health_display.get("health")) == 5 and not bool(health_display.get("bonus_heart")), "Five individually drawn heart shapes must be visible at full health."): return
	game.set("player_health", 3)
	game.call("_apply_baggy_powerup_effect")
	if not _check(int(game.get("player_health")) == 5 and not bool(game.get("player_bonus_heart")) and int(health_display.get("health")) == 5, "Collecting the baggy while damaged must refill health to five without granting a bonus heart."): return
	game.set("player_health", 5)
	game.set("player_bonus_heart", false)
	game.call("_apply_baggy_powerup_effect")
	if not _check(int(game.get("player_health")) == 6 and bool(game.get("player_bonus_heart")) and int(health_display.get("health")) == 6 and bool(health_display.get("bonus_heart")), "Collecting the baggy at full health must add a sixth heart at the left of the meter."): return
	# The wrapped portrait brick is a separate popup image; collecting the road stash adds one life.
	game.set("player_lives", 3)
	game.call("_update_health_display")
	game.call("_create_brick_stash_pickup")
	var brick_stash: Sprite2D = game.get("brick_stash_pickup")
	game.get("player").position = brick_stash.position
	game.call("_update_brick_coke_pickup")
	if not _check(game.get("brick_stash_pickup") == null and int(game.get("player_lives")) == 4 and int(game.get("health_label").get("lives")) == 4, "Brick of Coke must award exactly one extra life and update the HUD from X3 to X4 without changing hearts."): return
	if not _check(game.get("brick_coke_notice") != null and get_tree().paused, "Collecting the Brick of Coke must show its own popup and pause gameplay."): return
	var brick_popup: Control = game.get("brick_coke_notice")
	var brick_panel := brick_popup.get_child(1).get_child(0) as PanelContainer
	var brick_contents := brick_panel.get_child(0) as VBoxContainer
	var brick_artwork := brick_contents.get_child(2) as TextureRect
	if not _check(brick_panel != null and is_equal_approx(brick_panel.custom_minimum_size.x, 330.0) and brick_artwork != null and (brick_artwork.texture.get_image().get_pixel(0, 0).a < 0.02 or brick_artwork.texture.get_image().get_pixel(brick_artwork.texture.get_width() - 1, 0).a < 0.02 or brick_artwork.texture.get_image().get_pixel(0, brick_artwork.texture.get_height() - 1).a < 0.02 or brick_artwork.texture.get_image().get_pixel(brick_artwork.texture.get_width() - 1, brick_artwork.texture.get_height() - 1).a < 0.02) and game.get_script().source_code.contains('heading.text = "BRICK OF COKE"') and game.get_script().source_code.contains('description.text = "Collecting bricks of coke increases your street credit."') and game.get_script().source_code.contains('one_up.text = "(1-UP)"'), "Brick of Coke popup must reuse the pickup frame, show the isolated portrait brick, and display the approved wording."): return
	game.call("_dismiss_brick_coke_notification")
	if not _check(game.get("brick_coke_notice") == null and not get_tree().paused and int(game.get("player_lives")) == 4, "Closing the Brick of Coke popup must resume play without removing the awarded life."): return
	var saved_lives_cfg := ConfigFile.new()
	if not _check(saved_lives_cfg.load("user://dorval_save.cfg") == OK and int(saved_lives_cfg.get_value(game.call("_slot_section", int(game.get("active_save_slot"))), "lives", -1)) == 4, "The additional life must persist in the active save slot."): return
	game.set("player_lives", 3)
	game.call("_update_health_display")
	game.call("_consume_player_heart")
	if not _check(int(game.get("player_health")) == 5 and not bool(game.get("player_bonus_heart")) and int(health_display.get("health")) == 5 and not bool(health_display.get("bonus_heart")), "The bonus heart must be the first heart lost, restoring the normal five-heart meter."): return
	game.set("player_health", 2)
	game.set("player_bonus_heart", false)
	game.call("_apply_baggy_powerup_effect")
	if not _check(int(game.get("player_health")) == 5 and not bool(game.get("player_bonus_heart")), "A second baggy pickup at reduced health must refill to five, not add a sixth heart."): return
	game.set("player_health", 0)
	game.set("player_bonus_heart", true)
	game.call("_reset_player_health")
	if not _check(int(game.get("player_health")) == 5 and not bool(game.get("player_bonus_heart")) and int(health_display.get("health")) == 5, "After a depleted bonus-heart set, the next life must restart with exactly five hearts."): return
	if not _check(game.get_script().source_code.contains("func _create_baggy_pickup()") and game.get_script().source_code.contains("func _update_baggy_pickup()") and game.get_script().source_code.contains("func _make_baggy_pickup_texture(") and game.get_script().source_code.contains("func _clear_baggy_dark_pixels(") and game.get_script().source_code.contains("func _show_baggy_notification()") and game.get_script().source_code.contains("func _dismiss_baggy_notification()"), "Leaside must have the transparent, collectible baggy power-up and its pausing notification."): return
	if not _check(ResourceLoader.exists("res://images/image_108a4396.jpg") and game.get_script().source_code.contains('preload("res://images/image_108a4396.jpg")'), "The complete uploaded collage must be available to the baggy notification."): return
	if not _check(ResourceLoader.exists("res://images/long sniff.mp3") and game.get_script().source_code.contains('preload("res://images/long sniff.mp3")'), "The Leaside baggy close sound must be present and preloaded."): return
	var menu_button := game.get("hud").get_child(0) as Button
	if not _check(menu_button != null and menu_button.text == "—" and is_equal_approx(menu_button.position.x, 32.0) and is_equal_approx(menu_button.position.y, 24.0) and menu_button.size.x >= 48.0 and menu_button.size.y >= 40.0, "Top-left dropdown must be inset from the edges and have a larger phone-friendly touch target."): return
	var gameplay_menu_panel := game.get("hud").get_child(1) as PanelContainer
	var gameplay_menu_contents := gameplay_menu_panel.get_child(0) as VBoxContainer if gameplay_menu_panel != null else null
	if not _check(gameplay_menu_contents != null and gameplay_menu_contents.get_child_count() == 3 and (gameplay_menu_contents.get_child(0) as Button).text == "RETURN TO TITLE SCREEN" and (gameplay_menu_contents.get_child(1) as Button).text == "RETURN TO STAGE SELECT" and (gameplay_menu_contents.get_child(2) as Button).text == "RETURN TO MISSION SELECT", "In-game menu must list Title Screen, Stage Select, then Mission Select in the requested order."): return
	if not _check(gameplay_menu_panel.position == Vector2(32, 74) and gameplay_menu_panel.custom_minimum_size == Vector2(250, 170), "In-game dropdown panel must sit below the repositioned menu control and fit all three destinations."): return
	var visual := player.get_child(0)
	visual.set("action_kind", "")
	visual.set("action_timer", 0.0)
	visual.set("walking", true)
	visual.set("facing", -1.0)
	visual.set("depth_direction", 0.0)
	visual.call("_update_pose")
	if not _check(is_equal_approx(visual.scale.x, 0.5) and is_equal_approx(visual.scale.y, 0.5), "Side-walking sprite must keep the canonical display scale."): return
	if not _check(str(visual.get("current_frame_key")).begins_with("john_side:") and visual.texture.get_width() == 512 and visual.texture.get_height() == 184 and visual.flip_h, "Left movement must use the supplied side-walk artwork with correct facing."): return
	var side_visible_height: int = visual.texture.get_image().get_used_rect().size.y
	visual.set("facing", 1.0)
	visual.call("_update_pose")
	if not _check(str(visual.get("current_frame_key")).begins_with("john_side:") and not visual.flip_h, "Right movement must use the same side-walk atlas without mirroring."): return

	# Validate all three front-facing and rear-facing depth poses.
	visual.set("walking", true)
	var depth_frame_keys := {}
	var depth_visible_heights: Array[int] = []
	for direction in [1.0, -1.0]:
		visual.set("depth_direction", direction)
		for frame_index in range(3):
			visual.set("frame_timer", float(frame_index) / 9.0)
			visual.call("_update_pose")
			if not _check(str(visual.get("current_frame_key")).begins_with("john_depth:"), "Up/down walking must use the supplied front/back atlases."): return
			if not _check(visual.texture.get_width() == 512 and visual.texture.get_height() == 184 and not visual.region_enabled and is_equal_approx(visual.scale.x, 0.5), "Directional depth-walk pose dimensions changed."): return
			depth_frame_keys[str(visual.get("current_frame_key"))] = true
			depth_visible_heights.append(visual.texture.get_image().get_used_rect().size.y)
			if not _check(_frame_edges_are_clear(visual.texture), "A depth-walk frame is cut at its crop edge."): return
	if not _check(depth_frame_keys.size() == 6, "All three front and three back depth poses must be used."): return
	for visible_height in depth_visible_heights:
		var relative_height := float(visible_height) / maxf(float(side_visible_height), 1.0)
		if not _check(relative_height >= 0.96 and relative_height <= 1.04, "Johnny's up/down walk must match the visible size of his side-walk animation."): return

	# All eighteen side-walk frames must retain one shared foot baseline.
	visual.set("depth_direction", 0.0)
	visual.set("walking", true)
	visual.call("set_side_walk_motion", 0.0, 0.0, false)
	visual.set("depth_direction", 1.0)
	visual.set("frame_timer", 0.2)
	visual.call("set_side_walk_motion", 0.0, 1.0 / 60.0, false)
	if not _check(is_equal_approx(float(visual.get("frame_timer")), 0.2), "Vertical movement must keep advancing its front/back animation timer."): return
	visual.set("depth_direction", 0.0)
	visual.call("set_side_walk_motion", 0.0, 0.0, true)
	var side_frames := {}
	var shared_baseline := -1
	for frame_index in range(6):
		visual.set("frame_timer", (float(frame_index) + 0.25) / 10.0)
		visual.call("_process", 0.0)
		if not _check(int(visual.get("side_walk_frame_index")) == frame_index, "Side walk must advance through all six supplied poses at a stable ten-frame-per-second cadence."): return
		visual.call("_update_pose")
		if not _check(str(visual.get("current_frame_key")).begins_with("john_side:"), "Side movement must use the supplied 6-frame walk atlas."): return
		if not _check(visual.texture.get_width() == 512 and visual.texture.get_height() == 184 and is_equal_approx(visual.scale.x, 0.5) and is_equal_approx(visual.scale.y, 0.5), "Every side-walk frame must keep the canonical cell and display scale."): return
		side_frames[str(visual.get("current_frame_key"))] = true
		if not _check(_frame_edges_are_clear(visual.texture), "A side-walking frame is cut at its crop edge."): return
		var frame_baseline := _frame_baseline(visual.texture)
		if shared_baseline < 0:
			shared_baseline = frame_baseline
		if not _check(frame_baseline == shared_baseline, "All side-walk frames must share one exact foot baseline."): return
	if not _check(side_frames.size() == 6, "Side-walking animation must use all six supplied frames."): return
	if not _check(visual.texture_filter == CanvasItem.TEXTURE_FILTER_NEAREST, "John's walk sprite must use nearest-neighbour texture filtering."): return
	visual.call("set_side_walk_motion", 0.0, 1.0 / 60.0, false)
	if not _check(int(visual.get("side_walk_frame_index")) == 0 and not bool(visual.get("side_walk_active")), "Stopping must reset the walk state cleanly to idle."): return
	visual.set("walking", false)
	visual.call("_update_pose")

	# Each press plays exactly one authored section: left punch (0-2),
	# right punch (3-6), then kick (7-13).
	for attack_step in range(1, 4):
		visual.call("play_punch", attack_step)
		var expected_start := 0 if attack_step == 1 else (3 if attack_step == 2 else 7)
		var expected_count := 3 if attack_step == 1 else (4 if attack_step == 2 else 7)
		if not _check(is_equal_approx(float(visual.get("action_duration")), 0.40) and int(visual.get("action_frame_start")) == expected_start and int(visual.get("action_frame_count")) == expected_count and visual.get("action_kind") == "attack", "Each punch-button press must start only its assigned attack section."): return
		var section_frames := {}
		for local_index in range(expected_count):
			visual.set("action_timer", float(visual.get("action_duration")) * (1.0 - (float(local_index) + 0.5) / expected_count))
			visual.call("_update_pose")
			var punch_key := str(visual.get("current_frame_key"))
			section_frames[punch_key] = true
			if not _check(punch_key.begins_with("john_punch:") and punch_key.ends_with(":%d:false" % (expected_start + local_index)) and visual.texture.get_width() == 512 and visual.texture.get_height() == 184 and is_equal_approx(visual.scale.x, 0.5), "An attack press must stay inside its own complete animation section."): return
		if not _check(section_frames.size() == expected_count, "An individual attack must use all and only its own authored poses."): return

	# Ordinary hits use a short stagger; a life-loss recovery uses all fourteen
	# supplied poses. The fatal game-over fall is separately limited to four.
	visual.call("play_hurt")
	if not _check(visual.get("action_kind") == "hurt" and is_equal_approx(float(visual.get("action_duration")), 0.48), "John's brief hit reaction did not activate."): return
	var hurt_frames := {}
	for frame_index in range(3):
		visual.set("action_timer", float(visual.get("action_duration")) * (1.0 - (float(frame_index) + 0.5) / 3.0))
		visual.call("_update_pose")
		hurt_frames[str(visual.get("current_frame_key"))] = true
	if not _check(hurt_frames.size() == 3, "The stagger reaction must use all three opening hit poses."): return
	visual.set("facing", -1.0)
	visual.call("play_death_recovery")
	if not _check(visual.get("action_kind") == "death_recovery" and is_equal_approx(float(visual.get("action_duration")), 2.40), "John's complete fourteen-pose knockdown/get-up animation must run for 2.4 seconds."): return
	if not _check(visual.flip_h and is_equal_approx(visual.scale.x, 0.5) and is_equal_approx(visual.scale.y, 0.5), "Left-facing John must keep the normal sprite scale during recovery."): return
	var recovery_frames := {}
	for frame_index in range(14):
		visual.set("action_timer", float(visual.get("action_duration")) * (1.0 - (float(frame_index) + 0.5) / 14.0))
		visual.call("_update_pose")
		var recovery_key := str(visual.get("current_frame_key"))
		recovery_frames[recovery_key] = true
		if not _check(recovery_key.contains("john_hurt_recovery.png:%d:true" % frame_index) and visual.texture.get_width() == 512 and visual.texture.get_height() == 184 and not visual.region_enabled and is_equal_approx(visual.scale.x, 0.5) and is_equal_approx(visual.scale.y, 0.5), "Every recovery pose must use its own canonical cell at the same character scale."): return
	if not _check(recovery_frames.size() == 14, "The complete recovery animation must use all fourteen supplied poses."): return

	visual.call("play_death_fall")
	if not _check(visual.get("action_kind") == "death_fall" and is_equal_approx(float(visual.get("action_duration")), 1.05), "The fatal fall must start its dedicated four-pose animation."): return
	var fatal_fall_frames := {}
	for frame_index in range(4):
		visual.set("action_timer", float(visual.get("action_duration")) * (1.0 - (float(frame_index) + 0.5) / 4.0))
		visual.call("_update_pose")
		var fall_key := str(visual.get("current_frame_key"))
		fatal_fall_frames[fall_key] = true
		if not _check(fall_key.contains("john_hurt_recovery.png:%d:true" % frame_index) and is_equal_approx(visual.scale.x, 0.5) and is_equal_approx(visual.scale.y, 0.5), "Fatal fall must play only the first four poses without changing Johnny's scale."): return
	if not _check(fatal_fall_frames.size() == 4, "Fatal fall must use all four falling/impact poses exactly once."): return
	visual.set("action_kind", "death_fall_hold")
	visual.call("_update_pose")
	if not _check(str(visual.get("current_frame_key")).contains("john_hurt_recovery.png:3:true"), "Fatal fall must hold on the fourth, fully landed pose instead of the seated/get-up pose."): return
	var fall_atlas := load("res://images/sprites/john_hurt_recovery.png") as Texture2D
	if not _check(fall_atlas != null and fall_atlas.get_width() == 7168 and fall_atlas.get_height() == 184, "The fourteen-frame fall/recovery atlas must be complete."): return
	var landed_frame := visual.call("_frame_texture", fall_atlas, 3) as Texture2D
	if not _check(landed_frame != null, "The landed pose texture must be available."): return
	var landed_image := landed_frame.get_image()
	for y in range(60, 73):
		for x in range(20, 36):
			if not _check(landed_image.get_pixel(x, y).a < 0.05, "The grey impact smear beneath Johnny's landed pose must be transparent."): return

	player.set("fighter_state", 0)
	if not _check(bool(player.call("begin_attack", 3)) and int(player.get("combo_step")) == 3 and player.get("state_time") >= 0.25, "Three-stage combo attack state did not activate."): return
	if not _check(bool(player.call("can_move")) and not bool(player.call("attack_window_active")), "John must be able to keep moving during attack anticipation."): return
	player.velocity = Vector2(0.0, -180.0)
	visual.set("depth_direction", -1.0)
	visual.set("walking", true)
	visual.call("play_headbutt")
	if not _check(player.velocity.y < 0.0 and bool(player.call("can_move")) and bool(visual.get("walking")), "John must retain forward movement and resume his walk cycle while punching."): return
	player.set("attack_elapsed", 0.06)
	if not _check(bool(player.call("attack_window_active")), "Attack hit window did not activate during extension."): return
	if not _check(game.get("street_panorama") != null and absf(world_end - game.get("street_panorama").get_width()) < 1.0 and game.get("street_panorama").get_height() == 512, "Newleaf panorama and playable world bounds do not match."): return
	if not _check(player.position.y >= 420.0 and player.position.y <= 510.0, "John must stay between the curb and the bottom edge of the playable road."): return
	if not _check(game_script.source_code.contains("const PLAYER_DEPTH_MIN := 420.0") and game_script.source_code.contains("const PLAYER_DEPTH_MAX := 510.0"), "Street depth boundaries must stop John at the curb and allow him to reach the bottom edge."): return
	if not _check(game_script.source_code.contains("player.velocity = direction * 76.0"), "Stage One walking pace must make the house-to-corner journey last roughly 24 seconds."): return
	if not _check(game_script.source_code.contains("[676.0, 395.0, 100.0, 34.0]") and game_script.source_code.contains("[1260.0, 395.0, 128.0, 34.0]"), "Vehicle collision footprints must cover the complete visible bumpers and body depth."): return

	var touch_buttons := []
	for child in game.get("hud").get_children():
		if child is Button and child != menu_button:
			touch_buttons.append(child)
	if not _check(touch_buttons.size() == 6, "Touch controls must include the new slingshot fire button."): return
	var shoot_button: Button
	var punch_button: Button
	for control in touch_buttons:
		if control.text == "SHOOT":
			shoot_button = control
		elif control.text == "PUNCH":
			punch_button = control
	if not _check(punch_button != null, "PUNCH touch control is missing."): return
	if not _check(punch_button.button_down.get_connections().size() > 0 and shoot_button.button_down.get_connections().size() > 0, "Combat touch buttons must trigger directly on touch-down."): return
	if not _check(shoot_button != null and not shoot_button.visible, "Slingshot fire control must stay hidden until pickup."): return
	for control in touch_buttons:
		var style: StyleBox = control.get_theme_stylebox("normal")
		if not _check(style is StyleBoxFlat and (style as StyleBoxFlat).corner_radius_top_left >= 28, "Touch controls must use rounded polished buttons."): return
	var stage_script: String = game.get_script().source_code
	if not _check(stage_script.contains("func _update_slingshot_pickup") and stage_script.contains("func _show_slingshot_notification") and stage_script.contains("func _try_fire_slingshot") and stage_script.contains("has_slingshot"), "Slingshot pickup, inventory, notification and firing logic must be present."): return
	if not _check(visual_script.source_code.contains("const SLINGSHOT_FRAME_COUNT := 14") and visual_script.source_code.contains('action_kind == "slingshot"') and visual_script.source_code.contains("func play_slingshot()"), "Seven-frame slingshot animation is not connected to John's visual controller."): return
	if not _check(visual_script.source_code.contains("const JOHN_WALK_ATTACK :=") and visual_script.source_code.contains("john_walk_attack"), "The new walk-and-attack sheet must be selected during moving attacks."): return
	var walk_attack_atlas: Texture2D = load("res://images/sprites/john_walk_attack.png")
	if not _check(walk_attack_atlas != null and walk_attack_atlas.get_width() == 3584 and walk_attack_atlas.get_height() == 184, "The third row must produce seven normalized walk-attack frames."): return
	var walk_reference_atlas: Texture2D = load("res://images/sprites/john_walk.png")
	var reference_walk_heights: Array[int] = []
	for frame_index in range(14):
		var reference_texture: Texture2D = visual.call("_frame_texture", walk_reference_atlas, frame_index)
		reference_walk_heights.append(reference_texture.get_image().get_used_rect().size.y)
	reference_walk_heights.sort()
	var walk_attack_visible_heights: Array[int] = []
	for frame_index in range(7):
		var attack_texture: Texture2D = visual.call("_frame_texture", walk_attack_atlas, frame_index)
		walk_attack_visible_heights.append(attack_texture.get_image().get_used_rect().size.y)
	walk_attack_visible_heights.sort()
	var reference_median_height: int = reference_walk_heights[int(reference_walk_heights.size() / 2)]
	var attack_median_height: int = walk_attack_visible_heights[int(walk_attack_visible_heights.size() / 2)]
	if not _check(float(attack_median_height) <= float(reference_median_height) * 0.99 and absf(float(attack_median_height) - float(reference_median_height) * 0.96) <= maxf(2.0, float(reference_median_height) * 0.04), "Johnny must not grow when entering a moving punch/kick; the attack median must remain slightly below the normal walking height."): return
	for visible_height in walk_attack_visible_heights:
		if not _check(absf(float(visible_height) - float(attack_median_height)) <= maxf(3.0, float(attack_median_height) * 0.12), "Every moving punch/kick pose must maintain a consistent full-body sprite height."): return
	visual.set("walking", true)
	visual.set("side_walk_active", true)
	visual.set("side_walk_frame_index", 0)
	visual.call("play_punch", 1)
	var walk_attack_frames := {}
	for frame_index in range(7):
		visual.set("side_walk_frame_index", frame_index)
		visual.call("_update_pose")
		var walk_attack_key := str(visual.get("current_frame_key"))
		walk_attack_frames[walk_attack_key] = true
		if not _check(walk_attack_key.begins_with("john_walk_attack:") and walk_attack_key.contains("john_walk_attack.png:%d:" % frame_index) and visual.texture.get_width() == 512 and visual.texture.get_height() == 184, "Moving attacks must use each authored full-body walk-attack pose."): return
	if not _check(walk_attack_frames.size() == 7, "Moving attacks must cycle through all seven frames from the third row."): return
	visual.set("walking", false)
	visual.set("side_walk_active", false)
	visual.call("play_punch", 1)
	if not _check(str(visual.get("current_frame_key")).begins_with("john_punch:"), "Stationary punches must retain the original punch animation."): return
	var slingshot_atlas: Texture2D = load("res://images/sprites/john_slingshot.png")
	if not _check(slingshot_atlas != null and slingshot_atlas.get_width() == 7168 and slingshot_atlas.get_height() == 184, "John's supplied slingshot sequence must contain all 14 normalized poses."): return
	for frame_index in range(14):
		var action_frame: Texture2D = visual.call("_frame_texture", slingshot_atlas, frame_index)
		if not _check(action_frame.get_width() == 512 and action_frame.get_height() == 184 and _frame_edges_are_clear(action_frame), "A slingshot frame contains crop-edge artifacts."): return
	visual.call("play_slingshot")
	if not _check(visual.get("action_kind") == "slingshot" and str(visual.get("current_frame_key")).begins_with("john_slingshot:") and visual.texture.get_width() == 512 and visual.texture.get_height() == 184, "Slingshot must display a complete normalized John frame."): return
	if not _check(stage_script.contains("var reach := 78.0 if int(player.get(\"combo_step\")) < 3 else 90.0"), "Punch hitbox range must provide a practical close-combat reach."): return
	if not _check(stage_script.contains("combo_step = 1 if combo_timer <= 0.0 or combo_step >= 3 else combo_step + 1") and stage_script.contains('player.get_child(0).call("play_punch", combo_step)'), "Punch presses must cycle left punch, right punch, kick, then restart at left punch."): return
	if not _check(stage_script.contains('artwork.texture = SLINGSHOT_PICKUP_IMAGE') and stage_script.contains('heading.text = "SLINGSHOT ACQUIRED"') and stage_script.contains('metal.bg_color = Color("#08070c")') and stage_script.contains('metal.border_color = Color("#b10e2d")'), "Slingshot notification must use the shared dark crimson pickup-panel style and original slingshot artwork."): return
	# The pickup belongs to Newleaf, which is reached after the reversed
	# Leaside-to-McRae route; set the test street explicitly for pickup checks.
	game.set("current_street", "NEWLEAF CRESCENT")
	game.call("_create_slingshot_pickup")
	if not _check(game.get("slingshot_pickup") != null and not bool(game.get("has_slingshot")), "Slingshot pickup should be placed in Newleaf before collection."): return
	var pickup: Sprite2D = game.get("slingshot_pickup")
	if not _check(pickup != null, "Street slingshot pickup sprite is missing."): return
	player.position = pickup.position
	game.call("_update_slingshot_pickup")
	if not _check(bool(game.get("has_slingshot")) and game.get("slingshot_pickup") == null, "Walking over the slingshot must collect it and remove it from the street."): return
	if not _check(game.get("slingshot_notice") != null and shoot_button.visible, "Pickup must show the persistent notification and enable the SHOOT control."): return
	shoot_button.emit_signal("button_down")
	if not _check(game.get("slingshot_notice") == null, "Touching the on-screen SHOOT control must immediately dismiss the pickup notification."): return
	game.call("_show_slingshot_notification")
	# The earlier touch-down assertion intentionally launches a real shot.
	# Clear that already-verified projectile before measuring the isolated
	# stationary shot, so two live shots cannot damage the same target at once.
	for previous_shot in game.get("slingshot_projectiles"):
		var previous_projectile: Node2D = previous_shot.get("node")
		if is_instance_valid(previous_projectile):
			previous_projectile.queue_free()
	game.get("slingshot_projectiles").clear()
	var test_target: CharacterBody2D = rivals[2]
	# Isolate the intended target from the other active rivals. Projectiles
	# correctly hit the first enemy they cross, so unrelated enemies must not
	# occupy this test shot's lane.
	for rival in rivals:
		if rival != test_target:
			rival.position = Vector2(rival.position.x, player.position.y + 200.0)
	test_target.position = Vector2(1130.0, player.position.y)
	visual.set("facing", -1.0)
	# This section verifies the original stationary firing path independently
	# from the forward-motion firing checks below.
	player.velocity = Vector2.ZERO
	player.set("fighter_state", 0)
	# The earlier touch-down test has already fired once; reset the cooldown so
	# this assertion independently verifies the stationary firing path.
	game.set("slingshot_cooldown", 0.0)
	var stationary_projectiles_before: int = game.get("slingshot_projectiles").size()
	game.call("_try_fire_slingshot")
	if not _check(game.get("slingshot_notice") == null, "Pressing SHOOT after pickup must dismiss the slingshot notification immediately."): return
	if not _check(visual.get("action_kind") == "slingshot" and game.get("slingshot_projectiles").size() == stationary_projectiles_before + 1, "Stationary firing must retain the original slingshot animation and launch a projectile."): return
	# Simulate two independent physical fingers: first hold forward, then
	# tap PUNCH. This reproduces the Android ordering that GUI mouse emulation
	# previously failed to deliver.
	game.call("_clear_touch_directions")
	var direction_buttons: Dictionary = game.get("direction_touch_buttons")
	var forward_button := direction_buttons["move_up"] as Button
	var forward_touch := InputEventScreenTouch.new()
	forward_touch.index = 3
	forward_touch.position = forward_button.get_global_rect().get_center()
	forward_touch.pressed = true
	game.call("_input", forward_touch)
	player.set("fighter_state", 1)
	player.velocity = Vector2(0.0, -76.0)
	game.set("attack_cooldown", 0.0)
	var punch_touch := InputEventScreenTouch.new()
	punch_touch.index = 4
	punch_touch.position = punch_button.get_global_rect().get_center()
	punch_touch.pressed = true
	game.call("_input", punch_touch)
	if not _check(player.get("fighter_state") == 2 and visual.get("action_kind") == "attack", "A second finger tapping PUNCH while forward is already held must start the attack immediately."): return
	if not _check(is_equal_approx(player.velocity.y, -76.0) and bool(player.call("can_move")) and game.call("_touch_direction_strength", "move_up") == 1.0, "Punching must preserve the first finger's forward movement."): return
	punch_touch.pressed = false
	game.call("_input", punch_touch)
	game.call("_clear_touch_directions")
	var punch_image: Image = visual.texture.get_image()
	var punch_bounds := punch_image.get_used_rect()
	if not _check(punch_bounds.size.y >= 100 and punch_bounds.position.y >= 0 and punch_bounds.end.y <= 184, "Punch frame must remain visibly inside the character cell instead of being offset off-screen."): return
	game.call("_update_slingshot_projectiles", 0.1)
	if not _check(is_instance_valid(test_target) and int(test_target.get_meta("health", 0)) == 1, "First slingshot hit must damage an enemy target."): return
	game.set("slingshot_cooldown", 0.0)
	game.call("_try_fire_slingshot")
	game.call("_update_slingshot_projectiles", 0.1)
	if not _check(not game.get("rivals").has(test_target) and game.get("rivals").size() == 4, "A second slingshot hit must defeat and remove the enemy target from active combat."): return
	var defeated_visual := test_target.get_child(0)
	if not _check(is_instance_valid(test_target) and defeated_visual.get("action_kind") == "death", "Defeated regular enemies must remain alive while their clown death animation begins."): return
	await get_tree().create_timer(2.25).timeout
	if not _check(not is_instance_valid(test_target), "Defeated regular enemies must finish their clown death animation before cleanup."): return
	var fire_player: AudioStreamPlayer = game.get("sfx_player")
	if not _check(fire_player.stream.resource_path == "res://images/freesound_community-ricochet-4-101446.mp3", "Slingshot firing sound effect is missing."): return
	# Repeat the same two-finger ordering for SHOOT: forward is already held
	# when the second finger lands on the combat button.
	var forward_touch_for_shoot := InputEventScreenTouch.new()
	forward_touch_for_shoot.index = 5
	forward_touch_for_shoot.position = forward_button.get_global_rect().get_center()
	forward_touch_for_shoot.pressed = true
	game.call("_input", forward_touch_for_shoot)
	player.set("fighter_state", 1)
	player.velocity = Vector2(0.0, -76.0)
	game.set("slingshot_cooldown", 0.0)
	var projectile_count_before_button: int = game.get("slingshot_projectiles").size()
	var shoot_touch := InputEventScreenTouch.new()
	shoot_touch.index = 6
	shoot_touch.position = shoot_button.get_global_rect().get_center()
	shoot_touch.pressed = true
	game.call("_input", shoot_touch)
	if not _check(game.get("slingshot_projectiles").size() == projectile_count_before_button + 1, "A second finger tapping SHOOT while forward is already held must launch a projectile immediately."): return
	if not _check(is_equal_approx(player.velocity.y, -76.0) and game.call("_touch_direction_strength", "move_up") == 1.0, "Firing must preserve the first finger's forward movement."): return
	if not _check(visual.get("action_kind") == "walk_slingshot" and str(visual.get("current_frame_key")).begins_with("john_slingshot:") and visual.texture.get_width() == 512 and visual.texture.get_height() == 184 and is_equal_approx(visual.scale.x, 0.5) and is_equal_approx(visual.scale.y, 0.5), "Moving forward while firing must use the full-body walk-and-slingshot animation."): return
	shoot_touch.pressed = false
	game.call("_input", shoot_touch)
	game.call("_clear_touch_directions")
	player.velocity = Vector2.ZERO
	game.set("current_street", "LEASIDE DRIVE")
	if not _check(bool(game.call("_has_save")), "Continue save was not created."): return

	# All three slots are occupied: replacing one must require confirmation and
	# leave the other two slots completely intact.
	if not _check(slot_cfg.load("user://dorval_save.cfg") == OK, "Could not reload save data before overwrite confirmation."): return
	var slot_one_area_before_overwrite := str(slot_cfg.get_value("slot_1", "area", ""))
	game.call("_on_save_slot_selected", 0, true)
	await get_tree().process_frame
	var overwrite_layer: CanvasLayer = game.get("save_slot_layer")
	if not _check(overwrite_layer != null and overwrite_layer.layer == 31, "Overwriting an occupied slot must show a separate confirmation screen."): return
	if not _check(slot_cfg.load("user://dorval_save.cfg") == OK and bool(slot_cfg.get_value("slot_1", "available", false)) and str(slot_cfg.get_value("slot_1", "area", "")) == slot_one_area_before_overwrite, "Opening overwrite confirmation must preserve the selected slot before approval."): return
	var overwrite_panel := overwrite_layer.get_child(1) as PanelContainer
	var overwrite_content := overwrite_panel.get_child(0) as VBoxContainer
	var overwrite_confirm := overwrite_content.get_child(1) as Button
	if not _check(overwrite_confirm != null and overwrite_confirm.text == "OVERWRITE AND START NEW GAME", "Overwrite confirmation must clearly identify the destructive action."): return
	overwrite_confirm.emit_signal("pressed")
	await get_tree().process_frame
	if not _check(slot_cfg.load("user://dorval_save.cfg") == OK and not bool(slot_cfg.get_value("slot_1", "unlocked_leaside", true)) and str(slot_cfg.get_value("slot_1", "area", "")) == "Newleaf Crescent" and bool(slot_cfg.get_value("slot_2", "available", false)) and bool(slot_cfg.get_value("slot_3", "available", false)), "Confirmed overwrite must reset only the selected slot and preserve the other two saves."): return

	# The overwrite correctly reset slot 1. This test resumes the already-open
	# Leaside route, so restore that checkpoint precondition before crossing to
	# McRae; the transition then persists both earned unlock flags.
	game.set("active_slot_unlocked_leaside", true)

	# Exercise the Newleaf-to-McRae handoff and verify the correct travel direction.
	if not _check(game_script.source_code.contains('objective.text = "Make your way down McCrae to Newleaf Crescent."') and game_script.source_code.contains('street_title.text = "NOW ENTERING McCRAE"'), "McCrae street-entry briefing must name Leaside Drive and the correct street."): return
	game.call("_begin_mcrae_transition")
	await get_tree().create_timer(7.0).timeout
	if not _check(not bool(game.get("street_transition_active")) and str(game.get("current_street")) == "McRAE DRIVE", "McRae transition did not complete."): return
	var mcrae_panorama: Texture2D = game.get("street_panorama")
	var mcrae_source: Texture2D = load("res://images/MCrae.png")
	var mcrae_ratio := float(mcrae_panorama.get_width()) / maxf(float(mcrae_panorama.get_height()), 1.0) if mcrae_panorama != null else 0.0
	var mcrae_source_ratio := float(mcrae_source.get_width()) / maxf(float(mcrae_source.get_height()), 1.0) if mcrae_source != null else -1.0
	if not _check(mcrae_panorama != null and mcrae_panorama.get_height() == 512 and absf(mcrae_ratio - mcrae_source_ratio) < 0.002 and absf(float(game.get("world_end")) - float(mcrae_panorama.get_width())) < 1.0, "McRae panorama must be installed at the normalized height with its original full-width aspect ratio."): return
	print("[MCRAE SPAWN VERIFY] player=", player.position, " world_end=", game.get("world_end"), " visual=", visual, " facing=", visual.get("facing"), " visible=", visual.visible, " modulate=", visual.modulate)
	if not _check(absf(player.position.x - (float(game.get("world_end")) - 220.0)) < 1.0 and float(visual.get("facing")) < 0.0 and visual.visible and visual.modulate == Color.WHITE, "John must enter at McRae's right-side safe spawn, visibly clear of the attack controls and facing left toward Newleaf."): return
	if not _check(game_script.source_code.contains("var previous_camera := player.get_node_or_null(\"Camera2D\") as Camera2D") and game_script.source_code.contains("previous_camera.free()") and game_script.source_code.contains("var camera := Camera2D.new()") and game_script.source_code.contains("camera.position = Vector2(0.0, 256.0 - player.position.y)") and game_script.source_code.contains("camera.zoom = Vector2(1.0546875, 1.0546875)") and game_script.source_code.contains("camera.make_current()") and game_script.source_code.contains("camera.force_update_scroll()") and game_script.source_code.contains("await reveal_mcrae.finished") and game_script.source_code.contains('mcrae_visual.set("facing", -1.0)'), "McRae transition must replace Leaside's retained camera and preserve the safe, left-facing entry through the final fade."): return
	# Verify the McRae-to-Newleaf handoff, supplied transition artwork, and rightward entry.
	if not _check(game_script.source_code.contains('const NEWLEAF_FORWARD_IMAGE := preload("res://images/McRae to NewLeaf.png")') and game_script.source_code.contains('street_title.text = "NOW ENTERING NEWLEAF CRESCENT"') and game_script.source_code.contains('objective.text = "Make your way down Newleaf Crescent to find the secret shortcut."'), "Newleaf briefing must use the supplied transition image, exact heading, and shortcut objective."): return
	game.call("_begin_newleaf_transition")
	await get_tree().create_timer(7.0).timeout
	if not _check(not bool(game.get("street_transition_active")) and str(game.get("current_street")) == "NEWLEAF CRESCENT", "Newleaf transition did not complete."): return
	var newleaf_panorama: Texture2D = game.get("street_panorama")
	var newleaf_source: Texture2D = load("res://images/Newleaf.png")
	var newleaf_ratio := float(newleaf_panorama.get_width()) / maxf(float(newleaf_panorama.get_height()), 1.0) if newleaf_panorama != null else 0.0
	var newleaf_source_ratio := float(newleaf_source.get_width()) / maxf(float(newleaf_source.get_height()), 1.0) if newleaf_source != null else -1.0
	if not _check(newleaf_panorama != null and newleaf_panorama.get_height() == 512 and absf(newleaf_ratio - newleaf_source_ratio) < 0.002 and absf(float(game.get("world_end")) - float(newleaf_panorama.get_width())) < 1.0, "Newleaf must retain the supplied continuous panorama at normalized height without cropping or changing its aspect ratio."): return
	if not _check(absf(player.position.x - 220.0) < 1.0 and float(visual.get("facing")) > 0.0, "John must enter Newleaf at the far left, facing right down the street."): return
	if not _check(game_script.source_code.contains('forward_view.texture = NEWLEAF_FORWARD_IMAGE') and game_script.source_code.contains('_normalize_street_panorama(STREET_PANORAMA_IMAGE, "Newleaf Crescent")'), "Newleaf transition must use its dedicated forward image and original continuous panorama."): return
	if not _check(game_script.source_code.contains("const BRIEFING_DISPLAY_SECONDS := 3.0") and game_script.source_code.contains("func _run_stage_one_briefing_loading_timer(") and game_script.source_code.contains("await _run_stage_one_briefing_loading_timer(splash_layer, BRIEFING_DISPLAY_SECONDS)"), "Automatic street briefings must total four seconds, including reveal and cover fades."): return
	# The live McRae-to-Newleaf transition must restore the original pickup
	# automatically, at its original world position, without test-side spawning.
	if not _check(not bool(game.get("has_slingshot")) and game.get("slingshot_pickup") != null, "Entering Newleaf from McRae must automatically spawn the slingshot pickup."): return
	var final_pickup: Sprite2D = game.get("slingshot_pickup")
	if not _check(final_pickup.position == Vector2(1190.0, 475.0), "The restored Newleaf slingshot must retain its original pickup position."): return
	player.position = final_pickup.position
	game.call("_update_slingshot_pickup")
	if not _check(bool(game.get("has_slingshot")) and game.get("slingshot_pickup") == null and game.get("slingshot_notice") != null, "Collecting the restored pickup must enable the slingshot and show its original notification."): return
	if not _check(bool(get_tree().paused), "Collecting the slingshot must pause gameplay while its notification is visible."): return
	game.call("_dismiss_slingshot_notification")
	if not _check(not get_tree().paused and game.get("slingshot_notice") == null, "Dismissing the slingshot notification must resume gameplay."): return
	if not _check(game_script.source_code.contains('const WOODLAWN_BRIEFING_IMAGE := preload("res://images/Newleaf to Leaside (Secret Path).png")') and game_script.source_code.contains('const WOODLAWN_PARK_IMAGE := preload("res://images/Woodlawn Park.png")') and game_script.source_code.contains('street_title.text = "SECRET SHORTCUT PATH TO LEASIDE DRIVE"') and game_script.source_code.contains('objective.text = "Make your way to Woodlawn Park."'), "Woodlawn briefing must use both supplied assets and the exact heading/objective."): return
	if not _check(game_script.source_code.contains('if current_street == "NEWLEAF CRESCENT" and player.position.x >= world_end - 45.0:') and game_script.source_code.contains("func _begin_woodlawn_park_transition() -> void:"), "Reaching the far-right edge of Newleaf must trigger the Woodlawn transition."): return
	var viewport_before_woodlawn := game.get_viewport()
	var previous_park_camera := viewport_before_woodlawn.get_camera_2d()
	if not _check(previous_park_camera != null, "Newleaf must have an active camera before the Woodlawn handoff."): return
	var previous_park_camera_id := previous_park_camera.get_instance_id()
	game.call("_begin_woodlawn_park_transition")
	await get_tree().create_timer(7.0).timeout
	if not _check(not bool(game.get("street_transition_active")) and str(game.get("current_street")) == "WOODLAWN PARK" and str(game.get("active_slot_area")) == "Woodlawn Park", "Woodlawn transition did not complete or save the new area."): return
	var park_panorama: Texture2D = game.get("street_panorama")
	if not _check(park_panorama != null and park_panorama.get_height() == 512 and absf(float(game.get("world_end")) - float(park_panorama.get_width())) < 1.0, "Woodlawn Park image must be installed as a full-width 512px panorama."): return
	if not _check(absf(player.position.x - (float(game.get("world_end")) - 320.0)) < 1.0 and float(visual.get("facing")) < 0.0, "John must enter Woodlawn Park at the far right, facing left."): return
	var park_camera := game.get_viewport().get_camera_2d()
	if not _check(park_camera != null and park_camera.get_parent() == player and park_camera.get_instance_id() != previous_park_camera_id, "Woodlawn must leave the newly-created player camera active in the viewport."): return
	var player_camera_count := 0
	for child in player.get_children():
		if child is Camera2D:
			player_camera_count += 1
	if not _check(player_camera_count == 1 and park_camera.is_current(), "Woodlawn must leave exactly one camera attached to Johnny, and it must be the active camera."): return
	if not _check(is_equal_approx(park_camera.zoom.x, 1.0546875) and is_equal_approx(park_camera.zoom.y, 1.0546875) and park_camera.limit_left == 0 and park_camera.limit_right == int(game.get("world_end")) and park_camera.limit_top == 0 and park_camera.limit_bottom == 512, "Woodlawn camera must use the verified zoom and complete panorama limits."): return
	var park_visible_half_width := park_camera.get_viewport_rect().size.x / (2.0 * park_camera.zoom.x)
	var park_screen_center_x := park_camera.get_screen_center_position().x
	if not _check(park_screen_center_x - park_visible_half_width >= float(park_camera.limit_left) - 1.0 and park_screen_center_x + park_visible_half_width <= float(park_camera.limit_right) + 1.0, "Woodlawn camera's actual visible world bounds must remain inside the panorama."): return
	# The first Woodlawn section must lead into a distinct second section.
	if not _check(game_script.source_code.contains('const WOODLAWN_PLAYGROUND_BRIEFING_IMAGE := preload("res://images/Woodlawn Enter.png")') and game_script.source_code.contains('const WOODLAWN_PLAYGROUND_IMAGE := preload("res://images/Woodlawn Park.png")'), "The two newly uploaded Woodlawn assets must be wired into the game."): return
	if not _check(game_script.source_code.contains('if current_street == "WOODLAWN PARK" and player.position.x <= 42.0:') and game_script.source_code.contains("_begin_woodlawn_playground_transition()"), "Reaching the left edge of the first Woodlawn section must trigger the playground briefing."): return
	var camera_before_playground := game.get_viewport().get_camera_2d()
	if not _check(camera_before_playground != null, "The first Woodlawn section must have an active camera before the playground handoff."): return
	var camera_before_playground_id := camera_before_playground.get_instance_id()
	game.call("_begin_woodlawn_playground_transition")
	await get_tree().create_timer(7.0).timeout
	if not _check(not bool(game.get("street_transition_active")) and str(game.get("current_street")) == "WOODLAWN PARK PLAYGROUND" and str(game.get("active_slot_area")) == "Woodlawn Park Playground", "The second Woodlawn transition must complete as a separate saved section."): return
	if not _check(game_script.source_code.contains('street_title.text = "Now entering Woodlawn Park."') and game_script.source_code.contains('objective.text = "Make your way through the park to the playground."'), "The new briefing must display the exact requested heading and objective."): return
	var playground_panorama: Texture2D = game.get("street_panorama")
	if not _check(playground_panorama != null and playground_panorama.get_height() == 512 and absf(float(game.get("world_end")) - float(playground_panorama.get_width())) < 1.0, "The new playground image must load as its own full-width 512px panorama."): return
	if not _check(absf(player.position.x - (float(game.get("world_end")) - 320.0)) < 1.0 and float(visual.get("facing")) < 0.0, "Johnny must enter the second Woodlawn panorama at its far-right side facing left."): return
	var playground_camera := game.get_viewport().get_camera_2d()
	if not _check(playground_camera != null and playground_camera.get_parent() == player and playground_camera.get_instance_id() != camera_before_playground_id and playground_camera.is_current(), "The playground section must refresh and activate its own player camera."): return
	if not _check(playground_camera.limit_left == 0 and playground_camera.limit_right == int(game.get("world_end")) and is_equal_approx(playground_camera.zoom.x, 1.0546875) and is_equal_approx(playground_camera.zoom.y, 1.0546875), "The playground camera must use the new panorama's complete bounds."): return
	var mattijuana := game.get("mattijuana_boss") as Node2D
	if not _check(mattijuana != null and str(game.get("mattijuana_boss_state")) == "waiting" and mattijuana.position == Vector2(110.0, 360.0), "Matt-ijuana must be present and waiting at the far-left side of the playground before the final enemy is defeated."): return
	if not _check(game_script.source_code.contains('const MATTIJUANA_BOSS_MUSIC := preload("res://images/10_Angel With The Scabbed Wings.mp3")') and game_script.source_code.contains("func _maybe_begin_mattijuana_entrance()") and game_script.source_code.contains("func _begin_mattijuana_entrance()") and game_script.source_code.contains("func _show_mattijuana_intro()"), "Matt-ijuana's soundtrack handoff and entrance sequence must be connected."): return
	if not _check(game_script.source_code.contains("func _show_mattijuana_intro()") and game_script.source_code.contains("MATTIJUANA_INTRO_VOICE") and not game_script.source_code.contains("HIT MATTIJUANA!") and not game_script.source_code.contains("MATTIJUANA TRANSFORMS!") and not game_script.source_code.contains("THE MONSTER AWAKENS!") and not game_script.source_code.contains("PHASE TWO: THE BURNING JOINT!") and not game_script.source_code.contains("FINAL PHASE: THE FIRE-BREATHING MONSTER!") and not game_script.source_code.contains("You stepped into the wrong damn park") and game_script.source_code.contains("if mattijuana_boss_state not in [\"inactive\", \"waiting\"]") and game_script.source_code.contains("notice_timer = 0.0"), "Matt-ijuana must retain its intro voice while showing no dialogue or instructional popups during the fight."): return
	if not _check(game_script.source_code.contains("MATTIJUANA_HUMAN_VISUAL") and game_script.source_code.contains("human_fight") and game_script.source_code.contains("phase2_pending"), "Matt-ijuana human combat and phase handoff must be wired into the gameplay controller."): return
	if not _check(game_script.source_code.contains("MATTIJUANA_JOINT_VISUAL") and game_script.source_code.contains("joint_fight") and game_script.source_code.contains("phase3_pending") and game_script.source_code.contains("func _transition_mattijuana_to_joint()"), "Matt-ijuana second-phase visual, combat state, or transition into the final phase is missing."): return
	if not _check(game_script.source_code.contains("mattijuana_health = maxi(0, mattijuana_health - 1)") and game_script.source_code.contains("mattijuana_health_bar.call(\"update_health\", mattijuana_health, mattijuana_phase, 10)"), "Matt-ijuana hits must reduce the active phase health and update the boss health bar."): return
	if not _check(game_script.source_code.contains("MattijuanaBossHUDLayer") and game_script.source_code.contains("boss_hud_layer.layer = 40") and game_script.source_code.contains("boss_hud_layer.visible = false") and game_script.source_code.contains("health_bar.set(\"davy_hud_style\", true)") and game_script.source_code.contains("health_bar.set(\"boss_name\", \"MATTIJUANA\")") and not game_script.source_code.contains("health_bar.position = Vector2(0.0, -218.0)"), "Matt-ijuana must use the fixed top-of-screen Davy Jones-style HUD with its own name, not a world-space bar above the boss."): return
	var mattijuana_health_bar_source := FileAccess.get_file_as_string("res://scripts/davy_boss_health_bar.gd")
	if not _check(mattijuana_health_bar_source.contains("var boss_name := \"DAVY JONES\"") and mattijuana_health_bar_source.contains("draw_string(ThemeDB.fallback_font, Vector2(left, -12.0), boss_name"), "The shared boss HUD must render its configurable boss name using the same title styling."): return
	if not _check(ResourceLoader.exists("res://images/sprites/mattijuana_joint_phase.png"), "Matt-ijuana burning-joint phase animation strip is missing."): return
	for asset_name in ["mattijuana_human_walk.png", "mattijuana_human_attack.png", "mattijuana_human_fall.png", "mattijuana_human_recover.png"]:
		if not _check(ResourceLoader.exists("res://images/sprites/" + asset_name), "Matt-ijuana human animation asset missing: " + asset_name): return
	# The in-game Mission Select option must save current progress, cleanly
	# remove gameplay controls/actors, and reopen the map without resetting the slot.
	var active_hud: CanvasLayer = game.get("hud")
	var active_menu_panel := active_hud.get_child(1) as PanelContainer
	var active_menu_contents := active_menu_panel.get_child(0) as VBoxContainer
	var title_menu_action := active_menu_contents.get_node("ReturnToTitleScreenButton") as Button
	var stage_menu_action := active_menu_contents.get_node("ReturnToStageSelectButton") as Button
	var mission_select_action := active_menu_contents.get_node("ReturnToMissionSelectButton") as Button
	if not _check(active_menu_contents.get_child_count() == 3 and title_menu_action.text == "RETURN TO TITLE SCREEN" and stage_menu_action.text == "RETURN TO STAGE SELECT" and mission_select_action.text == "RETURN TO MISSION SELECT" and active_menu_contents.get_child(0) == title_menu_action and active_menu_contents.get_child(1) == stage_menu_action and active_menu_contents.get_child(2) == mission_select_action, "The in-game menu must list Title Screen, Stage Select, then Mission Select in the exact requested order."): return
	if not _check(game_script.source_code.contains('func _queue_game_return(destination: String)') and game_script.source_code.contains('call_deferred("_complete_game_return", destination)') and game_script.source_code.contains('if destination == "stage_select":') and game_script.source_code.contains('elif destination == "title":') and game_script.source_code.contains('mattijuana_boss.free()'), "Every in-game navigation exit must use deferred save-safe teardown and clear active boss state."): return
	var expected_saved_position: Vector2 = player.position
	var expected_active_slot := int(game.get("active_save_slot"))
	var expected_lives := int(game.get("player_lives"))
	mission_select_action.emit_signal("pressed")
	await get_tree().process_frame
	var returned_map: CanvasLayer = game.get("map_layer")
	var returned_cfg := ConfigFile.new()
	var active_slot_index := int(game.get("active_save_slot"))
	var active_slot_section := "slot_%d" % (active_slot_index + 1)
	if not _check(not bool(game.get("game_started")) and game.get("player") == null and game.get("hud") == null and returned_map != null and returned_cfg.load("user://dorval_save.cfg") == OK, "Returning to Mission Select must stop gameplay, clear the player and HUD, and successfully reopen the map."): return
	var saved_player_x := float(returned_cfg.get_value(active_slot_section, "player_x", -1.0))
	var saved_player_y := float(returned_cfg.get_value(active_slot_section, "player_y", -1.0))
	print("Mission Select save verification: slot=", active_slot_index, " area=", returned_cfg.get_value(active_slot_section, "area", ""), " slingshot=", returned_cfg.get_value(active_slot_section, "has_slingshot", false), " Leaside=", returned_cfg.get_value(active_slot_section, "unlocked_leaside", false), " McRae=", returned_cfg.get_value(active_slot_section, "unlocked_mcrae", false), " lives=", returned_cfg.get_value(active_slot_section, "lives", -1), " expected_lives=", expected_lives)
	if not _check(active_slot_index == expected_active_slot and str(returned_cfg.get_value(active_slot_section, "area", "")) == "Woodlawn Park Playground" and bool(returned_cfg.get_value(active_slot_section, "has_slingshot", false)) and bool(returned_cfg.get_value(active_slot_section, "unlocked_leaside", false)) and bool(returned_cfg.get_value(active_slot_section, "unlocked_mcrae", false)) and int(returned_cfg.get_value(active_slot_section, "lives", -1)) == expected_lives, "Returning to Mission Select must preserve the active slot, latest checkpoint, inventory, unlocks, and lives."): return
	if not _check(is_equal_approx(saved_player_x, expected_saved_position.x) and is_equal_approx(saved_player_y, expected_saved_position.y), "Returning to Mission Select must persist the player's exact last position in the active save slot."): return
	if not _check(returned_map.get_node_or_null("JohnHouseCheckpointHitbox") != null and returned_map.get_node_or_null("McRaeCheckpointMarker") != null, "Returning to Mission Select must restore the correct unlocked mission markers."): return
	if not _check(bool(returned_cfg.get_value("slot_2", "available", false)) and bool(returned_cfg.get_value("slot_3", "available", false)) and bool(returned_cfg.get_value("slot_3", "unlocked_mcrae", false)), "Returning to Mission Select must leave the other save slots and their progress untouched."): return
	if not _check(game.get("rivals").is_empty() and game.get("slingshot_projectiles").is_empty() and game.get("slingshot_pickup") == null and game.get("baggy_pickup") == null and game.get("touch_direction_by_finger").is_empty() and game.get("direction_touch_buttons").is_empty(), "Returning to Mission Select must clear enemies, projectiles, pickups, and stale touch controls."): return
	# Enter Leaside directly to verify the new pickup's real world placement,
	# transparent crop, and both health outcomes through the collision handler.
	game.call("_begin_stage_one_mission")
	await get_tree().process_frame
	var baggy: Sprite2D = game.get("baggy_pickup")
	if not _check(baggy != null and baggy.name == "LeasideBaggyHealthPickup" and is_equal_approx(baggy.position.y, 475.0) and is_equal_approx(baggy.scale.x, 0.12), "The baggy pickup must be small and lie in the middle of the Leaside roadway."): return
	var baggy_image := baggy.texture.get_image()
	if not _check(baggy_image != null and baggy_image.get_width() < 166 and baggy_image.get_height() < 263 and baggy_image.get_pixel(0, 0).a < 0.02 and baggy_image.get_pixel(baggy_image.get_width() - 1, baggy_image.get_height() - 1).a < 0.02, "The baggy art must be cropped to the original object with a transparent background."): return
	var bricks: Sprite2D = game.get("brick_stash_pickup")
	if not _check(bricks != null and bricks.name == "LeasideSixBrickPickup" and is_equal_approx(bricks.position.y, 475.0) and is_equal_approx(bricks.scale.x, 0.09), "The six-brick pickup must be placed on the later Leaside roadway at roughly 2–3 times the baggy's visible size."): return
	var bricks_image := bricks.texture.get_image()
	if not _check(bricks_image != null and bricks_image.get_width() < 780 and bricks_image.get_height() < 600 and bricks_image.get_pixel(0, 0).a < 0.02 and bricks_image.get_pixel(bricks_image.get_width() - 1, bricks_image.get_height() - 1).a < 0.02, "The six-brick artwork must be tightly cropped with a transparent white background."): return
	var enemy_xs: Array[float] = []
	for rival in game.get("rivals"):
		if rival.position.x > 55.0:
			enemy_xs.append(rival.position.x)
	enemy_xs.sort()
	if not _check(enemy_xs.size() >= 5 and baggy.position.x > enemy_xs[1] and baggy.position.x < enemy_xs[2], "The baggy must sit just beyond the first two enemies and before the third."): return
	if not _check(bricks.position.x > enemy_xs[3] and bricks.position.x < enemy_xs[4], "The six-brick pickup must be placed between the fourth and fifth enemies on Leaside."): return
	game.set("player_health", 3)
	game.get("player").position = baggy.position
	game.call("_update_baggy_pickup")
	if not _check(game.get("baggy_pickup") == null and int(game.get("player_health")) == 5 and not bool(game.get("player_bonus_heart")), "Collecting the Leaside baggy while damaged must restore five hearts and consume the pickup."): return
	if not _check(game.get("baggy_notice") != null and get_tree().paused, "Collecting the baggy must show its notification and pause gameplay."): return
	var baggy_popup: Control = game.get("baggy_notice")
	var baggy_panel := baggy_popup.get_child(1).get_child(0) as PanelContainer
	var baggy_contents := baggy_panel.get_child(0) as VBoxContainer
	var baggy_artwork := baggy_contents.get_child(2) as TextureRect
	var popup_music: AudioStreamPlayer = game.get("music_player")
	if not _check(baggy_panel != null and is_equal_approx(baggy_panel.custom_minimum_size.x, 330.0) and baggy_artwork != null and baggy_artwork.texture.resource_path == "res://images/image_108a4396.jpg" and baggy_artwork.custom_minimum_size == Vector2(280.0, 190.0) and game.get_script().source_code.contains('heading.text = "COKE BAGGIE"') and game.get_script().source_code.contains('description.text = "Snorting a rockstar line restores your energy!"'), "COKE BAGGIE popup must retain its smaller centered layout, complete collage, and exact approved wording."): return
	if not _check(popup_music != null and popup_music.process_mode == Node.PROCESS_MODE_ALWAYS, "Background music must continue while the baggy notification pauses gameplay."): return
	var baggy_close_player: AudioStreamPlayer = game.get("baggy_close_player")
	var original_popup_music_volume_db := popup_music.volume_db
	game.call("_dismiss_baggy_notification")
	if not _check(game.get("baggy_notice") == null and get_tree().paused and bool(game.get("baggy_close_sound_active")) and baggy_close_player.stream != null and baggy_close_player.process_mode == Node.PROCESS_MODE_ALWAYS and is_equal_approx(popup_music.volume_db, -80.0), "Closing the baggy notification must start the long-sniff sound while keeping gameplay paused and music silent."): return
	game.call("_on_baggy_close_sound_finished")
	if not _check(not get_tree().paused and is_equal_approx(popup_music.volume_db, original_popup_music_volume_db) and popup_music.process_mode == Node.PROCESS_MODE_INHERIT, "Background music and gameplay must resume only after the baggy close sound finishes."): return
	game.call("_create_baggy_pickup")
	baggy = game.get("baggy_pickup")
	game.set("player_health", 5)
	game.get("player").position = baggy.position
	game.call("_update_baggy_pickup")
	if not _check(game.get("baggy_pickup") == null and int(game.get("player_health")) == 6 and bool(game.get("player_bonus_heart")), "Collecting the Leaside baggy at full health must grant the sixth heart."): return
	if not _check(game.get("baggy_notice") != null and get_tree().paused, "The baggy notification must also appear and pause gameplay when the bonus heart is granted."): return
	game.call("_dismiss_baggy_notification")
	if not _check(get_tree().paused and bool(game.get("baggy_close_sound_active")) and is_equal_approx(popup_music.volume_db, -80.0), "The second baggy notification must also hold gameplay and silence music during its close sound."): return
	game.call("_on_baggy_close_sound_finished")
	if not _check(not get_tree().paused and is_equal_approx(popup_music.volume_db, original_popup_music_volume_db), "The second baggy notification must resume only after its close sound finishes."): return
	game.call("_consume_player_heart")
	if not _check(int(game.get("player_health")) == 5 and not bool(game.get("player_bonus_heart")), "Losing the bonus heart must return the HUD to the standard five hearts."): return
	game.set("player_health", 0)
	game.set("player_bonus_heart", true)
	game.call("_reset_player_health")
	if not _check(int(game.get("player_health")) == 5 and not bool(game.get("player_bonus_heart")), "A depleted six-heart set must reset to five hearts on the next life."): return
	# Exercise the in-game return-to-title route and verify that the soundtrack
	# is actively playing again with the original title theme and volume.
	game.call("_queue_game_return", "title")
	await get_tree().process_frame
	await get_tree().process_frame
	var returned_title_layer := game.get("title_layer") as CanvasLayer
	var restarted_title_music := game.get("music_player") as AudioStreamPlayer
	if not _check(not bool(game.get("game_started")) and returned_title_layer != null and is_instance_valid(returned_title_layer), "Returning from gameplay must restore the title screen."): return
	if not _check(restarted_title_music != null and restarted_title_music.playing and restarted_title_music.stream != null and restarted_title_music.stream.resource_path == "res://images/02 - Title Theme.wav" and is_equal_approx(restarted_title_music.volume_db, -18.0), "Returning to the title screen must restart the original title soundtrack at its established volume."): return
	# The save-slot cancel button is a second route back to the title screen.
	game.call("_show_save_slot_picker", false)
	restarted_title_music.stop()
	game.call("_cancel_save_slot_picker")
	await get_tree().process_frame
	await get_tree().process_frame
	var cancelled_picker_music := game.get("music_player") as AudioStreamPlayer
	if not _check(game.get("save_slot_layer") == null and game.get("title_layer") != null and cancelled_picker_music != null and cancelled_picker_music.playing and cancelled_picker_music.stream.resource_path == "res://images/02 - Title Theme.wav" and is_equal_approx(cancelled_picker_music.volume_db, -18.0), "Cancelling the save-slot picker must restore the title screen and restart its soundtrack."): return
	smoke_test_finished = true
	print("Gameplay quality checks passed: clown death completion, resource cleanup, Stage One Clear, driving, and existing gameplay flows.")
	# Let this async _ready() return so its many local Texture/Image/Node
	# references are released before the final ObjectDB/resource leak check.
	call_deferred("_finish_successful_smoke_test")

func _finish_successful_smoke_test() -> void:
	await get_tree().process_frame
	_cleanup_game_under_test()
	await get_tree().process_frame
	get_tree().quit(0)


func _clown_frame_has_single_grouped_silhouette(image: Image) -> bool:
	if image == null or image.get_width() != 192 or image.get_height() != 192:
		return false
	var expanded := PackedByteArray()
	expanded.resize(192 * 192)
	expanded.fill(0)
	var visible_count := 0
	for y in range(192):
		for x in range(192):
			if image.get_pixel(x, y).a <= 0.01:
				continue
			visible_count += 1
			for dy in range(-4, 5):
				for dx in range(-4, 5):
					var px := x + dx
					var py := y + dy
					if px >= 0 and px < 192 and py >= 0 and py < 192:
						expanded[py * 192 + px] = 1
	if visible_count == 0:
		return false
	var visited := PackedByteArray()
	visited.resize(192 * 192)
	visited.fill(0)
	var component_count := 0
	for start in range(expanded.size()):
		if expanded[start] == 0 or visited[start] != 0:
			continue
		component_count += 1
		if component_count > 1:
			return false
		var queue := PackedInt32Array([start])
		visited[start] = 1
		var cursor := 0
		while cursor < queue.size():
			var current := queue[cursor]
			cursor += 1
			var cx := current % 192
			var cy := int(current / 192)
			for dy in range(-1, 2):
				for dx in range(-1, 2):
					var nx := cx + dx
					var ny := cy + dy
					if nx < 0 or nx >= 192 or ny < 0 or ny >= 192:
						continue
					var neighbor := ny * 192 + nx
					if expanded[neighbor] != 0 and visited[neighbor] == 0:
						visited[neighbor] = 1
						queue.append(neighbor)
	return component_count == 1


func _frame_baseline(texture: Texture2D) -> int:
	if texture == null:
		return -1
	var image := texture.get_image()
	if image == null or image.is_empty():
		return -1
	var baseline := -1
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			if image.get_pixel(x, y).a > 0.01:
				baseline = maxi(baseline, y)
	return baseline

func _frame_edges_are_clear(texture: Texture2D) -> bool:
	if texture == null:
		return false
	var image := texture.get_image()
	if image == null or image.is_empty():
		return false
	for x in range(image.get_width()):
		if image.get_pixel(x, 0).a > 0.01 or image.get_pixel(x, image.get_height() - 1).a > 0.01:
			return false
	for y in range(image.get_height()):
		if image.get_pixel(0, y).a > 0.01 or image.get_pixel(image.get_width() - 1, y).a > 0.01:
			return false
	return true

func _cleanup_game_under_test() -> void:
	if is_instance_valid(game_under_test):
		# Stop every live audio stream and clear its resource reference before
		# destroying the game tree. This releases AudioStreamPlayback objects.
		for audio_node in game_under_test.find_children("*", "AudioStreamPlayer", true, false):
			var audio_player := audio_node as AudioStreamPlayer
			if audio_player != null:
				audio_player.stop()
				audio_player.stream = null
		for audio_node in game_under_test.find_children("*", "AudioStreamPlayer2D", true, false):
			var audio_player_2d := audio_node as AudioStreamPlayer2D
			if audio_player_2d != null:
				audio_player_2d.stop()
				audio_player_2d.stream = null
		if game_under_test.get_parent() != null:
			game_under_test.get_parent().remove_child(game_under_test)
		game_under_test.free()
	game_under_test = null

func _check(condition: bool, message: String) -> bool:
	if not condition:
		smoke_test_finished = true
		push_error(message)
		_cleanup_game_under_test()
		# Let the failed assertion unwind its local node/texture references before
		# shutting down the SceneTree, otherwise Resource/ObjectDB reports are noisy.
		call_deferred("_quit_after_failed_check")
		return false
	return true

func _quit_after_failed_check() -> void:
	await get_tree().process_frame
	_cleanup_game_under_test()
	await get_tree().process_frame
	get_tree().quit(1)
# Regression coverage: clown atlas uses proportional 3x6 bounds for 1349x736 source pixels.
