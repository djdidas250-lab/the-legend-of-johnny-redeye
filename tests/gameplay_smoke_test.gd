extends Node

# Stage 2 baseline smoke tests: three-lane steering, procedural single-chassis steering, and a simple police approach.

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
	if not _check(davy_script_text.contains("const STAGE2_DRIVING_MUSIC_CINEMATIC_STOP_SECONDS := 45.0"), "Stage Two Mission One driving music must stop 45 seconds after the Golden Variety cinematic begins."): return
	if not _check(davy_script_text.contains("stage2_driving_music_elapsed = 0.0\n\tstage2_driving_music_cinematic_timer_active = stage2_driving_music_active\n\t# Sound cues"), "Mission One music cutoff timer must reset at cinematic playback start."): return
	if not _check(davy_script_text.contains("stage2_driving_music_active and stage2_driving_music_cinematic_timer_active"), "Mission One music cutoff timer must remain inactive during road driving."): return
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
	var stage_clear_continue_start := davy_script_text.find("func _continue_from_stage_clear()")
	var stage_clear_continue_end := davy_script_text.find("\nfunc ", stage_clear_continue_start + 8)
	var stage_clear_continue_block := davy_script_text.substr(stage_clear_continue_start, stage_clear_continue_end - stage_clear_continue_start)
	if not _check(davy_script_text.contains("stage_two_clown_kill_count += 1") and davy_script_text.contains("stage_two_pig_kill_count += 1") and davy_script_text.contains("stage_clear_kill_total = stage_one_kill_count if stage_number == 1 else stage_two_clown_kill_count") and davy_script_text.contains("StageClearPigCountCaption") and davy_script_text.contains("StageClearPigTally") and davy_script_text.contains("StageClearPigSkullCrosshair") and davy_script_text.contains("stage_two_pig_kill_count") and stage_clear_continue_block.contains("_play_title_click()"), "Stage Two Clear must count clowns and destroyed police cars separately, show the PIGS row with the matching skull, and play the standard menu click when continuing."): return
	var mission_three_video_start := davy_script_text.find("func _play_stage2_mission3_final_cinematic()")
	var mission_three_video_end := davy_script_text.find("\nfunc ", mission_three_video_start + 8)
	var mission_three_video_block := davy_script_text.substr(mission_three_video_start, mission_three_video_end - mission_three_video_start)
	if not _check(mission_three_video_block.contains("MissionThreePoliceLightPerimeter") and mission_three_video_block.contains("render_mode unshaded, blend_add") and mission_three_video_block.contains("red_burst") and mission_three_video_block.contains("blue_burst") and mission_three_video_block.contains("smoothstep(0.0, 0.58, min(edge_x, edge_y))"), "Mission Three cinematic must retain a subtle alternating red/blue emergency-light perimeter glow with soft inward falloff."): return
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
	var stage_one_phone_finish := matt_clear_block.find("_play_post_boss_phone_cinematic()")
	var stage_one_identity_set := matt_clear_block.find("stage_clear_stage_number = 1", stage_one_phone_finish)
	var stage_one_clear_call := matt_clear_block.find("_show_stage_one_clear_screen()", stage_one_identity_set)
	if not _check(stage_one_phone_finish >= 0 and stage_one_identity_set > stage_one_phone_finish and stage_one_clear_call > stage_one_identity_set and not matt_clear_block.contains("_return_to_mission_select()"), "Stage One Clear must wait for the complete Johnny/Gil phone cinematic, explicitly select Stage One for the completed run, then show only its tally and bosses."): return
	var stage_two_clear_start := davy_script_text.find("func _on_stage2_mission3_final_cinematic_finished()")
	var stage_two_clear_end := davy_script_text.find("\\nfunc ", stage_two_clear_start + 8)
	var stage_two_clear_block := davy_script_text.substr(stage_two_clear_start, stage_two_clear_end - stage_two_clear_start)
	var stage_two_identity_set := stage_two_clear_block.find("stage_clear_stage_number = 2")
	var stage_two_clear_call := stage_two_clear_block.find("_show_stage_one_clear_screen()", stage_two_identity_set)
	if not _check(stage_two_identity_set >= 0 and stage_two_clear_call > stage_two_identity_set and stage_two_clear_block.contains("stage_two_clown_kill_count") and davy_script_text.contains("stage_clear_kill_total = stage_one_kill_count if stage_number == 1 else stage_two_clown_kill_count"), "Stage Two Clear must explicitly select Stage Two after its ending cinematic and use only the Stage Two clown tally, with pigs tallied separately."): return
	if not _check(davy_script_text.contains("Stage2TruckChassis") and davy_script_text.contains("RearAxlePivot") and davy_script_text.contains("FrontAxlePivot") and davy_script_text.contains("STAGE2_TRUCK_WHEEL_TEXTURE") and not davy_script_text.contains("Truck animations.png") and not davy_script_text.contains("Truck Swirve.png"), "The new chassis and independent wheel artwork must fully replace the previous baked-wheel truck assets."): return
	var mission_two_preload_start := davy_script_text.find("func _start_stage2_mission_two_preload()")
	var mission_two_preload_end := davy_script_text.find("\nfunc ", mission_two_preload_start + 8)
	var mission_two_preload_block := davy_script_text.substr(mission_two_preload_start, mission_two_preload_end - mission_two_preload_start)
	if not _check(mission_two_preload_block.contains('"res://images/Chassis up.png"') and mission_two_preload_block.contains('"res://images/Chassis down.png"') and mission_two_preload_block.contains("STAGE2_TRUCK_CHASSIS_UP_TEXTURE = load") and mission_two_preload_block.contains("STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE = load") and mission_two_preload_block.contains("STAGE2_TRUCK_CHASSIS_UP_TEXTURE == null") and mission_two_preload_block.contains("STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE == null") and mission_two_preload_block.contains('"res://images/wheel.png"') and mission_two_preload_block.contains("STAGE2_TRUCK_WHEEL_TEXTURE = load"), "Mission Two must preload and validate both authored directional chassis poses and the single circular wheel texture used for continuous spin."): return
	if not _check(davy_script_text.contains("func _show_stage_two_mission_two_briefing()") and davy_script_text.contains("stage2_mission_two_preload_started = false") and davy_script_text.contains("stage2_mission_two_preload_ready = false") and davy_script_text.contains("func _stage2_mission_two_scene_is_prepared()") and davy_script_text.contains("is_instance_valid(stage2_police_layer)"), "Mission Two briefing must reset pipeline state and verify the complete prepared driving scene, including police."): return
	var mission_two_panorama_start := davy_script_text.find("func _build_stage2_mission_two_panorama() -> void:")
	var mission_two_panorama_end := davy_script_text.find("\n\nfunc _build_stage2_blended_panorama()", mission_two_panorama_start)
	var mission_two_panorama_source := davy_script_text.substr(mission_two_panorama_start, mission_two_panorama_end - mission_two_panorama_start)
	var mission_two_panorama_seams_valid := mission_two_panorama_start >= 0 and mission_two_panorama_end > mission_two_panorama_start and mission_two_panorama_source.contains("STAGE2_MISSION_TWO_WOODLAWN_5_IMAGE") and mission_two_panorama_source.contains("seam_overlaps.append(mini(80,") and mission_two_panorama_source.contains("var seam_start := cursor_x - overlap") and mission_two_panorama_source.contains("var blend_amount := linear_amount * linear_amount * (3.0 - 2.0 * linear_amount)") and mission_two_panorama_source.contains("cursor_x += remaining_width") and not mission_two_panorama_source.contains("cursor_x += source_image.get_width()")
	if not _check(mission_two_panorama_seams_valid, "Mission Two Woodlawn panorama must feather all four adjacent-image joins over a compact, capped 80px overlap and reduce the final panorama width by those overlaps."): return
	if not _check(davy_script_text.contains("func _clear_stage2_driving_layers()") and davy_script_text.contains("stage2_mission_two_preload_started = false") and davy_script_text.contains("stage2_mission_two_preload_ready = false") and davy_script_text.contains("stage2_south_pelham_preload_started = false") and davy_script_text.contains("stage2_south_pelham_preload_ready = false"), "Driving teardown must invalidate all three pipeline readiness states so mission replays rebuild their resources."): return
	if not _check(davy_script_text.contains("func _prewarm_stage2_enemy_sprites()") and not davy_script_text.substr(davy_script_text.find("func _prewarm_stage2_enemy_sprites()"), davy_script_text.find("\nfunc ", davy_script_text.find("func _prewarm_stage2_enemy_sprites()") + 8) - davy_script_text.find("func _prewarm_stage2_enemy_sprites()")).contains("CHARACTER_VISUAL.new()") and davy_script_text.contains("pipeline_wait_frames < 1800") and davy_script_text.contains("pipeline_wait_frames < 1200"), "Mission Two preload must upload the clown walk atlas without constructing the expensive animation controller, and all async readiness waits must have frame budgets."): return
	for police_asset in ["Pig 1.png", "Pig 2.png", "Pig 3.png", "Clown chassis.png", "Clown chassis up.png", "Clown chassis down.png", "car crash.mp3"]:
		if not _check(ResourceLoader.exists("res://images/" + police_asset), "Mission Two police car asset missing: " + police_asset): return
	if not _check(davy_script_text.contains("STAGE2_POLICE_CHASSIS_TEXTURE") and davy_script_text.contains("STAGE2_POLICE_CHASSIS_UP_TEXTURE") and davy_script_text.contains("STAGE2_POLICE_CHASSIS_DOWN_TEXTURE") and davy_script_text.contains('frames.add_frame("drive", STAGE2_POLICE_CHASSIS_TEXTURE)') and davy_script_text.contains('frames.add_frame("swerve_up", STAGE2_POLICE_CHASSIS_UP_TEXTURE)') and davy_script_text.contains('frames.add_frame("swerve_down", STAGE2_POLICE_CHASSIS_DOWN_TEXTURE)') and davy_script_text.contains("stage2_police_rear_axle_offsets") and davy_script_text.contains("stage2_police_front_axle_offsets") and davy_script_text.contains("_stage2_update_police_wheel_spin(delta)") and davy_script_text.contains("stage2_police_front_wheel_spin = fposmod") and davy_script_text.contains("stage2_police_rear_wheel_spin = fposmod") and davy_script_text.contains("1.0 / STAGE2_POLICE_LANE_SWERVE_SECONDS") and davy_script_text.contains("_play_stage2_police_lane_change_animation()") and davy_script_text.contains("stage2_police_light_glow.visible = not stage2_police_wrecked and stage2_police_sprite.visible"), "Police chassis must use the three authored poses, truck-matched axle geometry and continuously road-driven wheel rotation while retaining its beacon and lane-change timing."): return
	if not _check(davy_script_text.contains("func _create_stage2_police_encounter(preserve_wreck: bool = false)") and davy_script_text.contains("func _update_stage2_police_encounter(delta: float)") and davy_script_text.contains("func _stage2_advance_police_screen_x(") and davy_script_text.contains("Stage2PolicePhase.APPROACH_PASS") and davy_script_text.contains("Stage2PolicePhase.HOLD_ENGAGEMENT") and davy_script_text.contains("func _request_stage2_truck_lane_shift(action: String)") and davy_script_text.contains("_set_stage2_truck_steering_animation(1.0, 0.0)") and davy_script_text.contains("_set_stage2_truck_steering_animation(0.0, 1.0)") and not davy_script_text.contains("lane_lock"), "Stage Two must use basic three-lane steering and a simple police approach from behind."): return
	var police_engagement_start := davy_script_text.find("func _stage2_advance_police_screen_x(")
	var police_engagement_end := davy_script_text.find("\n\nfunc _update_stage2_police_encounter", police_engagement_start)
	var police_engagement_source := davy_script_text.substr(police_engagement_start, police_engagement_end - police_engagement_start)
	if not _check(davy_script_text.contains("const STAGE2_RAM_BUMPER_TARGET_GAP := 4.0") and davy_script_text.contains("const STAGE2_RAM_BUMPER_MIN_GAP := 0.0") and davy_script_text.contains("const STAGE2_RAM_BUMPER_MAX_GAP := 8.0") and davy_script_text.contains("func _stage2_update_ram_lunge(delta: float)") and davy_script_text.contains("stage2_police_lane_swerve_active = false") and davy_script_text.contains("stage2_police_lane_swerve_visual_y = ram_police_y") and davy_script_text.contains("func _stage2_texture_horizontal_contact_edge(texture: Texture2D, use_right_edge: bool)") and davy_script_text.contains("_stage2_texture_horizontal_contact_edge(truck_texture, true)") and davy_script_text.contains("_stage2_texture_horizontal_contact_edge(police_texture, false)") and davy_script_text.contains("var truck_front_x := truck_edge_canvas.end.x") and davy_script_text.contains("var bumper_gap := police_rear_x - truck_front_x") and davy_script_text.contains("bumper_gap >= STAGE2_RAM_BUMPER_MIN_GAP") and davy_script_text.contains("STAGE2_RAM_BUMPER_TARGET_GAP") and davy_script_text.contains("stage2_police_screen_x, engage_x, 300.0 * delta") and davy_script_text.contains("image.get_pixel(x, y).a < 0.5"), "RAM contact must use the actual opaque facing edges and register within a small positive bumper gap, without sprite overlap."): return
	var lane_safety_start := davy_script_text.find("func _stage2_get_police_current_frame_texture()")
	var lane_safety_end := davy_script_text.find("func _stage2_spawn_police_lane(", lane_safety_start)
	var lane_safety_source := davy_script_text.substr(lane_safety_start, lane_safety_end - lane_safety_start)
	var behind_check_start := lane_safety_source.find("func _stage2_police_is_behind_truck()")
	var behind_check_end := lane_safety_source.find("\nfunc ", behind_check_start + 8)
	var behind_check_source := lane_safety_source.substr(behind_check_start, behind_check_end - behind_check_start)
	var ahead_check_start := lane_safety_source.find("func _stage2_police_has_fully_cleared_truck()")
	var ahead_check_end := lane_safety_source.find("\nfunc ", ahead_check_start + 8)
	var ahead_check_source := lane_safety_source.substr(ahead_check_start, ahead_check_end - ahead_check_start)
	if not _check(behind_check_source.contains("police_bounds.end.x <= truck_bounds.position.x - STAGE2_VEHICLE_CLEARANCE_PIXELS") and ahead_check_source.contains("_stage2_texture_horizontal_contact_edge(truck_texture, true)") and ahead_check_source.contains("_stage2_texture_horizontal_contact_edge(police_texture, false)") and ahead_check_source.contains("bumper_gap >= STAGE2_VEHICLE_CLEARANCE_PIXELS") and not ahead_check_source.contains("_stage2_get_truck_vehicle_footprint()") and lane_safety_source.contains("func _stage2_begin_police_yield(truck_target_lane: int, truck_current_lane: int)") and lane_safety_source.contains("stage2_police_lane_index = safe_lane") and lane_safety_source.contains("func _stage2_can_truck_enter_lane(target_lane: int, current_lane: int)"), "Stage Two arbitration must retain full-footprint behind detection and use opaque bumper-edge clearance for fully-ahead RAM eligibility."): return
	var lane_request_start := davy_script_text.find("func _request_stage2_truck_lane_shift(action: String)")
	var lane_request_end := davy_script_text.find("func _is_stage2_truck_fully_offscreen", lane_request_start)
	var lane_request_source := davy_script_text.substr(lane_request_start, lane_request_end - lane_request_start)
	if not _check(lane_request_source.find("_stage2_can_truck_enter_lane(requested_lane_index, current_lane_index)") >= 0 and lane_request_source.find("_stage2_can_truck_enter_lane(requested_lane_index, current_lane_index)") < lane_request_source.find("stage2_drive_lane_shift_active = true") and lane_request_source.contains("_stage2_start_truck_lane_bump()") and lane_request_source.find("_stage2_on_left_evade_shift(requested_lane_index)") < lane_request_source.find("STAGE2_TIRE_SCREECH_SOUND") and lane_request_source.contains("var ram_hit_expected := (") and not lane_request_source.contains("stage2_police_phase == Stage2PolicePhase.HOLD_ENGAGEMENT") and lane_request_source.contains("var alongside_police_contact_expected := (") and lane_request_source.contains("requested_lane_index == stage2_police_lane_index") and lane_request_source.contains("if police_was_wrecked_before_shift or (not stage2_police_wrecked and not ram_hit_expected and not alongside_police_contact_expected):"), "Lane entry must be granted before movement; a successful swerve plays tire screech during the transition, while rejected requests use only the collision bump."): return
	var lane_entry_start := davy_script_text.find("func _stage2_can_truck_enter_lane(")
	var lane_entry_end := davy_script_text.find("\nfunc ", lane_entry_start + 8)
	var lane_entry_source := davy_script_text.substr(lane_entry_start, lane_entry_end - lane_entry_start)
	if not _check(lane_entry_source.contains("if stage2_police_lane_index != clampi(target_lane, 0, 2):") and lane_entry_source.contains("if _stage2_police_is_behind_truck():") and lane_entry_source.contains("if _stage2_police_has_fully_cleared_truck():") and lane_entry_source.contains("return false") and lane_entry_source.contains("[STAGE2_PASS_BLOCK]"), "Only the exact police lane is subject to arbitration; police behind yields, fully-cleared police permits entry, and an alongside police car blocks lane entry before visual clipping."): return
	var lane_sweep_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 40.0, 120.0, 30.0), Rect2(100.0, 40.0, 120.0, 30.0)))
	if not _check(not lane_sweep_probe, "A bottom-to-middle truck lane change must not be blocked by a police car remaining in the top lane."): return
	var target_lane_sweep_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0)))
	if not _check(target_lane_sweep_probe, "A truck entering the alongside police car's exact lane must still be collision-blocked."): return
	var pre_contact_buffer_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 159.0, 120.0, 30.0), Rect2(100.0, 159.0, 120.0, 30.0)))
	var outside_contact_buffer_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 154.0, 120.0, 30.0), Rect2(100.0, 154.0, 120.0, 30.0)))
	if not _check(pre_contact_buffer_probe and not outside_contact_buffer_probe, "The collision sweep must catch a 12px pre-contact chassis gap without extending the contact zone beyond its calibrated buffer."): return
	var upward_lane_entry_horizontal_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap_horizontally", Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 200.0, 120.0, 30.0)))
	var downward_lane_entry_horizontal_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap_horizontally", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0)))
	var separated_lane_entry_horizontal_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap_horizontally", Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(260.0, 200.0, 120.0, 30.0), Rect2(260.0, 200.0, 120.0, 30.0)))
	if not _check(upward_lane_entry_horizontal_probe and downward_lane_entry_horizontal_probe and not separated_lane_entry_horizontal_probe, "Both upward and downward entries into the police lane must detect synchronized horizontal contact even when pose-dependent vertical alpha bounds differ, without colliding when the vehicles are horizontally separated."): return
	var upward_pre_contact_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap", Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(100.0, 159.0, 120.0, 30.0), Rect2(100.0, 159.0, 120.0, 30.0)))
	var downward_pre_contact_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 159.0, 120.0, 30.0), Rect2(100.0, 159.0, 120.0, 30.0)))
	if not _check(upward_pre_contact_probe and downward_pre_contact_probe, "The 12px pre-contact collision buffer must behave identically for upward and downward truck swerves."): return
	var truck_footprint_start := davy_script_text.find("func _stage2_get_truck_vehicle_footprint() -> Rect2:")
	var truck_footprint_end := davy_script_text.find("\nfunc ", truck_footprint_start + 8)
	var truck_footprint_source := davy_script_text.substr(truck_footprint_start, truck_footprint_end - truck_footprint_start)
	var police_footprint_start := davy_script_text.find("func _stage2_get_police_vehicle_footprint() -> Rect2:")
	var police_footprint_end := davy_script_text.find("\nfunc ", police_footprint_start + 8)
	var police_footprint_source := davy_script_text.substr(police_footprint_start, police_footprint_end - police_footprint_start)
	var stable_pose_bounds := davy_script_text.contains("func _stage2_sprite_animation_canvas_bounds(") and davy_script_text.contains("combined_visible = combined_visible.merge(pose_bounds)") and davy_script_text.contains("stage2_animation_visible_bounds_cache.has(cache_key)") and truck_footprint_source.contains("stage2_truck_collision_textures") and truck_footprint_source.contains("_stage2_sprite_animation_canvas_bounds(stage2_truck_art, stage2_truck_collision_textures)") and police_footprint_source.contains("stage2_police_collision_textures") and police_footprint_source.contains("_stage2_sprite_animation_canvas_bounds(stage2_police_sprite, stage2_police_collision_textures)")
	var complete_wheel_footprints := davy_script_text.contains("func _stage2_merge_wheel_collision_bounds(vehicle_bounds: Rect2, wheel: Sprite2D) -> Rect2:") and truck_footprint_source.contains("_stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_truck_rear_wheel)") and truck_footprint_source.contains("_stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_truck_front_wheel)") and police_footprint_source.contains("_stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_police_rear_wheel)") and police_footprint_source.contains("_stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_police_front_wheel)") and davy_script_text.contains("_stage2_sprite_visible_canvas_bounds(wheel, visible_wheel_bounds)")
	if not _check(stable_pose_bounds and complete_wheel_footprints, "Both vehicle footprints must union all chassis poses with the actual transformed visible bounds of both independent wheel sprites."): return
	var wheel_probe := Sprite2D.new()
	wheel_probe.texture = load("res://images/wheel.png")
	wheel_probe.position = Vector2(420.0, 180.0)
	wheel_probe.scale = Vector2(1.25, 0.85)
	wheel_probe.rotation = 0.35
	game.add_child(wheel_probe)
	var chassis_probe := Rect2(0.0, 0.0, 100.0, 60.0)
	var wheel_union_probe: Rect2 = game.call("_stage2_merge_wheel_collision_bounds", chassis_probe, wheel_probe)
	var wheel_bounds_probe: Rect2 = game.call("_stage2_sprite_visible_canvas_bounds", wheel_probe, game.call("_stage2_texture_visible_bounds", wheel_probe.texture))
	var wheel_union_includes_transformed_wheel := wheel_union_probe.position.x <= wheel_bounds_probe.position.x and wheel_union_probe.position.y <= wheel_bounds_probe.position.y and wheel_union_probe.end.x >= wheel_bounds_probe.end.x and wheel_union_probe.end.y >= wheel_bounds_probe.end.y and wheel_union_probe.end.x > chassis_probe.end.x
	wheel_probe.queue_free()
	if not _check(wheel_union_includes_transformed_wheel, "Vehicle collision bounds must include a separate wheel sprite after its real position, nonuniform scale, and rotation are transformed into canvas space."): return
	var upward_depth_overlap := bool(game.call("_stage2_should_keep_truck_in_front_of_police", Rect2(100.0, 120.0, 120.0, 30.0), Rect2(110.0, 150.0, 120.0, 30.0), true))
	var upward_depth_separated := bool(game.call("_stage2_should_keep_truck_in_front_of_police", Rect2(100.0, 120.0, 120.0, 30.0), Rect2(230.0, 150.0, 120.0, 30.0), true))
	var downward_depth_overlap := bool(game.call("_stage2_should_keep_truck_in_front_of_police", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(110.0, 150.0, 120.0, 30.0), false))
	var truck_depth_clears_police_wheels := int(game.call("_stage2_truck_front_depth_index", 500)) == 502
	var depth_override_starts_immediately := davy_script_text.contains("stage2_truck_root.z_index = maxi(stage2_truck_root.z_index, _stage2_truck_front_depth_index(stage2_police_root.z_index))") and not davy_script_text.contains("if shift_progress < 0.25:")
	var recoil_depth_overlap := bool(game.call("_stage2_vehicle_footprints_overlap_horizontally", Rect2(100.0, 120.0, 120.0, 30.0), Rect2(110.0, 150.0, 120.0, 30.0)))
	var recoil_depth_separated := bool(game.call("_stage2_vehicle_footprints_overlap_horizontally", Rect2(100.0, 120.0, 120.0, 30.0), Rect2(230.0, 150.0, 120.0, 30.0)))
	var depth_helper_start := davy_script_text.find("func _stage2_preserve_truck_depth_order_during_upward_pass() -> void:")
	var depth_helper_end := davy_script_text.find("\nfunc ", depth_helper_start + 8)
	var depth_helper_source := davy_script_text.substr(depth_helper_start, depth_helper_end - depth_helper_start) if depth_helper_start >= 0 and depth_helper_end > depth_helper_start else ""
	var recoil_depth_path_enabled := depth_helper_source.contains("if stage2_truck_collision_recoil_active:") and depth_helper_source.contains("_stage2_apply_collision_recoil_depth_order(truck_bounds, police_bounds)") and davy_script_text.contains("func _stage2_apply_collision_recoil_depth_order(truck_bounds: Rect2, police_bounds: Rect2) -> void:") and davy_script_text.contains("_stage2_vehicle_footprints_overlap_horizontally(truck_bounds, police_bounds)") and depth_helper_source.find("if stage2_truck_collision_recoil_active:") < depth_helper_source.find("if not stage2_drive_lane_shift_active:")
	if not _check(upward_depth_overlap and not upward_depth_separated and not downward_depth_overlap and truck_depth_clears_police_wheels and depth_override_starts_immediately and recoil_depth_overlap and not recoil_depth_separated and recoil_depth_path_enabled, "The truck must remain above police chassis and wheels during an overlapping collision recoil, then release the override after horizontal separation; ordinary upward-pass and downward sorting rules must remain intact."): return
	var physics_depth_order := process_block.find("_stage2_guard_vehicle_overlap(previous_truck_footprint, previous_police_footprint)") < process_block.find("_stage2_enforce_police_lane_invariant()", process_block.find("_stage2_guard_vehicle_overlap(previous_truck_footprint, previous_police_footprint)")) and process_block.find("_stage2_enforce_police_lane_invariant()", process_block.find("_stage2_guard_vehicle_overlap(previous_truck_footprint, previous_police_footprint)")) < process_block.find("_stage2_preserve_truck_depth_order_during_upward_pass()")
	var debug_guard_logs := process_block.contains('_stage2_log_collision_guard_state("PRE_GUARD")') and process_block.contains('_stage2_log_collision_guard_state("POST_GUARD")') and process_block.contains("if OS.is_debug_build():") and davy_script_text.contains('print("[STAGE2_COLLISION] %s')
	var collision_guard_start := davy_script_text.find("func _stage2_guard_vehicle_overlap(")
	var collision_guard_end := davy_script_text.find("\nfunc ", collision_guard_start + 8)
	var collision_guard_source := davy_script_text.substr(collision_guard_start, collision_guard_end - collision_guard_start) if collision_guard_start >= 0 and collision_guard_end > collision_guard_start else ""
	var ram_swerve_start := davy_script_text.find("func _stage2_on_right_ram_swerve(")
	var ram_swerve_end := davy_script_text.find("\nfunc ", ram_swerve_start + 8)
	var ram_swerve_source := davy_script_text.substr(ram_swerve_start, ram_swerve_end - ram_swerve_start) if ram_swerve_start >= 0 and ram_swerve_end > ram_swerve_start else ""
	var symmetric_recoil_contact := davy_script_text.contains("if shift_target_lane == police_lane:") and collision_guard_source.contains("_stage2_vehicle_alpha_masks_overlap()") and davy_script_text.contains("func _stage2_sprite_alpha_masks_overlap(") and davy_script_text.contains("func _stage2_vehicle_alpha_masks_overlap()") and davy_script_text.contains("for truck_wheel in [stage2_truck_rear_wheel, stage2_truck_front_wheel]:") and davy_script_text.contains("for police_wheel in [stage2_police_rear_wheel, stage2_police_front_wheel]:") and collision_guard_source.contains("stage2_truck_collision_recoil_active = true") and not collision_guard_source.begins_with("func _stage2_guard_vehicle_overlap(previous_truck: Rect2, previous_police: Rect2) -> void:\n\tif stage2_police_wrecked or stage2_truck_ram_intent_active")
	var ram_uses_bumper_contact_window := not ram_swerve_source.contains("stage2_police_phase == Stage2PolicePhase.HOLD_ENGAGEMENT") and not ram_swerve_source.contains("_stage2_police_has_fully_cleared_truck()") and ram_swerve_source.contains("stage2_police_pass_completed") and ram_swerve_source.contains("not stage2_passing_lock") and ram_swerve_source.contains("[STAGE2_RAM_ARM]") and collision_guard_source.contains("stage2_truck_ram_intent_active") and collision_guard_source.contains("stage2_drive_lane_shift_active") and collision_guard_source.contains("_stage2_lane_index_for_offset(stage2_drive_lane_target) == clampi(stage2_police_lane_index, 0, 2)") and not collision_guard_source.contains("stage2_police_phase == Stage2PolicePhase.HOLD_ENGAGEMENT") and collision_guard_source.contains("_stage2_apply_ram_damage_if_aligned()") and collision_guard_source.contains("ram_chassis_overlap") and collision_guard_source.contains("if not ram_chassis_overlap:") and collision_guard_source.find("stage2_truck_collision_recoil_active") < collision_guard_source.find("stage2_truck_ram_intent_active")
	var ram_contact_alignment_start := davy_script_text.find("func _stage2_ram_contact_is_visually_aligned() -> bool:")
	var ram_contact_alignment_end := davy_script_text.find("\nfunc ", ram_contact_alignment_start + 8)
	var ram_contact_alignment_source := davy_script_text.substr(ram_contact_alignment_start, ram_contact_alignment_end - ram_contact_alignment_start) if ram_contact_alignment_start >= 0 and ram_contact_alignment_end > ram_contact_alignment_start else ""
	var ram_bumper_uses_visible_chassis_vertical_overlap := ram_contact_alignment_source.contains("minf(truck_visible_canvas.end.y, police_visible_canvas.end.y) - maxf(truck_visible_canvas.position.y, police_visible_canvas.position.y)") and not ram_contact_alignment_source.contains("minf(truck_edge_canvas.end.y, police_edge_canvas.end.y) - maxf(truck_edge_canvas.position.y, police_edge_canvas.position.y)") and ram_contact_alignment_source.contains("bumper_gap >= STAGE2_RAM_BUMPER_MIN_GAP") and ram_contact_alignment_source.contains("bumper_gap <= STAGE2_RAM_BUMPER_MAX_GAP") and ram_contact_alignment_source.contains("truck_xy=") and ram_contact_alignment_source.contains("police_xy=")

	var lane_entry_recoil_cases_pass := true
	for police_lane in [0, 2]:
		var start_lane := int(game.call("_stage2_lane_index_for_offset", game.call("_stage2_lane_offset_for_index", 1)))
		var target_lane := int(game.call("_stage2_lane_index_for_offset", game.call("_stage2_lane_offset_for_index", police_lane)))
		lane_entry_recoil_cases_pass = lane_entry_recoil_cases_pass and start_lane == 1 and target_lane == police_lane and symmetric_recoil_contact
	var saved_truck_root: Node2D = game.get("stage2_truck_root")
	var saved_police_root: Node2D = game.get("stage2_police_root")
	var saved_recoil_active: bool = bool(game.get("stage2_truck_collision_recoil_active"))
	var saved_depth_police_lane: int = int(game.get("stage2_police_lane_index"))
	var saved_police_wrecked: bool = bool(game.get("stage2_police_wrecked"))
	var depth_truck_root := Control.new()
	var depth_police_root := Node2D.new()
	game.add_child(depth_truck_root)
	game.add_child(depth_police_root)
	game.set("stage2_truck_root", depth_truck_root)
	game.set("stage2_police_root", depth_police_root)
	game.set("stage2_police_wrecked", false)
	game.set("stage2_truck_collision_recoil_active", true)
	var post_invariant_depth_order_pass := true
	for police_lane in [0, 2]:
		game.set("stage2_police_lane_index", police_lane)
		# Reproduce the ordinary depth values written by the final lane-invariant
		# pass, then apply the post-invariant arbitration to horizontally
		# overlapping footprints. Keep the measurements so a failure identifies
		# whether overlap detection, recoil state, or z-index promotion broke.
		depth_truck_root.z_index = 100
		depth_police_root.z_index = 200
		var depth_truck_bounds := Rect2(100.0, 100.0, 120.0, 30.0)
		var depth_police_bounds := Rect2(110.0, 150.0, 120.0, 30.0)
		var depth_horizontal_overlap := bool(game.call("_stage2_vehicle_footprints_overlap_horizontally", depth_truck_bounds, depth_police_bounds))
		game.call("_stage2_apply_collision_recoil_depth_order", depth_truck_bounds, depth_police_bounds)
		var recoil_still_active := bool(game.get("stage2_truck_collision_recoil_active"))
		var depth_delta := depth_truck_root.z_index - depth_police_root.z_index
		var lane_depth_pass := depth_horizontal_overlap and recoil_still_active and depth_delta >= 2
		if not _check(lane_depth_pass, "Lane 1-to-" + str(police_lane) + " post-invariant depth arbitration failed: horizontal_overlap=" + str(depth_horizontal_overlap) + " recoil_active=" + str(recoil_still_active) + " truck_z=" + str(depth_truck_root.z_index) + " police_z=" + str(depth_police_root.z_index) + " delta=" + str(depth_delta) + "."):
			return
		post_invariant_depth_order_pass = post_invariant_depth_order_pass and lane_depth_pass
	game.set("stage2_truck_root", saved_truck_root)
	game.set("stage2_police_root", saved_police_root)
	game.set("stage2_truck_collision_recoil_active", saved_recoil_active)
	game.set("stage2_police_lane_index", saved_depth_police_lane)
	game.set("stage2_police_wrecked", saved_police_wrecked)
	depth_truck_root.queue_free()
	depth_police_root.queue_free()
	if not _check(physics_depth_order, "Depth arbitration must run after the last police-lane invariant in _physics_process()."): return
	if not _check(debug_guard_logs, "Debug builds must emit both PRE_GUARD and POST_GUARD collision traces."): return
	if not _check(lane_entry_recoil_cases_pass and symmetric_recoil_contact, "Lane 1-to-2 and Lane 1-to-0 must use actual visible alpha-mask contact and the shared symmetric recoil path."): return
	if not _check(ram_uses_bumper_contact_window and ram_bumper_uses_visible_chassis_vertical_overlap, "An armed RAM may pass wheel-only approach overlap, but opaque chassis contact outside the real bumper-edge window must enter shared recoil; destruction requires vertically overlapping opaque bumper edges."): return
	if not _check(post_invariant_depth_order_pass, "The shared recoil-depth helper must keep the truck root at least two z_index steps above the police root during horizontal overlap for both outer lanes."): return
	var behind_lane_sweep_probe := bool(game.call("_stage2_swept_vehicle_footprints_overlap", Rect2(100.0, 200.0, 120.0, 30.0), Rect2(100.0, 120.0, 120.0, 30.0), Rect2(-80.0, 200.0, 120.0, 30.0), Rect2(-80.0, 200.0, 120.0, 30.0)))
	if not _check(not behind_lane_sweep_probe, "A police car behind the truck in its original lane must not create a false collision while the truck changes lanes."): return
	var saved_drive_lane: float = float(game.get("stage2_drive_lane"))
	var saved_shift_start: float = float(game.get("stage2_drive_lane_shift_start"))
	var saved_shift_target: float = float(game.get("stage2_drive_lane_target"))
	var saved_shift_active: bool = bool(game.get("stage2_drive_lane_shift_active"))
	var saved_police_lane: int = int(game.get("stage2_police_lane_index"))
	game.set("stage2_police_lane_index", 0)
	game.set("stage2_drive_lane", game.call("_stage2_lane_offset_for_index", 1))
	game.set("stage2_drive_lane_shift_active", false)
	var adjacent_lane_collision_allowed := bool(game.call("_stage2_vehicle_lanes_can_collide"))
	game.set("stage2_drive_lane_shift_start", game.call("_stage2_lane_offset_for_index", 1))
	game.set("stage2_drive_lane_target", game.call("_stage2_lane_offset_for_index", 0))
	game.set("stage2_drive_lane_shift_active", true)
	var entering_police_lane_collision_allowed := bool(game.call("_stage2_vehicle_lanes_can_collide"))
	game.set("stage2_drive_lane", saved_drive_lane)
	game.set("stage2_drive_lane_shift_start", saved_shift_start)
	game.set("stage2_drive_lane_target", saved_shift_target)
	game.set("stage2_drive_lane_shift_active", saved_shift_active)
	game.set("stage2_police_lane_index", saved_police_lane)
	if not _check(not adjacent_lane_collision_allowed and entering_police_lane_collision_allowed, "Driving straight in a lane beside the police must never trigger collision handling; an active transition into the police lane must remain collision-checked."): return
	var police_lane_invariant_start := davy_script_text.find("func _stage2_enforce_police_lane_invariant()")
	var police_lane_invariant_end := davy_script_text.find("func _update_stage2_police_root_position", police_lane_invariant_start)
	var police_lane_invariant_source := davy_script_text.substr(police_lane_invariant_start, police_lane_invariant_end - police_lane_invariant_start)
	if not _check(not police_lane_invariant_source.contains("if stage2_police_lane_index == player_lane:") and davy_script_text.contains("if stage2_police_wrecked or stage2_police_lane_swerve_active:") and davy_script_text.contains("func _stage2_guard_vehicle_overlap(previous_truck: Rect2, previous_police: Rect2)") and davy_script_text.contains("func _stage2_swept_vehicle_footprints_overlap(") and davy_script_text.contains("_stage2_swept_vehicle_footprints_overlap(previous_truck, current_truck, previous_police, current_police)") and not davy_script_text.contains("previous_truck.merge(current_truck)") and not davy_script_text.contains("previous_police.merge(current_police)") and davy_script_text.contains("_stage2_guard_vehicle_overlap(previous_truck_footprint, previous_police_footprint)") and davy_script_text.contains("func _stage2_vehicle_lanes_can_collide() -> bool:") and davy_script_text.contains("if not _stage2_vehicle_lanes_can_collide():") and davy_script_text.contains("return shift_start_lane == police_lane or shift_target_lane == police_lane") and davy_script_text.contains("if shift_progress > 0.0:") and not davy_script_text.contains("else 0.25") and davy_script_text.contains("_stage2_vehicle_alpha_masks_overlap()") and davy_script_text.contains("alongside_police_contact_expected") and davy_script_text.contains("func _stage2_swept_vehicle_footprints_overlap_horizontally(") and davy_script_text.contains("lane_entry_horizontal_contact = _stage2_vehicle_alpha_masks_overlap()") and davy_script_text.contains("not current_overlap and not swept_overlap and not lane_entry_horizontal_contact"), "Police yielding must pause its pass; adjacent-lane driving must avoid false contact, while an attempted entry into the police lane must visibly progress before collision and recoil handling."): return
	var bump_start := davy_script_text.find("func _stage2_start_truck_lane_bump()")
	var bump_end := davy_script_text.find("\nfunc ", bump_start + 8)
	var bump_source := davy_script_text.substr(bump_start, bump_end - bump_start)
	if not _check(davy_script_text.contains("var stage2_truck_collision_recoil_active := false") and davy_script_text.contains("stage2_drive_lane_shift_start = stage2_drive_lane") and davy_script_text.contains("stage2_drive_lane_target = safe_offset") and davy_script_text.contains("stage2_drive_lane_shift_active = true") and davy_script_text.contains("stage2_truck_collision_recoil_active = true") and davy_script_text.contains("if stage2_police_wrecked or stage2_truck_collision_recoil_active:") and davy_script_text.contains("if stage2_truck_collision_recoil_active:") and davy_script_text.contains("stage2_truck_collision_recoil_active = false") and davy_script_text.contains('STAGE2_CAR_COLLISION_SOUND, \"Stage2CarCollisionSFX\"') and davy_script_text.contains("stage2_police_hp = 1"), "A blocked lane entry must recoil smoothly from its actual contact position along the same eased lane path, suppress repeat collision triggers until the return completes, play one collision sound, and preserve one-hit police destruction."): return
	var ram_intent_start := davy_script_text.find("func _stage2_on_right_ram_swerve(")
	var ram_intent_end := davy_script_text.find("\nfunc ", ram_intent_start + 8)
	var ram_intent_source := davy_script_text.substr(ram_intent_start, ram_intent_end - ram_intent_start)
	var ram_intent_eligibility_valid := ram_intent_source.contains("stage2_police_pass_completed") and ram_intent_source.contains("not stage2_passing_lock") and ram_intent_source.contains("not stage2_police_lane_swerve_active") and ram_intent_source.contains("stage2_truck_ram_intent_active = (") and not ram_intent_source.contains("stage2_police_phase == Stage2PolicePhase.HOLD_ENGAGEMENT") and not ram_intent_source.contains("stage2_police_phase == Stage2PolicePhase.APPROACH_PASS")
	if not _check(ram_intent_eligibility_valid, "RAM damage intent must be gated by confirmed pass completion and a released passing lock, not by a specific police phase; approach/pass swerves must remain unarmed and eligible for normal collision/recoil."): return
	var completion_start := davy_script_text.find("func _complete_stage2_truck_lane_shift()")
	var completion_end := davy_script_text.find("\nfunc ", completion_start + 8)
	var completion_source := davy_script_text.substr(completion_start, completion_end - completion_start)
	var lane_complete_start := davy_script_text.find("func _stage2_on_lane_shift_complete()")
	var lane_complete_end := davy_script_text.find("\nfunc ", lane_complete_start + 8)
	var lane_complete_source := davy_script_text.substr(lane_complete_start, lane_complete_end - lane_complete_start)
	var ram_completion_is_ordered := completion_source.find("_on_stage2_truck_animation_finished()") < completion_source.find("_stage2_on_lane_shift_complete()") and lane_complete_source.find("_stage2_apply_ram_damage_if_aligned()") < lane_complete_source.find("stage2_truck_ram_intent_active = false")
	if not _check(ram_completion_is_ordered, "An armed RAM must receive a final aligned-contact check after the truck returns to its straight-driving pose and before the RAM intent is cleared at lane-shift completion."): return
	var ram_hit_start := davy_script_text.find("func _stage2_apply_ram_damage_if_aligned()")
	var ram_hit_end := davy_script_text.find("\nfunc ", ram_hit_start + 8)
	var ram_hit_source := davy_script_text.substr(ram_hit_start, ram_hit_end - ram_hit_start)
	var ram_hit_contact_start := davy_script_text.find("func _stage2_ram_contact_is_visually_aligned() -> bool:")
	var ram_hit_contact_end := davy_script_text.find("\nfunc ", ram_hit_contact_start + 8)
	var ram_hit_contact_source := davy_script_text.substr(ram_hit_contact_start, ram_hit_contact_end - ram_hit_contact_start)
	var ram_hit_geometry_and_eligibility_valid := ram_hit_source.contains("truck_lane != police_lane") and ram_hit_source.contains("_stage2_ram_contact_is_visually_aligned()") and not ram_hit_source.contains("visual_truck_lane") and ram_hit_contact_source.contains("bumper_gap >= STAGE2_RAM_BUMPER_MIN_GAP") and ram_hit_contact_source.contains("bumper_gap <= STAGE2_RAM_BUMPER_MAX_GAP") and ram_hit_contact_source.contains("bumper_vertical_overlap >= 3.0") and ram_hit_source.contains("if not stage2_police_pass_completed:") and ram_hit_source.contains("if stage2_passing_lock:")
	if not _check(ram_hit_geometry_and_eligibility_valid and not completion_source.contains("STAGE2_TIRE_SCREECH_SOUND") and ram_hit_source.contains('STAGE2_CAR_COLLISION_SOUND, "Stage2CarCollisionSFX"') and ram_hit_source.contains("stage2_drive_lane_target = return_lane_offset") and ram_hit_source.contains("stage2_truck_lane_index = clampi(_stage2_lane_index_for_offset(return_lane_offset), 0, 2)") and davy_script_text.contains('STAGE2_CAR_COLLISION_SOUND = load("res://images/car collision.mp3") as AudioStream') and davy_script_text.contains('"res://images/car collision.mp3"') and davy_script_text.contains("or STAGE2_CAR_COLLISION_SOUND == null"), "RAM must use logical lane equality plus opaque bumper-gap/vertical-overlap alignment, reject the removed rounded visual-lane gate, and remain gated by completed passing; preserve immediate tire screech timing and the collision MP3 Mission Two preload."): return
	if not _check(ResourceLoader.exists("res://images/car collision.mp3"), "The new car collision sound must be present in the Stage Two project resources."): return
	if not _check(davy_script_text.contains("var stage2_drive_speed := 260.0") and davy_script_text.contains("stage2_drive_speed = 260.0") and davy_script_text.contains("STAGE2_TRUCK_CHASSIS_UP_TEXTURE = load(\"res://images/Chassis up.png\")") and davy_script_text.contains("STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE = load(\"res://images/Chassis down.png\")") and davy_script_text.contains('"swerve_up": [STAGE2_TRUCK_CHASSIS_UP_TEXTURE]') and davy_script_text.contains('"swerve_down": [STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE]') and davy_script_text.contains("var wheel_texture: Texture2D = STAGE2_TRUCK_WHEEL_TEXTURE") and not davy_script_text.contains("wheel_texture = STAGE2_TRUCK_WHEEL_UP_TEXTURE") and not davy_script_text.contains("wheel_texture = STAGE2_TRUCK_WHEEL_DOWN_TEXTURE"), "Stage Two must use the authored up/down chassis poses with the same wheel.png artwork in every pose while retaining 260 px/s road speed."): return
	if not _check(davy_script_text.contains("stage2_truck_art.rotation = 0.0") and davy_script_text.contains("stage2_truck_art.offset = Vector2(0.0, frame_offset_y)") and davy_script_text.contains("stage2_truck_front_wheel.rotation = stage2_truck_front_wheel_spin") and davy_script_text.contains("stage2_truck_rear_wheel.rotation = stage2_truck_rear_wheel_spin") and not davy_script_text.contains("lane_swerve_weight") and davy_script_text.contains("Vector2(-357.0, 291.571984704)") and davy_script_text.contains("Vector2(416.16, 291.571984704)") and davy_script_text.contains("_stage2_wheel_scale_for_texture"), "Directional art must replace the added lean/suspension/pivot effects, while wheel scale and both exact axle pivots remain stable."): return
	if not _check(davy_script_text.contains("var stage2_drive_up_was_held := false") and davy_script_text.contains("var stage2_drive_down_was_held := false") and davy_script_text.contains("var stage2_police_light_elapsed := 0.0") and davy_script_text.contains("stage2_drive_up_was_held = false") and davy_script_text.contains("stage2_drive_down_was_held = false") and davy_script_text.contains("stage2_police_light_elapsed = 0.0"), "Stage Two steering hold and police-light timer state must be declared and reset cleanly without changing the three-lane controls."): return
	if not _check(davy_script_text.contains("const STAGE2_ROAD_TOP_RATIO := 0.823") and davy_script_text.contains("const STAGE2_ROAD_BOTTOM_RATIO := 0.9765") and davy_script_text.contains("const STAGE2_ROAD_EDGE_MARGIN := 6.0") and davy_script_text.contains("var road_top_y := viewport_height * STAGE2_ROAD_TOP_RATIO") and davy_script_text.contains("var road_bottom_y := viewport_height * STAGE2_ROAD_BOTTOM_RATIO") and davy_script_text.contains("var road_center_y := (road_top_y + road_bottom_y) * 0.5") and davy_script_text.contains("var upper_wheel_stop_y := road_top_y + STAGE2_ROAD_EDGE_MARGIN") and davy_script_text.contains("var lower_wheel_stop_y := road_bottom_y - STAGE2_ROAD_EDGE_MARGIN") and davy_script_text.contains("if stage2_current_mission == 2:") and davy_script_text.contains("upper_wheel_stop_y -= viewport_height * 0.05") and davy_script_text.contains("return Vector2(upper_wheel_stop_y - road_center_y, lower_wheel_stop_y - road_center_y)") and davy_script_text.contains("var lane_step := (bounds.y - bounds.x) * 0.5"), "Stage Two must retain the Build 1897 fixed road-edge boundaries with six-pixel insets and evenly spaced three-lane centres."): return
	var pipeline_one_atmosphere_start := davy_script_text.find("func _run_stage2_pipeline_one_preload()")
	var pipeline_one_atmosphere_end := davy_script_text.find("\nfunc ", pipeline_one_atmosphere_start + 8)
	var pipeline_one_atmosphere_block := davy_script_text.substr(pipeline_one_atmosphere_start, pipeline_one_atmosphere_end - pipeline_one_atmosphere_start)
	var pipeline_two_atmosphere_start := davy_script_text.find("func _start_stage2_mission_two_preload()")
	var pipeline_two_atmosphere_end := davy_script_text.find("\nfunc ", pipeline_two_atmosphere_start + 8)
	var pipeline_two_atmosphere_block := davy_script_text.substr(pipeline_two_atmosphere_start, pipeline_two_atmosphere_end - pipeline_two_atmosphere_start)
	var pipeline_three_atmosphere_start := davy_script_text.find("func _start_stage2_south_pelham_preload()")
	var pipeline_three_atmosphere_end := davy_script_text.find("\nfunc ", pipeline_three_atmosphere_start + 8)
	var pipeline_three_atmosphere_block := davy_script_text.substr(pipeline_three_atmosphere_start, pipeline_three_atmosphere_end - pipeline_three_atmosphere_start)
	var stage2_atmosphere_script := load("res://scripts/environmental_atmosphere.gd") as GDScript
	if not _check(stage2_atmosphere_script != null and stage2_atmosphere_script.source_code.contains("stage2_road_mode: bool = false") and stage2_atmosphere_script.source_code.contains("if not _stage2_road_mode:") and stage2_atmosphere_script.source_code.contains("func _build_stage2_horizon_details()") and not stage2_atmosphere_script.source_code.contains("Stage2BloodMoonAtmosphere") and stage2_atmosphere_script.source_code.contains("Stage2RoadsideSilhouette_"), "Stage Two must bypass the old broad fog banks so the road does not become a flat pale strip; Stage One fog remains unchanged."): return
	if not _check(stage2_atmosphere_script != null and stage2_atmosphere_script.source_code.contains("stage2_road_mode: bool = false") and stage2_atmosphere_script.source_code.contains("var fog_y_positions := [565.0, 585.0, 605.0] if _stage2_road_mode else [455.0, 475.0, 490.0]"), "Stage Two rolling fog banks must sit low enough to drift across the road surface while remaining behind the road actors."): return
	if not _check(davy_script_text.contains("func _setup_stage2_driving_atmosphere()") and davy_script_text.contains('var atmosphere_street := "NEWLEAF CRESCENT" if stage2_current_mission == 1 else ("SOUTH PELHAM ROAD" if stage2_current_mission == 3 else "WOODLAWN PARK")') and davy_script_text.contains("create_background_grade_material(0.72)") and davy_script_text.contains('horror_atmosphere.call("configure", panorama_width, atmosphere_street, true, viewport.x, viewport.y)') and davy_script_text.contains('horror_atmosphere.call("follow_camera", Vector2(stage2_drive_scroll, 0.0))') and not davy_script_text.contains("update_stage2_scroll") and davy_script_text.contains("STAGE2_VISUAL_EFFECTS.new()") and davy_script_text.contains('stage2_visual_effects.call("configure", panorama_width, viewport.y, viewport.x)') and davy_script_text.contains('stage2_visual_effects.call("update_scene_state", police_position, police_active, police_headlight_positions, wreck_positions, truck_position, truck_active, truck_headlight_positions, delta)') and davy_script_text.contains("STAGE2_POLICE_HEADLIGHT_UVS_BY_POSE") and davy_script_text.contains("STAGE2_TRUCK_HEADLIGHT_UVS_BY_POSE") and davy_script_text.contains('get(stage2_truck_animation_name, STAGE2_TRUCK_HEADLIGHT_UVS_BY_POSE["drive"])') and davy_script_text.contains('get(stage2_police_sprite.animation, STAGE2_POLICE_HEADLIGHT_UVS_BY_POSE["drive"])') and davy_script_text.contains("stage2_police_sprite.to_global(lamp_local)") and davy_script_text.contains("STAGE2_TRUCK_HEADLIGHT_UVS") and davy_script_text.contains("stage2_truck_art.to_global(lamp_local)") and pipeline_one_atmosphere_block.contains("_setup_stage2_driving_atmosphere()") and pipeline_two_atmosphere_block.contains("_setup_stage2_driving_atmosphere()") and pipeline_three_atmosphere_block.contains("_setup_stage2_driving_atmosphere()") and pipeline_one_atmosphere_block.contains("res://scripts/stage2_visual_effects.gd") and pipeline_two_atmosphere_block.contains("res://scripts/stage2_visual_effects.gd") and pipeline_three_atmosphere_block.contains("res://scripts/stage2_visual_effects.gd") and pipeline_one_atmosphere_block.contains("await stage2_visual_effects.call(\"prewarm_rendering\")") and pipeline_two_atmosphere_block.contains("await stage2_visual_effects.call(\"prewarm_rendering\")") and pipeline_three_atmosphere_block.contains("await stage2_visual_effects.call(\"prewarm_rendering\")"), "All three Stage Two pipelines must prebuild the stronger night grade and reusable cinematic effects before gameplay."): return
	var stage2_fx_script := load("res://scripts/stage2_visual_effects.gd") as GDScript
	if not _check(stage2_fx_script != null and not stage2_fx_script.source_code.contains("Stage2RoadMist_") and stage2_fx_script.source_code.contains("Stage2TruckHeadlightBeam_%d") and stage2_fx_script.source_code.contains("Stage2WreckSmokePool") and stage2_fx_script.source_code.contains("Stage2WreckRedResidualGlow") and stage2_fx_script.source_code.contains("1.0 - smoothstep(0.0, 0.95, uv.x)") and stage2_fx_script.source_code.contains("truck_headlight_positions[i]") and stage2_fx_script.source_code.contains("func prewarm_rendering()") and stage2_fx_script.source_code.contains("await RenderingServer.frame_post_draw"), "Stage Two effects must omit road mist and road sheen while retaining paired headlight beams, reusable wreck smoke and police-light interaction."): return
	var stage2_fx_probe := stage2_fx_script.new() as Node2D
	add_child(stage2_fx_probe)
	stage2_fx_probe.call("configure", 1600.0, 400.0, 960.0)
	var stage2_fx_lights := stage2_fx_probe.get_children().filter(func(node: Node) -> bool: return node is PointLight2D)
	var stage2_fx_smoke := stage2_fx_probe.get_children().filter(func(node: Node) -> bool: return node is CPUParticles2D)
	if not _check(stage2_fx_probe.get_node_or_null("Stage2RoadMist_Distant") == null and stage2_fx_probe.get_node_or_null("Stage2RoadMist_Foreground") == null and stage2_fx_probe.get_node_or_null("Stage2SubtleRoadReflections") == null and stage2_fx_probe.get_node_or_null("Stage2TruckHeadlightBeam_0") != null and stage2_fx_probe.get_node_or_null("Stage2TruckHeadlightBeam_1") != null and stage2_fx_lights.size() == 6 and stage2_fx_smoke.size() == 2, "Stage Two atmosphere must omit both mist layers and road sheen while retaining two headlight beams, six pooled lights, including residual wreck beacons, and two reusable wreck-smoke emitters."): return
	var viewport_coordinates_valid := is_equal_approx(float(stage2_fx_probe.get("_viewport_height")), 400.0) and is_equal_approx(float(stage2_fx_probe.get("_viewport_width")), 960.0)
	if not _check(viewport_coordinates_valid, "Stage Two reusable lighting and particles must retain the actual fixed-screen viewport dimensions, not panorama width or a forced 540px height."): return
	var test_wreck_positions: Array[Vector2] = [Vector2(650.0, 300.0)]
	var test_headlight_positions: Array[Vector2] = [Vector2(355.0, 308.0), Vector2(355.0, 320.0)]
	var test_police_headlight_positions: Array[Vector2] = [Vector2(680.0, 290.0), Vector2(680.0, 300.0)]
	stage2_fx_probe.call("update_scene_state", Vector2(700.0, 300.0), true, test_police_headlight_positions, test_wreck_positions, Vector2(220.0, 280.0), true, test_headlight_positions, 0.016)
	var smoke_probe := stage2_fx_probe.get_node_or_null("Stage2WreckSmokePool_0") as CPUParticles2D
	var headlight_probe := stage2_fx_probe.get_node_or_null("Stage2TruckHeadlightBeam_0") as Sprite2D
	var second_headlight_probe := stage2_fx_probe.get_node_or_null("Stage2TruckHeadlightBeam_1") as Sprite2D
	var police_headlight_probe := stage2_fx_probe.get_node_or_null("Stage2PoliceHeadlightBeam_0") as Sprite2D
	var second_police_headlight_probe := stage2_fx_probe.get_node_or_null("Stage2PoliceHeadlightBeam_1") as Sprite2D
	if not _check(smoke_probe != null and smoke_probe.emitting and smoke_probe.z_index > 300 and headlight_probe != null and second_headlight_probe != null and headlight_probe.visible and second_headlight_probe.visible and is_equal_approx(headlight_probe.position.x, 585.0) and is_equal_approx(second_headlight_probe.position.x, 585.0) and is_equal_approx(headlight_probe.position.y, 308.0) and is_equal_approx(second_headlight_probe.position.y, 320.0) and police_headlight_probe != null and second_police_headlight_probe != null and police_headlight_probe.visible and second_police_headlight_probe.visible and is_equal_approx(police_headlight_probe.position.x, 790.0) and is_equal_approx(second_police_headlight_probe.position.x, 790.0) and is_equal_approx(police_headlight_probe.position.y, 290.0) and is_equal_approx(second_police_headlight_probe.position.y, 300.0) and stage2_fx_probe.z_index == 0, "Truck and police cars must each render two separate forward headlight beams from their measured lamp coordinates."): return
	stage2_fx_probe.queue_free()
	var stage2_atmosphere_probe := stage2_atmosphere_script.new() as Node2D
	add_child(stage2_atmosphere_probe)
	stage2_atmosphere_probe.call("configure", 1600.0, "SOUTH PELHAM ROAD", true, 960.0, 540.0)
	var moon_probe := stage2_atmosphere_probe.get_node_or_null("Stage2BloodMoonAtmosphere")
	var silhouette_count := stage2_atmosphere_probe.get_children().filter(func(node: Node) -> bool: return node.name.begins_with("Stage2RoadsideSilhouette_")).size()
	if not _check(moon_probe == null and silhouette_count == 8 and stage2_atmosphere_probe.get_node_or_null("DriftingFogDepth_0") == null, "Stage Two must omit the blood moon and retain its distant roadside silhouettes without restoring the old flat fog banks."): return
	stage2_atmosphere_probe.queue_free()
	await get_tree().process_frame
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
	if not _check(davy_script_text.contains("var encounter_count := clampi(int(ceil(road_scroll_limit / 105.0)) + 4, 12, 24)"), "Missions One and Three must each add two clown encounters while preserving the full-road distribution."): return
	var center_lane_clown_offsets_pass := true
	var center_lane_clown_offsets: Array = []
	for clown_index in range(stage_two_clowns.size()):
		if clown_index % 6 in [2, 4]:
			var clown_encounter: Dictionary = stage_two_clowns[clown_index]
			center_lane_clown_offsets.append(float(clown_encounter.get("lane_offset", 999999.0)))
			center_lane_clown_offsets_pass = center_lane_clown_offsets_pass and is_equal_approx(float(clown_encounter.get("lane_offset", 999999.0)), float(game.call("_stage2_lane_offset_for_index", 1)))
	if not _check(davy_script_text.contains("var lane_offsets := [drive_lane_bounds.x, drive_lane_bounds.y, _stage2_lane_offset_for_index(1), drive_lane_bounds.x, _stage2_lane_offset_for_index(1), drive_lane_bounds.y]") and center_lane_clown_offsets.size() >= 2 and center_lane_clown_offsets_pass, "Stage Two center-lane clowns must use the exact same lane offset as the truck, including Mission Two’s asymmetric road boundaries."): return
	if not _check(ResourceLoader.exists("res://images/Truck chassis.png") and ResourceLoader.exists("res://images/Chassis up.png") and ResourceLoader.exists("res://images/Chassis down.png") and ResourceLoader.exists("res://images/wheel.png") and ResourceLoader.exists("res://images/Wheel up.png") and ResourceLoader.exists("res://images/Wheel down.png") and davy_script_text.contains("STAGE2_TRUCK_CHASSIS_UP_TEXTURE") and davy_script_text.contains("STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE") and davy_script_text.contains("STAGE2_TRUCK_WHEEL_UP_TEXTURE") and davy_script_text.contains("STAGE2_TRUCK_WHEEL_DOWN_TEXTURE"), "The Stage 2 truck rig must load the straight, upward, and downward chassis and wheel artwork."): return
	var truck_animation := game.get_node_or_null("Stage2TemporaryTruckLayer/TemporaryPickupTruck/Stage2TruckChassis") as Sprite2D
	var rear_axle := truck_animation.get_node_or_null("RearAxlePivot") as Marker2D if truck_animation != null else null
	var front_axle := truck_animation.get_node_or_null("FrontAxlePivot") as Marker2D if truck_animation != null else null
	var rear_wheel := rear_axle.get_node_or_null("RearWheel") as Sprite2D if rear_axle != null else null
	var front_wheel := front_axle.get_node_or_null("FrontWheel") as Sprite2D if front_axle != null else null
	var truck_depth_update_start := davy_script_text.find("func _stage2_update_truck_visual(delta: float) -> void:")
	var truck_depth_update_end := davy_script_text.find("\nfunc ", truck_depth_update_start + 8)
	var truck_depth_update_source := davy_script_text.substr(truck_depth_update_start, truck_depth_update_end - truck_depth_update_start)
	if not _check(truck_depth_update_source.contains("stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)") and davy_script_text.count("Vector2(112.0, 40.0)") == 25 and not davy_script_text.contains("Vector2(127.0, 40.0)"), "Stage Two truck depth sorting must follow its live wheel-contact Y during lane changes, and the police beacon effect must be horizontally centred over the mounted light bar."): return
	var truck_root_for_clown_depth := game.get("stage2_truck_root") as Control
	var truck_contact_y_for_clown_depth := truck_root_for_clown_depth.position.y + float(game.get("STAGE2_TRUCK_WHEEL_CONTACT_Y"))
	var clown_same_depth := int(game.call("_stage2_clown_depth_index", truck_contact_y_for_clown_depth))
	var clown_fractionally_in_front := int(game.call("_stage2_clown_depth_index", truck_contact_y_for_clown_depth + 0.25))
	var clown_behind := int(game.call("_stage2_clown_depth_index", truck_contact_y_for_clown_depth - 2.0))
	var clown_depth_helper_start := davy_script_text.find("func _stage2_clown_depth_index(ground_y: float) -> int:")
	var clown_depth_helper_end := davy_script_text.find("\nfunc ", clown_depth_helper_start + 8)
	var clown_depth_helper_source := davy_script_text.substr(clown_depth_helper_start, clown_depth_helper_end - clown_depth_helper_start)
	if not _check(clown_depth_helper_start > 0 and clown_depth_helper_source.contains("stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y") and clown_depth_helper_source.contains("clown_depth = truck_depth + 2") and davy_script_text.count("clown_visual.z_index = _stage2_clown_depth_index(") == 2 and clown_same_depth == roundi(truck_contact_y_for_clown_depth) and clown_fractionally_in_front > clown_same_depth + 1 and clown_behind < clown_same_depth, "Stage Two clown draw order must use foot-to-wheel-contact depth: equal-depth clowns remain behind the truck, nearer clowns render in front even across rounded-depth ties, and struck clowns retain the same rule."): return
	var clown_impact_test_position := Vector2(248.0, truck_contact_y_for_clown_depth + 12.0)
	game.call("_spawn_stage2_clown_impact_effect", clown_impact_test_position, clown_impact_test_position.y)
	var clown_impact_effect := stage_two_clown_layer.get_node_or_null("Stage2ClownImpactEffect") as Node2D
	var clown_impact_spray := clown_impact_effect.get_node_or_null("BloodSpray") as CPUParticles2D if clown_impact_effect != null else null
	var clown_impact_splat := clown_impact_effect.get_node_or_null("RoadBloodSplat") as Polygon2D if clown_impact_effect != null else null
	var clown_impact_update_start := davy_script_text.find("func _update_stage2_drive_clowns(")
	var clown_impact_update_end := davy_script_text.find("\nfunc ", clown_impact_update_start + 8)
	var clown_impact_update_source := davy_script_text.substr(clown_impact_update_start, clown_impact_update_end - clown_impact_update_start)
	if not _check(clown_impact_effect != null, "Stage Two clown impact effect factory must add its effect node to the prebuilt clown road layer."): return
	if not _check(clown_impact_spray != null and clown_impact_spray.one_shot and clown_impact_spray.amount == 16 and clown_impact_spray.lifetime <= 0.5, "Stage Two clown impact spray must be a compact one-shot 16-particle burst under half a second."): return
	if not _check(clown_impact_splat != null and clown_impact_splat.polygon.size() >= 12, "Stage Two clown impact must include the irregular road-level splat polygon."): return
	if not _check(clown_impact_update_source.contains("_spawn_stage2_clown_impact_effect(Vector2(screen_x, clown_ground_y), clown_ground_y)"), "Stage Two clown impact spawn must use the actual clown screen position and ground depth."): return
	if not _check(clown_impact_update_source.find("if same_lane and inside_bumper_span:") < clown_impact_update_source.find("_spawn_stage2_clown_impact_effect("), "Stage Two clown impact may only spawn after the same-lane bumper collision condition."): return
	if not _check(davy_script_text.contains("splat_tween.finished.connect(effect_root.queue_free)"), "Stage Two clown impact effect must self-clean after its road splat fades."): return
	if not _check(truck_animation != null and truck_animation.texture.resource_path == "res://images/Truck chassis.png" and truck_animation.hframes == 1 and truck_animation.vframes == 1 and truck_animation.frame == 0 and not truck_animation.region_enabled and truck_animation.z_index == 1 and truck_animation.z_as_relative, "The chassis must be a clean single-frame Sprite2D above same-depth enemies."): return
	if not _check(is_equal_approx(truck_animation.scale.y / truck_animation.scale.x, 1.0), "The truck chassis must retain its original undistorted proportions without changing its horizontal scale or z-index layering."): return
	if not _check(front_wheel != null and rear_wheel != null and front_wheel.texture.resource_path == "res://images/wheel.png" and rear_wheel.texture == front_wheel.texture and front_wheel.visible and rear_wheel.visible and front_wheel.z_index == 1 and rear_wheel.z_index == 1 and front_wheel.scale.x > 0.0 and rear_wheel.scale.x > 0.0, "Both modular wheels must use wheel.png, remain visible with positive independently fitted scales, and draw above the chassis."): return
	var drive_rear_offsets: Dictionary = game.get("stage2_truck_rear_axle_offsets")
	var drive_front_offsets: Dictionary = game.get("stage2_truck_front_axle_offsets")
	var drive_rear: Vector2 = drive_rear_offsets.get("drive", Vector2.INF)
	var drive_front: Vector2 = drive_front_offsets.get("drive", Vector2.INF)
	if not _check(drive_rear_offsets.size() == 3 and drive_front_offsets.size() == 3 and drive_rear.is_finite() and drive_front.is_finite() and rear_axle.get_parent() == truck_animation and front_axle.get_parent() == truck_animation and rear_axle.position.distance_to(drive_rear) < 0.01 and front_axle.position.distance_to(drive_front) < 0.01, "Both axle pivots must be attached directly to the chassis and initialized at the calibrated drive-pose positions immediately after creation."): return
	var calibration_overlay_absent := game.get_node_or_null("Stage2TruckCalibrationLayer") == null and rear_axle.get_node_or_null("RearAxleDebugMarker") == null and front_axle.get_node_or_null("FrontAxleDebugMarker") == null and not bool(game.get("STAGE2_TRUCK_CALIBRATION_DEBUG"))
	if not _check(calibration_overlay_absent, "The temporary Stage 2 truck calibration markers and upper-left debug readout must not appear in the shipped game."): return
	var prepare_truck_start := davy_script_text.find("func _prepare_stage2_driving_truck() -> void:")
	var rear_create_index := davy_script_text.find('stage2_truck_rear_axle.name = "RearAxlePivot"', prepare_truck_start)
	var front_create_index := davy_script_text.find('stage2_truck_front_axle.name = "FrontAxlePivot"', prepare_truck_start)
	var rear_wheel_attach_index := davy_script_text.find("stage2_truck_rear_axle.add_child(stage2_truck_rear_wheel)", prepare_truck_start)
	var front_wheel_attach_index := davy_script_text.find("stage2_truck_front_axle.add_child(stage2_truck_front_wheel)", prepare_truck_start)
	var drive_init_index := davy_script_text.find('_stage2_set_truck_animation("drive")', prepare_truck_start)
	var lock_init_index := davy_script_text.find("_stage2_lock_truck_wheel_visuals()", prepare_truck_start)
	if not _check(rear_create_index < drive_init_index and front_create_index < drive_init_index and rear_wheel_attach_index < drive_init_index and front_wheel_attach_index < drive_init_index and drive_init_index < lock_init_index, "Both axle pivots and both wheel children must exist before drive-pose initialization and wheel locking."): return
	var measured_wheel_bounds: Rect2 = game.call("_stage2_texture_visible_bounds", front_wheel.texture)
	var expected_midpoint_scale: float = game.call("_stage2_wheel_scale_for_texture", front_wheel.texture)
	var normalized_wheel_diameter := maxf(measured_wheel_bounds.size.x, measured_wheel_bounds.size.y) * front_wheel.scale.x
	var front_bounds: Rect2 = game.call("_stage2_texture_visible_bounds", front_wheel.texture)
	var rear_bounds: Rect2 = game.call("_stage2_texture_visible_bounds", rear_wheel.texture)
	var alpha_centers_aligned := front_wheel.offset.is_equal_approx(-front_bounds.get_center()) and rear_wheel.offset.is_equal_approx(-rear_bounds.get_center())
	if not _check(front_wheel.scale.x > 0.0 and rear_wheel.scale.x > 0.0 and is_equal_approx(front_wheel.scale.x, rear_wheel.scale.x) and is_equal_approx(front_wheel.scale.x, expected_midpoint_scale) and absf(normalized_wheel_diameter - 202.4045) <= 0.1 and alpha_centers_aligned, "Both wheel textures must normalize to a 202.4 px visible diameter and align their visible alpha centers on the axle pivots."): return
	var tire_scale_preserved := davy_script_text.contains("wheel.scale = Vector2.ONE * wheel_scale") and davy_script_text.contains("wheel_scale := _stage2_wheel_scale_for_texture(wheel_texture)") and davy_script_text.contains("wheel.position = Vector2.ZERO") and not davy_script_text.contains("directional_squash")
	var alpha_run_detector_removed := not davy_script_text.contains("func _stage2_measure_chassis_wheel_well_centers(") and not davy_script_text.contains("wells.get(\"rear\"") and not davy_script_text.contains("wells.get(\"front\"")
	var visual_update_start := davy_script_text.find("func _stage2_update_truck_visual(delta: float) -> void:")
	var visual_update_end := davy_script_text.find("\nfunc ", visual_update_start + 8)
	var visual_update_source := davy_script_text.substr(visual_update_start, visual_update_end - visual_update_start)
	var spin_formula_preserved := davy_script_text.contains("var wheel_bounds := _stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)") and visual_update_source.count("_stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)") == 1 and visual_update_source.contains("maxf(wheel_bounds.size.x, wheel_bounds.size.y)") and davy_script_text.contains("stage2_truck_front_wheel_spin = fposmod(stage2_truck_front_wheel_spin + (local_road_speed * delta) / front_radius, TAU)") and davy_script_text.contains("stage2_truck_rear_wheel_spin = fposmod(stage2_truck_rear_wheel_spin + (local_road_speed * delta) / rear_radius, TAU)") and davy_script_text.contains("wheel.offset = alpha_center_offset") and davy_script_text.contains("wheel.rotation = stage2_truck_front_wheel_spin if wheel == stage2_truck_front_wheel else stage2_truck_rear_wheel_spin") and davy_script_text.contains("var wheel_texture: Texture2D = STAGE2_TRUCK_WHEEL_TEXTURE") and not davy_script_text.contains("wheel_texture = STAGE2_TRUCK_WHEEL_UP_TEXTURE") and not davy_script_text.contains("wheel_texture = STAGE2_TRUCK_WHEEL_DOWN_TEXTURE")
	var apply_frame_start := davy_script_text.find("func _stage2_apply_truck_animation_frame() -> void:")
	var apply_frame_end := davy_script_text.find("\nfunc ", apply_frame_start + 8)
	var apply_frame_source := davy_script_text.substr(apply_frame_start, apply_frame_end - apply_frame_start)
	var animation_setter_start := davy_script_text.find("func _stage2_set_truck_animation(")
	var animation_setter_end := davy_script_text.find("\nfunc ", animation_setter_start + 8)
	var animation_setter_source := davy_script_text.substr(animation_setter_start, animation_setter_end - animation_setter_start)
	var wheel_art_is_pose_independent := not animation_setter_source.contains("animation_changed") and not animation_setter_source.contains("_stage2_lock_truck_wheel_visuals()")
	var wheel_lock_not_reapplied_per_frame := not visual_update_source.contains("_stage2_lock_truck_wheel_visuals()") and not apply_frame_source.contains("_stage2_lock_truck_wheel_visuals()")
	if not _check(spin_formula_preserved and tire_scale_preserved and alpha_run_detector_removed and wheel_art_is_pose_independent and wheel_lock_not_reapplied_per_frame, "The truck must retain the Build 2085 single-wheel-art continuous-spin implementation without pose-change wheel swapping or per-frame relocking."): return
	var rear_offsets: Dictionary = game.get("stage2_truck_rear_axle_offsets")
	var front_offsets: Dictionary = game.get("stage2_truck_front_axle_offsets")
	var exact_axle_calibration := (rear_offsets["drive"] as Vector2).is_equal_approx(Vector2(-357.0, 291.571984704)) and (front_offsets["drive"] as Vector2).is_equal_approx(Vector2(416.16, 291.571984704)) and (rear_offsets["swerve_up"] as Vector2).is_equal_approx(Vector2(-291.2, 312.8)) and (front_offsets["swerve_up"] as Vector2).is_equal_approx(Vector2(475.3686, 261.12)) and (rear_offsets["swerve_down"] as Vector2).is_equal_approx(Vector2(-396.312, 283.30848)) and (front_offsets["swerve_down"] as Vector2).is_equal_approx(Vector2(312.032, 308.085))
	if not _check(exact_axle_calibration, "Drive, swerve_up, and swerve_down must match the exact calibrated front/rear axle dictionaries."): return
	var texture_and_axles_swap_together := davy_script_text.contains("stage2_truck_rear_axle.position = rear_target") and davy_script_text.contains("stage2_truck_front_axle.position = front_target") and not davy_script_text.contains(".lerp(rear_target, pose_progress)") and not davy_script_text.contains(".lerp(front_target, pose_progress)")
	if not _check(texture_and_axles_swap_together, "Axle pivots must snap to the exact active chassis texture's arch centers; interpolating from drive under a swapped swerve texture is forbidden."): return
	for state in ["swerve_up", "swerve_down"]:
		game.set("stage2_truck_animation_name", state)
		game.set("stage2_drive_lane_shift_active", true)
		for progress_input in [-0.5, 0.0, 1.0, 1.5]:
			game.set("stage2_drive_lane_shift_elapsed", 0.38 * progress_input)
			game.call("_stage2_apply_truck_animation_frame")
			var clamped_progress := clampf(progress_input, 0.0, 1.0)
			var expected_front_pivot: Vector2 = front_offsets[state]
			var pose_alignment_is_exact := rear_axle.position.distance_to(rear_offsets[state] as Vector2) < 0.01 and front_axle.position.distance_to(expected_front_pivot) < 0.01
			if not _check(pose_alignment_is_exact and clamped_progress >= 0.0 and clamped_progress <= 1.0, state + " wheels must remain on the active texture's exact arch centers throughout the lane-shift progress range."): return
	var minimum_wheel_base_separation := 600.0
	var lower_arch_band_min_y := 250.0
	var lower_arch_band_max_y := 330.0
	for swerve_state in ["swerve_up", "swerve_down"]:
		var swerve_rear: Vector2 = rear_offsets.get(swerve_state, Vector2.INF)
		var swerve_front: Vector2 = front_offsets.get(swerve_state, Vector2.INF)
		var bounded_swerve_offsets := swerve_rear.is_finite() and swerve_front.is_finite() and swerve_rear.x < swerve_front.x and swerve_front.x - swerve_rear.x >= minimum_wheel_base_separation and swerve_rear.y >= lower_arch_band_min_y and swerve_rear.y <= lower_arch_band_max_y and swerve_front.y >= lower_arch_band_min_y and swerve_front.y <= lower_arch_band_max_y
		if not _check(bounded_swerve_offsets, swerve_state + " axle offsets must remain in the arch band and preserve rear-before-front ordering."): return
	for state in ["drive", "swerve_up", "swerve_down"]:
		game.set("stage2_drive_lane_shift_active", false)
		game.call("_stage2_set_truck_animation", state)
		game.call("_stage2_apply_truck_animation_frame")
		var expected_chassis: Texture2D
		var expected_wheel: Texture2D = game.get("STAGE2_TRUCK_WHEEL_TEXTURE")
		match state:
			"drive":
				expected_chassis = game.get("STAGE2_TRUCK_CHASSIS_TEXTURE")
			"swerve_up":
				expected_chassis = game.get("STAGE2_TRUCK_CHASSIS_UP_TEXTURE")
			"swerve_down":
				expected_chassis = game.get("STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE")
		var expected_wheel_scale: float = game.call("_stage2_wheel_scale_for_texture", expected_wheel)
		var expected_alpha_bounds: Rect2 = game.call("_stage2_texture_visible_bounds", expected_wheel)
		var expected_alpha_offset := -expected_alpha_bounds.get_center()
		var both_alpha_centers_pivoted := front_wheel.centered and rear_wheel.centered and front_wheel.offset.is_equal_approx(expected_alpha_offset) and rear_wheel.offset.is_equal_approx(expected_alpha_offset)
		if not _check(truck_animation.texture == expected_chassis and front_wheel.texture == expected_wheel and rear_wheel.texture == expected_wheel and truck_animation.hframes == 1 and truck_animation.vframes == 1 and truck_animation.frame == 0 and front_wheel.visible and rear_wheel.visible and is_equal_approx(front_wheel.scale.x, expected_wheel_scale) and is_equal_approx(rear_wheel.scale.x, expected_wheel_scale) and is_equal_approx(front_wheel.scale.y, front_wheel.scale.x) and is_equal_approx(rear_wheel.scale.y, rear_wheel.scale.x) and front_wheel.position.is_zero_approx() and rear_wheel.position.is_zero_approx() and both_alpha_centers_pivoted, "Each chassis pose must retain the same centered wheel.png artwork, normalized scale, and alpha-bounds center aligned on both active axle pivots."): return
		var rear_offset: Vector2 = rear_offsets.get(state, Vector2.INF)
		var front_offset: Vector2 = front_offsets.get(state, Vector2.INF)
		var expected_front_pose_pivot := front_offset
		var axle_positions_valid: bool = rear_offset.is_finite() and expected_front_pose_pivot.is_finite() and rear_offset.x < expected_front_pose_pivot.x and expected_front_pose_pivot.x - rear_offset.x >= minimum_wheel_base_separation and rear_offset.y >= lower_arch_band_min_y and rear_offset.y <= lower_arch_band_max_y and expected_front_pose_pivot.y >= lower_arch_band_min_y and expected_front_pose_pivot.y <= lower_arch_band_max_y and (state != "swerve_up" or absf(expected_front_pose_pivot.y - 261.12) <= 0.01) and (state != "swerve_down" or (absf(rear_offset.y - 283.30848) <= 0.01 and absf(expected_front_pose_pivot.y - 308.085) <= 0.01))
		var rear_pivot_error := rear_axle.position.distance_to(rear_offset)
		var front_pivot_error := front_axle.position.distance_to(expected_front_pose_pivot)
		var axle_validation_message: String = "The " + state + " pose axle validation failed. valid=" + str(axle_positions_valid) + " rear=" + str(rear_axle.position) + " expected_rear=" + str(rear_offset) + " front=" + str(front_axle.position) + " expected_front=" + str(expected_front_pose_pivot) + " rear_error=" + str(rear_pivot_error) + " front_error=" + str(front_pivot_error) + " separation=" + str(expected_front_pose_pivot.x - rear_offset.x) + " wheel_diameter=" + str(maxf(maxf(expected_alpha_bounds.size.x, expected_alpha_bounds.size.y) * expected_wheel_scale, 1.0))
		if not _check(axle_positions_valid and rear_pivot_error < 0.01 and front_pivot_error < 0.01, axle_validation_message): return
		game.set("stage2_truck_front_wheel_spin", 0.0)
		game.set("stage2_truck_rear_wheel_spin", 0.0)
		game.call("_stage2_update_truck_visual", 1.0)
		var drive_speed := absf(float(game.call("_get_stage2_drive_speed_for_frame", 1.0))) / maxf(float(game.get("stage2_truck_drive_scale")), 0.001)
		var wheel_bounds: Rect2 = game.call("_stage2_texture_visible_bounds", expected_wheel)
		var visible_diameter := maxf(wheel_bounds.size.x, wheel_bounds.size.y)
		var expected_radius := maxf(visible_diameter * expected_wheel_scale * 0.5, 1.0)
		var expected_front_rotation := fposmod((drive_speed * 1.0) / expected_radius, TAU)
		var expected_rear_rotation := fposmod((drive_speed * 1.0) / expected_radius, TAU)
		if not _check(is_equal_approx(front_wheel.rotation, expected_front_rotation) and is_equal_approx(rear_wheel.rotation, expected_rear_rotation) and front_wheel.rotation > 0.0 and rear_wheel.rotation > 0.0, "The same wheel.png artwork must keep advancing by positive speed*delta/radius during " + state + "."): return
		if state != "drive":
			for progress in [0.25, 0.5, 0.75]:
				game.set("stage2_drive_lane_shift_active", true)
				game.set("stage2_drive_lane_shift_elapsed", 0.38 * progress)
				game.call("_stage2_apply_truck_animation_frame")
				var previous_front_rotation: float = front_wheel.rotation
				var previous_rear_rotation: float = rear_wheel.rotation
				game.call("_stage2_update_truck_visual", 0.016)
				var spin_delta_speed := absf(float(game.call("_get_stage2_drive_speed_for_frame", 0.016))) / maxf(float(game.get("stage2_truck_drive_scale")), 0.001)
				var spin_bounds: Rect2 = game.call("_stage2_texture_visible_bounds", front_wheel.texture)
				var spin_radius := maxf(maxf(spin_bounds.size.x, spin_bounds.size.y) * front_wheel.scale.x * 0.5, 1.0)
				var expected_front_after_step := fposmod(previous_front_rotation + (spin_delta_speed * 0.016) / spin_radius, TAU)
				var rear_spin_bounds: Rect2 = game.call("_stage2_texture_visible_bounds", rear_wheel.texture)
				var rear_spin_radius := maxf(maxf(rear_spin_bounds.size.x, rear_spin_bounds.size.y) * rear_wheel.scale.x * 0.5, 1.0)
				var expected_rear_after_step := fposmod(previous_rear_rotation + (spin_delta_speed * 0.016) / rear_spin_radius, TAU)
				var same_wheel_art_continues_spinning: bool = front_wheel.texture == expected_wheel and rear_wheel.texture == expected_wheel and is_equal_approx(front_wheel.scale.x, front_wheel.scale.y) and is_equal_approx(rear_wheel.scale.x, rear_wheel.scale.y) and is_equal_approx(front_wheel.rotation, expected_front_after_step) and is_equal_approx(rear_wheel.rotation, expected_rear_after_step)
				if not _check(same_wheel_art_continues_spinning, "The same wheel.png artwork must remain visible and keep rolling during " + state + " at t=" + str(progress) + "."): return
				var actual_rear: Vector2 = rear_axle.position
				var actual_front: Vector2 = front_axle.position
				var expected_transition_front := front_offset
				var pose_arch_alignment := actual_rear.distance_to(rear_offset) < 0.01 and actual_front.distance_to(expected_transition_front) < 0.01 and actual_rear.x < actual_front.x and actual_front.x - actual_rear.x >= minimum_wheel_base_separation
				if not _check(pose_arch_alignment, "The " + state + " wheels must remain centered on their active chassis arches at mid-transition t=" + str(progress) + "."): return
			game.set("stage2_drive_lane_shift_active", false)
			game.call("_stage2_apply_truck_animation_frame")
			game.set("stage2_drive_lane_shift_active", true)
			game.set("stage2_drive_lane_shift_elapsed", 0.19)
			game.call("_stage2_update_truck_visual", 0.016)
			var midpoint_front_rotation := front_wheel.rotation
			var midpoint_rear_rotation := rear_wheel.rotation
			if not _check(front_wheel.texture == expected_wheel and rear_wheel.texture == expected_wheel and midpoint_front_rotation > 0.0 and midpoint_rear_rotation > 0.0, "The same wheel.png artwork must remain visible and continue rotating at the midpoint of an active " + state + " lane shift."): return
			game.set("stage2_drive_lane_shift_active", false)
	# The general gameplay smoke test runs outside Mission Two, so the live police
	# encounter is intentionally not spawned. Force the asynchronous preload globals
	# empty to deterministically exercise the factory's self-loading fallback.
	var main_script_text := FileAccess.get_file_as_string("res://scripts/main.gd")
	# Rear-approach arbitration regression: the cruiser yields into the
	# nearest lane other than the lane the truck is entering. In particular,
	# a bottom-lane cruiser yields into middle (not all the way to top).
	var yield_helper_start := main_script_text.find("func _stage2_begin_police_yield(truck_target_lane: int, truck_current_lane: int) -> bool:")
	var yield_helper_end := main_script_text.find("\nfunc ", yield_helper_start + 8)
	var yield_helper_source := main_script_text.substr(yield_helper_start, yield_helper_end - yield_helper_start)
	var can_enter_start := main_script_text.find("func _stage2_can_truck_enter_lane(target_lane: int, current_lane: int) -> bool:")
	var can_enter_end := main_script_text.find("\nfunc ", can_enter_start + 8)
	var can_enter_source := main_script_text.substr(can_enter_start, can_enter_end - can_enter_start)
	var rear_yield_arbitration_valid := yield_helper_start >= 0 and yield_helper_source.contains("lane_distance := absi(candidate_lane - clampi(stage2_police_lane_index, 0, 2))") and yield_helper_source.contains("candidate_lane == target_lane") and yield_helper_source.contains("stage2_police_lane_index = safe_lane") and can_enter_source.contains("_stage2_begin_police_yield(target_lane, current_lane)")
	if not _check(rear_yield_arbitration_valid, "Police yield selection must choose the nearest lane outside the truck's target lane."):
		return
	var saved_rear_yield_police_root: Node2D = game.get("stage2_police_root") as Node2D
	var saved_police_sprite: AnimatedSprite2D = game.get("stage2_police_sprite") as AnimatedSprite2D
	var saved_rear_yield_police_lane := int(game.get("stage2_police_lane_index"))
	var saved_swerve_active := bool(game.get("stage2_police_lane_swerve_active"))
	var yield_test_root := Node2D.new()
	game.add_child(yield_test_root)
	game.set("stage2_police_root", yield_test_root)
	game.set("stage2_police_sprite", null)
	var yield_lanes: Array[float] = game.call("_stage2_lane_y_positions")
	var yield_cases := [
		{"police": 2, "target": 2, "current": 1, "expected": 1},
		{"police": 0, "target": 0, "current": 1, "expected": 1},
		{"police": 1, "target": 1, "current": 0, "expected": 2},
		{"police": 1, "target": 1, "current": 2, "expected": 0}
	]
	var all_yield_cases_valid := true
	for yield_case in yield_cases:
		game.set("stage2_police_lane_index", int(yield_case["police"]))
		game.set("stage2_police_lane_swerve_active", false)
		var yield_started: bool = game.call("_stage2_begin_police_yield", int(yield_case["target"]), int(yield_case["current"]))
		var expected_lane := int(yield_case["expected"])
		if not yield_started or int(game.get("stage2_police_lane_index")) != expected_lane or not is_equal_approx(float(game.get("stage2_police_lane_swerve_target_y")), yield_lanes[expected_lane]):
			all_yield_cases_valid = false
			break
	if not _check(all_yield_cases_valid, "Police yields must select the nearest non-target lane in all four edge/centre lane configurations, including bottom-to-middle."):
		return
	yield_test_root.queue_free()
	game.set("stage2_police_root", saved_rear_yield_police_root)
	game.set("stage2_police_sprite", saved_police_sprite)
	game.set("stage2_police_lane_index", saved_rear_yield_police_lane)
	game.set("stage2_police_lane_swerve_active", saved_swerve_active)
	var stage2_controls_start := main_script_text.find("func _prepare_stage2_driving_scene(")
	var stage2_controls_end := main_script_text.find("\nfunc ", stage2_controls_start + 8)
	var stage2_controls_source := main_script_text.substr(stage2_controls_start, stage2_controls_end - stage2_controls_start)
	var stage2_touch_controls_valid := stage2_controls_source.count("_add_stage2_drive_touch_button(") == 2 and stage2_controls_source.contains('_add_stage2_drive_touch_button("RAM ▲", Vector2(-166, -150), "ram_up", Vector2(82, 58), 17)') and stage2_controls_source.contains('_add_stage2_drive_touch_button("RAM ▼", Vector2(-166, -76), "ram_down", Vector2(82, 58), 17)') and not stage2_controls_source.contains('"move_up"') and not stage2_controls_source.contains('"move_down"')
	if not _check(stage2_touch_controls_valid, "Stage 2 must expose only the two restored right-side RAM/swerve touch controls at their original positions; left-side UP/DOWN touch controls must be absent."): return
	game.set("STAGE2_POLICE_CHASSIS_TEXTURE", null)
	game.set("STAGE2_POLICE_CHASSIS_UP_TEXTURE", null)
	game.set("STAGE2_POLICE_CHASSIS_DOWN_TEXTURE", null)
	var police_assets: Dictionary = game.call("_make_stage2_police_sprite_frames")
	var police_frames: SpriteFrames = police_assets.get("frames") as SpriteFrames
	var police_rear_offsets: Dictionary = game.get("stage2_police_rear_axle_offsets")
	var police_front_offsets: Dictionary = game.get("stage2_police_front_axle_offsets")
	var police_textures_loaded := police_frames != null and police_frames.has_animation("drive") and police_frames.has_animation("swerve_up") and police_frames.has_animation("swerve_down") and police_frames.get_frame_texture("drive", 0) != null and police_frames.get_frame_texture("swerve_up", 0) != null and police_frames.get_frame_texture("swerve_down", 0) != null and police_frames.get_frame_texture("drive", 0).resource_path == "res://images/Clown chassis.png" and police_frames.get_frame_texture("swerve_up", 0).resource_path == "res://images/Clown chassis up.png" and police_frames.get_frame_texture("swerve_down", 0).resource_path == "res://images/Clown chassis down.png"
	var police_fallback_is_guarded := main_script_text.contains('if STAGE2_POLICE_CHASSIS_TEXTURE == null:') and main_script_text.contains('STAGE2_POLICE_CHASSIS_TEXTURE = load("res://images/Clown chassis.png") as Texture2D') and main_script_text.contains('if STAGE2_POLICE_CHASSIS_UP_TEXTURE == null:') and main_script_text.contains('STAGE2_POLICE_CHASSIS_UP_TEXTURE = load("res://images/Clown chassis up.png") as Texture2D') and main_script_text.contains('if STAGE2_POLICE_CHASSIS_DOWN_TEXTURE == null:') and main_script_text.contains('STAGE2_POLICE_CHASSIS_DOWN_TEXTURE = load("res://images/Clown chassis down.png") as Texture2D')
	if not _check(police_textures_loaded and police_fallback_is_guarded, "Police SpriteFrames factory must load all three chassis assets itself when asynchronous preload globals are empty."): return
	var truck_rear_offsets: Dictionary = game.get("stage2_truck_rear_axle_offsets")
	var truck_front_offsets: Dictionary = game.get("stage2_truck_front_axle_offsets")
	if not _check(police_rear_offsets == truck_rear_offsets and police_front_offsets == truck_front_offsets, "Police chassis pose calibration must initially reuse the truck's exact three-pose axle coordinates."): return
	var police_wheel_rig_source_valid := main_script_text.contains('stage2_police_rear_wheel.name = "RearWheel"') and main_script_text.contains('stage2_police_front_wheel.name = "FrontWheel"') and main_script_text.contains('stage2_police_rear_wheel.texture = STAGE2_TRUCK_WHEEL_TEXTURE') and main_script_text.contains('stage2_police_front_wheel.texture = STAGE2_TRUCK_WHEEL_TEXTURE') and main_script_text.contains('stage2_police_rear_axle.add_child(stage2_police_rear_wheel)') and main_script_text.contains('stage2_police_front_axle.add_child(stage2_police_front_wheel)') and main_script_text.contains('stage2_police_rear_wheel.z_index = 1') and main_script_text.contains('stage2_police_front_wheel.z_index = 1') and main_script_text.contains('_stage2_update_police_wheel_spin(delta)') and main_script_text.contains('stage2_police_chassis_scale = (224.0 / chassis_width) * 1.34') and main_script_text.contains('stage2_police_wheel_scale = _stage2_wheel_scale_for_texture(STAGE2_TRUCK_WHEEL_TEXTURE) * 0.96') and main_script_text.contains('stage2_police_sprite.scale = Vector2.ONE * stage2_police_chassis_scale') 
	var police_pose_offsets_valid := main_script_text.contains('rear_offset.x += wheel_diameter_local * 0.02') and main_script_text.contains('front_offset.x += wheel_diameter_local * 0.40') and main_script_text.contains('rear_offset += Vector2(wheel_diameter_local * 0.05, -wheel_diameter_local * 0.10)') and main_script_text.contains('front_offset.x -= wheel_diameter_local * 0.02') and main_script_text.contains('rear_offset.x -= wheel_diameter_local * 0.20') and main_script_text.contains('front_offset += Vector2(-wheel_diameter_local * 0.20, wheel_diameter_local * 0.10)') and main_script_text.contains('rear_offset.x += wheel_diameter_local * 0.02') and main_script_text.contains('front_offset += Vector2(-wheel_diameter_local * 0.05, -wheel_diameter_local * 0.02)') and not main_script_text.contains('front_offset.x -= wheel_diameter_local * 0.40') and not main_script_text.contains('rear_offset.x -= wheel_diameter_local * 0.40') and not main_script_text.contains('front_offset += Vector2(-wheel_diameter_local * 0.30, wheel_diameter_local * 0.10)')
	if not _check(police_wheel_rig_source_valid and police_pose_offsets_valid, "Police wheel rig must preserve its chassis-local pivots and rolling while enforcing the latest swerve-down and swerve-up tire offsets."): return

	# Phase B: passing is a geometric encounter lock, distinct from RAM intent.
	var passing_updater_start := davy_script_text.find("func _stage2_update_passing_lock() -> void:")
	var passing_updater_end := davy_script_text.find("\nfunc ", passing_updater_start + 8)
	var passing_updater_source := davy_script_text.substr(passing_updater_start, passing_updater_end - passing_updater_start)
	var reset_start := davy_script_text.find("func _reset_stage2_encounter_transients() -> void:")
	var reset_end := davy_script_text.find("\nfunc ", reset_start + 8)
	var reset_source := davy_script_text.substr(reset_start, reset_end - reset_start)
	var ram_arm_start := davy_script_text.find("func _stage2_on_right_ram_swerve(")
	var ram_arm_end := davy_script_text.find("\nfunc ", ram_arm_start + 8)
	var ram_arm_source := davy_script_text.substr(ram_arm_start, ram_arm_end - ram_arm_start)
	var overlap_guard_start := davy_script_text.find("func _stage2_guard_vehicle_overlap(")
	var overlap_guard_end := davy_script_text.find("\nfunc ", overlap_guard_start + 8)
	var overlap_guard_source := davy_script_text.substr(overlap_guard_start, overlap_guard_end - overlap_guard_start)
	var ram_damage_start := davy_script_text.find("func _stage2_apply_ram_damage_if_aligned()")
	var ram_damage_end := davy_script_text.find("\nfunc ", ram_damage_start + 8)
	var ram_damage_source := davy_script_text.substr(ram_damage_start, ram_damage_end - ram_damage_start)
	var invariant_start := davy_script_text.find("func _stage2_enforce_police_lane_invariant()")
	var invariant_end := davy_script_text.find("\nfunc ", invariant_start + 8)
	var invariant_source := davy_script_text.substr(invariant_start, invariant_end - invariant_start)
	var passing_lock_guards_valid := davy_script_text.contains("var stage2_passing_lock := false") and davy_script_text.contains("var stage2_police_pass_completed := false") and passing_updater_start >= 0 and passing_updater_source.contains("_stage2_police_is_behind_truck()") and passing_updater_source.contains("_stage2_police_has_fully_cleared_truck()") and passing_updater_source.contains("if stage2_police_pass_completed:") and passing_updater_source.contains("stage2_police_pass_completed = true") and not passing_updater_source.contains("phase_timer") and ram_arm_source.contains("stage2_police_pass_completed") and ram_arm_source.contains("not stage2_passing_lock") and overlap_guard_source.contains("and not stage2_passing_lock") and ram_damage_source.contains("if not stage2_police_pass_completed:") and ram_damage_source.contains("if stage2_passing_lock:") and invariant_source.contains("if stage2_truck_ram_intent_active and not stage2_passing_lock")
	if not _check(passing_lock_guards_valid, "Passing lock must be a separate state, remain active behind/alongside the cruiser, release only after geometric full clearance, and short-circuit every RAM entry point."): return
	# Phase B geometry/eligibility regression checks: pass clearance must use
	# opaque bumper edges (the HOLD_ENGAGEMENT geometry), not wheel-inclusive
	# rectangles; both RAM directions share the same bumper-contact gate.
	var pass_clearance_start := davy_script_text.find("func _stage2_police_has_fully_cleared_truck() -> bool:")
	var pass_clearance_end := davy_script_text.find("\nfunc ", pass_clearance_start + 8)
	var pass_clearance_source := davy_script_text.substr(pass_clearance_start, pass_clearance_end - pass_clearance_start)
	var ram_contact_start := davy_script_text.find("func _stage2_ram_contact_is_visually_aligned() -> bool:")
	var ram_contact_end := davy_script_text.find("\nfunc ", ram_contact_start + 8)
	var ram_contact_source := davy_script_text.substr(ram_contact_start, ram_contact_end - ram_contact_start)
	var geometry_clearance_valid := pass_clearance_source.contains("_stage2_get_truck_current_frame_texture()") and pass_clearance_source.contains("_stage2_get_police_current_frame_texture()") and pass_clearance_source.contains("_stage2_texture_horizontal_contact_edge(truck_texture, true)") and pass_clearance_source.contains("_stage2_texture_horizontal_contact_edge(police_texture, false)") and pass_clearance_source.contains("_stage2_sprite_visible_canvas_bounds(stage2_truck_art, truck_edge)") and pass_clearance_source.contains("_stage2_sprite_visible_canvas_bounds(stage2_police_sprite, police_edge)") and pass_clearance_source.contains("bumper_gap >= STAGE2_VEHICLE_CLEARANCE_PIXELS") and not pass_clearance_source.contains("_stage2_get_truck_vehicle_footprint()")
	var ram_eligibility_geometry_valid := ram_damage_source.contains("if truck_lane != police_lane:") and ram_damage_source.contains("if not _stage2_ram_contact_is_visually_aligned():") and ram_damage_source.contains("not stage2_police_pass_completed") and ram_damage_source.contains("stage2_passing_lock") and not ram_damage_source.contains("visual_truck_lane") and ram_contact_source.contains("bumper_gap >= STAGE2_RAM_BUMPER_MIN_GAP") and ram_contact_source.contains("bumper_gap <= STAGE2_RAM_BUMPER_MAX_GAP") and ram_contact_source.contains("bumper_vertical_overlap >= 3.0")
	var ram_both_directions_valid := ram_arm_source.contains("stage2_truck_lane_index = clampi(target_lane, 0, 2)") and overlap_guard_source.contains("_stage2_sprite_alpha_masks_overlap(") and overlap_guard_source.contains("stage2_police_pass_completed") and invariant_source.contains("_stage2_apply_ram_damage_if_aligned()")
	if not _check(ram_bumper_uses_visible_chassis_vertical_overlap and geometry_clearance_valid and ram_eligibility_geometry_valid and ram_both_directions_valid, "Phase B must release on opaque bumper-edge clearance and allow both UP/DOWN RAM transitions through the same logical-lane plus opaque bumper-gap/vertical-overlap eligibility test, while retaining alpha-mask recoil for invalid contact."): return
	var passing_swerve_start := davy_script_text.find("func _stage2_police_is_passing_truck() -> bool:")
	var passing_swerve_end := davy_script_text.find("\nfunc ", passing_swerve_start + 8)
	var passing_swerve_source := davy_script_text.substr(passing_swerve_start, passing_swerve_end - passing_swerve_start)
	var passing_lane_request_start := davy_script_text.find("func _request_stage2_truck_lane_shift(action: String) -> void:")
	var passing_lane_request_end := davy_script_text.find("\nfunc ", passing_lane_request_start + 8)
	var passing_lane_request_source := davy_script_text.substr(passing_lane_request_start, passing_lane_request_end - passing_lane_request_start)
	var truck_visual_start := davy_script_text.find("func _stage2_update_truck_visual(delta: float) -> void:")
	var truck_visual_end := davy_script_text.find("\nfunc ", truck_visual_start + 8)
	var truck_visual_source := davy_script_text.substr(truck_visual_start, truck_visual_end - truck_visual_start)
	var blocked_pass_swerve_valid := passing_swerve_start >= 0 and passing_swerve_source.contains("_stage2_police_is_behind_truck()") and passing_swerve_source.contains("_stage2_police_has_fully_cleared_truck()") and passing_swerve_source.contains("_stage2_vehicle_footprints_overlap_horizontally(truck_bounds, police_bounds)") and passing_lane_request_source.contains("var police_is_passing := _stage2_police_is_passing_truck()") and passing_lane_request_source.contains("_set_stage2_truck_steering_animation(1.0, 0.0)") and passing_lane_request_source.contains("_set_stage2_truck_steering_animation(0.0, 1.0)") and truck_visual_source.contains("and not stage2_drive_lane_shift_active and not stage2_truck_lane_bump_active")
	if not _check(blocked_pass_swerve_valid, "Blocked UP/DOWN inputs during the cruiser's horizontal pass must show the matching swerve pose without changing lane-entry or bumper-clearance eligibility."): return
	var phase_b_debug_logs_valid := davy_script_text.contains("[PHASE_B_LOCK]") and davy_script_text.contains("[PHASE_B_RAM_INPUT]") and davy_script_text.contains("[PHASE_B_RAM_CHECK]") and ram_contact_source.contains("bumper_gap=") and ram_contact_source.contains("vertical_overlap=")
	if not _check(phase_b_debug_logs_valid, "Temporary Phase B lock, input, damage, bumper-gap, and vertical-overlap diagnostics must be present for Android verification."): return
	var reset_coverage_valid := reset_start >= 0 and reset_source.contains("stage2_passing_lock = false") and reset_source.contains("stage2_police_pass_completed = false") and reset_source.contains("stage2_truck_collision_recoil_active = false") and reset_source.contains("stage2_truck_lane_bump_active = false") and reset_source.contains("stage2_truck_lane_bump_elapsed = 0.0") and reset_source.contains("stage2_truck_lane_bump_x_offset = 0.0") and reset_source.contains("stage2_truck_ram_lunge_active = false") and reset_source.contains("stage2_truck_ram_lunge_elapsed = 0.0") and reset_source.contains("stage2_truck_ram_lunge_offset = 0.0") and reset_source.contains("stage2_truck_ram_intent_active = false") and reset_source.contains("stage2_police_ram_hit_applied = false") and reset_source.contains("stage2_truck_root.z_index = clampi")
	var clear_start := davy_script_text.find("func _clear_stage2_police_encounter(")
	var clear_end := davy_script_text.find("\nfunc ", clear_start + 8)
	var clear_source := davy_script_text.substr(clear_start, clear_end - clear_start)
	var teardown_start := davy_script_text.find("func _clear_stage2_driving_layers()")
	var teardown_end := davy_script_text.find("\nfunc ", teardown_start + 8)
	var teardown_source := davy_script_text.substr(teardown_start, teardown_end - teardown_start)
	var spawn_start := davy_script_text.find("func _stage2_spawn_police_lane(")
	var spawn_end := davy_script_text.find("\nfunc ", spawn_start + 8)
	var spawn_source := davy_script_text.substr(spawn_start, spawn_end - spawn_start)
	reset_coverage_valid = reset_coverage_valid and clear_source.contains("_reset_stage2_encounter_transients()") and teardown_source.contains("_reset_stage2_encounter_transients()") and spawn_source.contains("_reset_stage2_encounter_transients()") and spawn_source.contains("stage2_passing_lock = true")
	if not _check(reset_coverage_valid, "The shared transient reset must clear passing/recoil/bump/lunge/RAM/depth state on encounter clear, spawn/restart, and Stage 2 teardown."): return
	# Exercise the reset helper against deliberately populated transient state.
	var reset_test_root: Control = game.get("stage2_truck_root") as Control
	var reset_test_x := reset_test_root.position.x if is_instance_valid(reset_test_root) else 0.0
	var reset_test_z := reset_test_root.z_index if is_instance_valid(reset_test_root) else 0
	if is_instance_valid(reset_test_root):
		reset_test_root.position.x += 8.0
		reset_test_root.z_index = 4096
	game.set("stage2_passing_lock", true)
	game.set("stage2_truck_collision_recoil_active", true)
	game.set("stage2_drive_lane_shift_active", true)
	game.set("stage2_drive_lane_shift_elapsed", 0.19)
	game.set("stage2_truck_lane_bump_active", true)
	game.set("stage2_truck_lane_bump_elapsed", 0.12)
	game.set("stage2_truck_lane_bump_x_offset", 5.0)
	game.set("stage2_truck_ram_lunge_active", true)
	game.set("stage2_truck_ram_lunge_elapsed", 0.08)
	game.set("stage2_truck_ram_lunge_offset", 3.0)
	game.set("stage2_truck_ram_intent_active", true)
	game.set("stage2_police_ram_hit_applied", true)
	game.call("_reset_stage2_encounter_transients")
	var reset_state_is_clean := not bool(game.get("stage2_passing_lock")) and not bool(game.get("stage2_police_pass_completed")) and not bool(game.get("stage2_truck_collision_recoil_active")) and not bool(game.get("stage2_drive_lane_shift_active")) and not bool(game.get("stage2_truck_lane_bump_active")) and is_zero_approx(float(game.get("stage2_truck_lane_bump_elapsed"))) and is_zero_approx(float(game.get("stage2_truck_lane_bump_x_offset"))) and not bool(game.get("stage2_truck_ram_lunge_active")) and is_zero_approx(float(game.get("stage2_truck_ram_lunge_elapsed"))) and is_zero_approx(float(game.get("stage2_truck_ram_lunge_offset"))) and not bool(game.get("stage2_truck_ram_intent_active")) and not bool(game.get("stage2_police_ram_hit_applied"))
	if is_instance_valid(reset_test_root):
		reset_state_is_clean = reset_state_is_clean and is_equal_approx(reset_test_root.position.x, reset_test_x) and reset_test_root.z_index == clampi(reset_test_z, -4096, 4096)
	if not _check(reset_state_is_clean, "The transient reset helper must clear every Phase B state and remove accumulated temporary truck X offsets."): return
	game.set("stage2_passing_lock", true)
	game.set("stage2_police_pass_completed", false)
	game.set("stage2_police_phase", 2)
	game.set("stage2_police_wrecked", false)
	game.set("stage2_truck_ram_intent_active", false)
	game.call("_stage2_on_right_ram_swerve", 0)
	if not _check(not bool(game.get("stage2_truck_ram_intent_active")) and not bool(game.get("stage2_truck_ram_lunge_active")), "A RAM input during passing_lock must remain a steering input only and must not arm RAM damage or lunge."): return
	game.set("stage2_passing_lock", true)
	game.set("stage2_truck_ram_intent_active", true)
	game.set("stage2_police_ram_hit_applied", false)
	var hp_before_locked_ram := int(game.get("stage2_police_hp"))
	game.call("_stage2_apply_ram_damage_if_aligned")
	if not _check(not bool(game.get("stage2_police_ram_hit_applied")) and int(game.get("stage2_police_hp")) == hp_before_locked_ram, "The RAM damage function must not award a hit while passing_lock is active, even if stale RAM intent is present."): return
	game.call("_reset_stage2_encounter_transients")


	var wreck_contact_start := davy_script_text.find("func _stage2_begin_wreck_impact_if_contact()")
	var wreck_contact_end := davy_script_text.find("\nfunc ", wreck_contact_start + 8)
	var wreck_contact_source := davy_script_text.substr(wreck_contact_start, wreck_contact_end - wreck_contact_start)
	var wreck_motion_start := davy_script_text.find("func _stage2_update_police_wreck_impact(delta: float)")
	var wreck_motion_end := davy_script_text.find("\nfunc ", wreck_motion_start + 8)
	var wreck_motion_source := davy_script_text.substr(wreck_motion_start, wreck_motion_end - wreck_motion_start)
	var wreck_encounter_start := davy_script_text.find("func _update_stage2_police_encounter(delta: float)")
	var wreck_encounter_end := davy_script_text.find("\nfunc ", wreck_encounter_start + 8)
	var wreck_encounter_source := davy_script_text.substr(wreck_encounter_start, wreck_encounter_end - wreck_encounter_start)
	var persistent_wreck_start := davy_script_text.find("func _stage2_update_persistent_police_wreck(delta: float)")
	var persistent_wreck_end := davy_script_text.find("\nfunc ", persistent_wreck_start + 8)
	var persistent_wreck_source := davy_script_text.substr(persistent_wreck_start, persistent_wreck_end - persistent_wreck_start)
	var rendered_lane_start := davy_script_text.find("func _stage2_truck_and_wreck_share_rendered_lane()")
	var rendered_lane_end := davy_script_text.find("\nfunc ", rendered_lane_start + 8)
	var rendered_lane_source := davy_script_text.substr(rendered_lane_start, rendered_lane_end - rendered_lane_start)
	var rendered_lane_index_start := davy_script_text.find("func _stage2_rendered_lane_index_for_y(center_y: float)")
	var rendered_lane_index_end := davy_script_text.find("\nfunc ", rendered_lane_index_start + 8)
	var rendered_lane_index_source := davy_script_text.substr(rendered_lane_index_start, rendered_lane_index_end - rendered_lane_index_start)
	var wreck_depth_start := davy_script_text.find("func _stage2_vehicle_depth_z_for_center_y(center_y: float)")
	var wreck_depth_end := davy_script_text.find("\nfunc ", wreck_depth_start + 8)
	var wreck_depth_source := davy_script_text.substr(wreck_depth_start, wreck_depth_end - wreck_depth_start)
	var wreck_reset_valid := wreck_contact_start >= 0 and wreck_contact_source.contains("_stage2_truck_and_wreck_share_rendered_lane()") and not wreck_contact_source.contains("_stage2_lane_index_for_offset(stage2_drive_lane)") and wreck_contact_source.contains("_stage2_sprite_alpha_masks_overlap(stage2_truck_art, truck_texture, stage2_police_wreck_sprite, rubble_texture)") and wreck_contact_source.contains("stage2_police_wreck_impact_target_y = stage2_police_wreck_y") and wreck_contact_source.contains("stage2_police_wreck_impact_target_lane = stage2_police_wreck_lane_index") and rendered_lane_source.contains("stage2_truck_art.global_position.y") and rendered_lane_source.contains("stage2_police_wreck_root.global_position.y") and rendered_lane_source.contains("lane_spacing * 0.45") and rendered_lane_index_source.contains("_stage2_lane_y_positions()") and wreck_depth_source.contains("center_y - truck_visual_center_offset + STAGE2_TRUCK_WHEEL_CONTACT_Y") and wreck_motion_source.contains("WRECK_IMPACT_SECONDS := 0.42") and wreck_motion_source.contains("stage2_police_wreck_y = stage2_police_wreck_impact_start_y") and not wreck_motion_source.contains("_stage2_smootherstep(progress)") and wreck_motion_source.contains("stage2_police_wreck_lane_index = stage2_police_wreck_impact_target_lane") and wreck_motion_source.contains("stage2_police_wreck_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_wreck_root.global_position.y)") and persistent_wreck_source.contains("_stage2_begin_wreck_impact_if_contact()") and persistent_wreck_source.contains("_stage2_update_police_wreck_impact(delta)") and persistent_wreck_source.contains("_stage2_update_persistent_wreck_depths()") and clear_source.contains("_reset_stage2_encounter_transients()") and reset_source.contains("stage2_police_wreck_impact_active = false") and reset_source.contains("stage2_police_wreck_impact_elapsed = 0.0")
	if not _check(wreck_reset_valid, "Wreck impacts must require matching rendered lane centres before alpha-mask contact, and every persistent wreck must retain Y-derived depth ordering as it moves or detaches."): return
	var wreck_audio_gate_valid := wreck_contact_source.contains("if not stage2_police_wreck_contact_sound_played:") and wreck_contact_source.contains("stage2_police_wreck_contact_sound_played = true") and wreck_contact_source.contains('_play_stage2_one_shot(STAGE2_CAR_COLLISION_SOUND, "Stage2WreckImpactSFX")') and davy_script_text.contains("var stage2_police_wreck_contact_sound_played := false")
	var wreck_audio_detach_start := davy_script_text.find("func _stage2_detach_completed_police_wreck()")
	var wreck_audio_detach_end := davy_script_text.find("\nfunc ", wreck_audio_detach_start + 8)
	var wreck_audio_detach_source := davy_script_text.substr(wreck_audio_detach_start, wreck_audio_detach_end - wreck_audio_detach_start)
	var wreck_audio_clear_start := davy_script_text.find("func _clear_stage2_police_encounter(")
	var wreck_audio_clear_end := davy_script_text.find("\nfunc ", wreck_audio_clear_start + 8)
	var wreck_audio_clear_source := davy_script_text.substr(wreck_audio_clear_start, wreck_audio_clear_end - wreck_audio_clear_start)
	wreck_audio_gate_valid = wreck_audio_gate_valid and wreck_audio_detach_source.contains("stage2_police_wreck_contact_sound_played = false") and wreck_audio_clear_source.contains("stage2_police_wreck_contact_sound_played = false")
	if not _check(wreck_audio_gate_valid, "Each persistent rubble pile may play its truck-contact sound only once, even if overlap persists or recurs; a newly detached wreck gets a fresh one-shot latch."): return
	var vehicle_depth_sort_valid := davy_script_text.contains("stage2_truck_root.z_as_relative = false") and davy_script_text.contains("stage2_police_root.z_as_relative = false") and davy_script_text.contains("older_root.z_index = _stage2_vehicle_depth_z_for_center_y(older_root.global_position.y)") and davy_script_text.contains("stage2_police_wreck_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_wreck_root.global_position.y)") and davy_script_text.contains("truck_art.z_index = 1") and davy_script_text.contains("truck_art.z_as_relative = true") and davy_script_text.contains("stage2_truck_rear_wheel.z_index = 1") and davy_script_text.contains("stage2_truck_rear_wheel.z_as_relative = true")
	if not _check(vehicle_depth_sort_valid, "Truck, police cars and every detached wreck must use a shared absolute ground-depth sort while the calibrated truck chassis/wheel child z=1 relative layering remains unchanged."): return

	var test_lane_y_positions: Array = game.call("_stage2_lane_y_positions")
	var rendered_lane_mapping_valid := test_lane_y_positions.size() == 3
	if rendered_lane_mapping_valid:
		for lane_index in range(3):
			if int(game.call("_stage2_rendered_lane_index_for_y", float(test_lane_y_positions[lane_index]))) != lane_index:
				rendered_lane_mapping_valid = false
				break
	if not _check(rendered_lane_mapping_valid, "The rendered-lane resolver must map each of the three actual lane centre coordinates to its matching lane index."): return

	var explosion_trigger_start := davy_script_text.find("func _stage2_trigger_police_explosion()")
	var explosion_trigger_end := davy_script_text.find("\nfunc ", explosion_trigger_start + 8)
	var explosion_trigger_source := davy_script_text.substr(explosion_trigger_start, explosion_trigger_end - explosion_trigger_start)
	var wreck_lane_capture_valid := explosion_trigger_source.contains("impact_y = stage2_police_root.position.y") and explosion_trigger_source.contains("var nearest_lane_gap := INF") and explosion_trigger_source.contains("destruction_lane = candidate_lane") and explosion_trigger_source.contains("stage2_police_lane_index = destruction_lane") and explosion_trigger_source.contains("stage2_police_lane_swerve_active = false") and explosion_trigger_source.contains("stage2_police_lane_swerve_visual_y = lane_positions[destruction_lane]") and explosion_trigger_source.contains("stage2_police_wreck_y = lane_positions[destruction_lane]")
	if not _check(wreck_lane_capture_valid, "A destroyed cruiser must latch its currently visible lane, cancel any unfinished lane swerve, and stay centred in that lane."): return
	var wreck_impact_start := davy_script_text.find("func _stage2_begin_wreck_impact_if_contact()")
	var wreck_impact_end := davy_script_text.find("\nfunc ", wreck_impact_start + 8)
	var wreck_impact_source := davy_script_text.substr(wreck_impact_start, wreck_impact_end - wreck_impact_start)
	var wreck_impact_update_start := davy_script_text.find("func _stage2_update_police_wreck_impact(delta: float)")
	var wreck_impact_update_end := davy_script_text.find("\nfunc ", wreck_impact_update_start + 8)
	var wreck_impact_update_source := davy_script_text.substr(wreck_impact_update_start, wreck_impact_update_end - wreck_impact_update_start)
	var wreck_lane_immutable := wreck_impact_source.contains("stage2_police_wreck_impact_target_y = stage2_police_wreck_y") and wreck_impact_source.contains("stage2_police_wreck_impact_target_lane = stage2_police_wreck_lane_index") and wreck_impact_update_source.contains("stage2_police_wreck_y = stage2_police_wreck_impact_start_y") and not wreck_impact_update_source.contains("lerpf(stage2_police_wreck_impact_start_y")
	if not _check(wreck_lane_immutable, "A completed police wreck may rotate on contact but must never interpolate or change its captured lane."): return


	var police_respawn_start := davy_script_text.find("func _create_stage2_police_encounter(preserve_wreck: bool = false)")
	var police_respawn_end := davy_script_text.find("\nfunc ", police_respawn_start + 8)
	var police_respawn_source := davy_script_text.substr(police_respawn_start, police_respawn_end - police_respawn_start)
	var wreck_detach_start := davy_script_text.find("func _stage2_detach_completed_police_wreck()")
	var wreck_detach_end := davy_script_text.find("\nfunc ", wreck_detach_start + 8)
	var wreck_detach_source := davy_script_text.substr(wreck_detach_start, wreck_detach_end - wreck_detach_start)
	var police_encounter_source := davy_script_text.substr(davy_script_text.find("func _update_stage2_police_encounter(delta: float)"), davy_script_text.find("\nfunc _reset_stage2_encounter_transients", davy_script_text.find("func _update_stage2_police_encounter(delta: float)")) - davy_script_text.find("func _update_stage2_police_encounter(delta: float)"))
	var persistent_wreck_respawn_valid := police_respawn_source.contains("if preserve_wreck:") and police_respawn_source.contains("_reset_stage2_encounter_transients()") and police_respawn_source.contains("Stage2MissionTwoPoliceCar") and wreck_detach_source.contains("old_root.reparent(stage2_police_wreck_layer, true)") and wreck_detach_source.contains("stage2_police_wreck_sprite = stage2_police_explosion_sprite") and wreck_detach_source.contains("stage2_police_older_wreck_roots.append(stage2_police_wreck_root)") and persistent_wreck_source.contains("for wreck_index in range(stage2_police_older_wreck_roots.size() - 1, -1, -1)") and persistent_wreck_source.contains("older_root.position.x -= stage2_drive_speed") and persistent_wreck_source.contains("stage2_police_wreck_root.position.x - stage2_drive_speed") and persistent_wreck_source.contains("_stage2_begin_wreck_impact_if_contact()") and persistent_wreck_source.contains("stage2_police_wreck_root.position.x + rubble_half_width < 0.0") and police_encounter_source.contains("_stage2_update_persistent_police_wreck(delta)") and police_encounter_source.contains("_stage2_detach_completed_police_wreck()") and police_encounter_source.contains("_create_stage2_police_encounter(true)") and clear_source.contains("stage2_police_wreck_layer.queue_free()")
	var wreck_contact_independent_valid := wreck_contact_source.contains("is_instance_valid(stage2_police_wreck_sprite)") and wreck_contact_source.contains("is_instance_valid(stage2_police_wreck_root)") and not wreck_contact_source.contains("stage2_police_wrecked")
	if not _check(persistent_wreck_respawn_valid and wreck_contact_independent_valid, "Police destruction completion must detach the old wreck, immediately respawn a fresh rear-approaching cruiser, and keep the prior wreck scrolling and collision-active independently until it exits the screen."): return

	var alpha_mask_cache_start := davy_script_text.find("func _stage2_get_texture_alpha_mask(texture: Texture2D)")
	var alpha_mask_cache_end := davy_script_text.find("\nfunc ", alpha_mask_cache_start + 8)
	var alpha_mask_cache_source := davy_script_text.substr(alpha_mask_cache_start, alpha_mask_cache_end - alpha_mask_cache_start)
	var alpha_overlap_start := davy_script_text.find("func _stage2_sprite_alpha_masks_overlap_impl(")
	var alpha_overlap_end := davy_script_text.find("\nfunc ", alpha_overlap_start + 8)
	var alpha_overlap_source := davy_script_text.substr(alpha_overlap_start, alpha_overlap_end - alpha_overlap_start)
	var preload_mask_start := davy_script_text.find("func _stage2_prewarm_vehicle_alpha_masks() -> bool:")
	var preload_mask_end := davy_script_text.find("\nfunc ", preload_mask_start + 8)
	var preload_mask_source := davy_script_text.substr(preload_mask_start, preload_mask_end - preload_mask_start)
	var mission_two_mask_preload_valid := mission_two_preload_block.contains("_stage2_prewarm_vehicle_alpha_masks()") and mission_two_preload_block.contains("_stage2_get_truck_vehicle_footprint()") and mission_two_preload_block.contains("_stage2_get_police_vehicle_footprint()") and mission_two_preload_block.contains("await _stage2_prewarm_vehicle_render_textures()") and preload_mask_source.contains("stage2_truck_animation_frames.get(animation_name, [])") and preload_mask_source.contains("stage2_police_sprite_frames_cache.get(\"frames\")") and preload_mask_source.contains("stage2_police_explosion_frames_cache.get_frame_texture") and preload_mask_source.contains("_stage2_get_texture_alpha_mask(texture)") and preload_mask_source.contains("_stage2_texture_bottom_offset(explosion_texture)") and preload_mask_source.contains("stage2_police_explosion_bottom_offsets.append") and preload_mask_source.contains("_make_stage2_police_light_glow_texture()")
	if not _check(mission_two_mask_preload_valid, "Mission Two briefing must prebuild and cache truck, police and final-wreck alpha masks plus the reusable beacon glow texture before driving is revealed."): return
	var render_warmup_start := davy_script_text.find("func _stage2_prewarm_vehicle_render_textures() -> void:")
	var render_warmup_end := davy_script_text.find("\nfunc ", render_warmup_start + 8)
	var render_warmup_source := davy_script_text.substr(render_warmup_start, render_warmup_end - render_warmup_start)
	var animation_bounds_start := davy_script_text.find("func _stage2_sprite_animation_canvas_bounds(")
	var animation_bounds_end := davy_script_text.find("\nfunc ", animation_bounds_start + 8)
	var animation_bounds_source := davy_script_text.substr(animation_bounds_start, animation_bounds_end - animation_bounds_start)
	var perf_truck_footprint_start := davy_script_text.find("func _stage2_get_truck_vehicle_footprint() -> Rect2:")
	var perf_truck_footprint_end := davy_script_text.find("\nfunc ", perf_truck_footprint_start + 8)
	var perf_truck_footprint_source := davy_script_text.substr(perf_truck_footprint_start, perf_truck_footprint_end - perf_truck_footprint_start)
	var perf_police_footprint_start := davy_script_text.find("func _stage2_get_police_vehicle_footprint() -> Rect2:")
	var perf_police_footprint_end := davy_script_text.find("\nfunc ", perf_police_footprint_start + 8)
	var perf_police_footprint_source := davy_script_text.substr(perf_police_footprint_start, perf_police_footprint_end - perf_police_footprint_start)
	var clown_update_start := davy_script_text.find("func _update_stage2_drive_clowns(")
	var clown_update_end := davy_script_text.find("\nfunc ", clown_update_start + 8)
	var clown_update_source := davy_script_text.substr(clown_update_start, clown_update_end - clown_update_start)
	var animation_bounds_cache_valid := davy_script_text.contains("var stage2_animation_visible_bounds_cache: Dictionary = {}") and davy_script_text.contains("var stage2_truck_collision_textures: Array[Texture2D] = []") and davy_script_text.contains("var stage2_police_collision_textures: Array[Texture2D] = []") and animation_bounds_source.contains("stage2_animation_visible_bounds_cache.has(cache_key)") and animation_bounds_source.contains("_stage2_sprite_visible_canvas_bounds(sprite, combined_visible)") and perf_truck_footprint_source.contains("stage2_truck_collision_textures") and not perf_truck_footprint_source.contains("for animation_name") and perf_police_footprint_source.contains("stage2_police_collision_textures") and not perf_police_footprint_source.contains("for frame_index")
	var render_warmup_valid := render_warmup_start >= 0 and render_warmup_source.contains("RenderingServer.frame_post_draw") and render_warmup_source.contains("warm_sprite.texture = texture") and render_warmup_source.contains("stage2_mission_two_panorama") and explosion_trigger_source.contains("stage2_police_explosion_bottom_offsets.size() != explosion_frame_count") and not explosion_trigger_source.contains("stage2_police_explosion_bottom_offsets.clear()\n\tif is_instance_valid(stage2_police_sprite)")
	var clown_loop_valid := clown_update_source.count("_get_stage2_truck_lane_bounds") == 1 and clown_update_source.contains("var lane_bounds := _get_stage2_truck_lane_bounds(viewport.y)")
	var clown_scroll_model_valid := clown_update_source.contains("encounter[\"world_x\"] = _stage2_clown_forward_world_x") and not clown_update_source.contains("if horizontal_travel < 0.0") and clown_update_source.contains("var clown_gait_distance := absf(horizontal_travel) if horizontal_travel >= 0.0 else")
	if not _check(animation_bounds_cache_valid, "Stage Two truck and police footprints must reuse cached all-pose visible bounds without rescanning animation frames during collision checks."): return
	if not _check(render_warmup_valid, "Mission Two briefing must upload render textures before gameplay and reuse precomputed explosion-frame ground offsets."): return
	if not _check(clown_loop_valid, "Stage Two clown updates must calculate shared truck lane bounds once per frame and reuse them for every clown."): return
	if not _check(clown_scroll_model_valid, "Every living Stage Two clown must retain independent 34px/s forward locomotion while its walk cycle remains driven by measured road travel."): return
	var clown_final_encounter_distribution_valid := davy_script_text.contains("var final_encounter_road_progress := maxf(0.0, road_scroll_limit - 120.0)") and davy_script_text.contains("final_encounter_road_progress + STAGE2_CLOWN_FORWARD_SPEED * final_encounter_road_progress / maxf(stage2_drive_speed, 1.0)")
	if not _check(clown_final_encounter_distribution_valid, "The final Stage Two clown encounter must account for both road scrolling and independent clown movement, reaching the truck shortly before the road scroll limit."): return
	var alpha_mask_cache_valid := davy_script_text.contains("var stage2_texture_alpha_mask_cache: Dictionary = {}") and alpha_mask_cache_source.contains("texture.get_image()") and alpha_mask_cache_source.contains("image.decompress()") and alpha_mask_cache_source.contains("opaque_pixel_count") and alpha_mask_cache_source.contains("stage2_texture_visible_bounds_cache[texture_id] = visible_bounds") and alpha_mask_cache_source.contains("stage2_texture_contact_edge_cache[Vector2i(texture_id, 0)] = left_edge") and alpha_mask_cache_source.contains("stage2_texture_contact_edge_cache[Vector2i(texture_id, 1)] = right_edge") and alpha_overlap_source.contains("_stage2_get_texture_alpha_mask(texture_a)") and alpha_overlap_source.contains("_stage2_get_texture_alpha_mask(texture_b)") and alpha_overlap_source.contains("bounds_a.intersection(bounds_b)") and alpha_overlap_source.contains("overlap_bounds.position") and alpha_overlap_source.contains("if flip_a:") and alpha_overlap_source.contains("local_corner.x = float(width_a) - local_corner.x") and alpha_overlap_source.contains("(mask_a[source_byte] & (1 << (source_index & 7))) == 0") and alpha_overlap_source.contains("(mask_b[target_index >> 3] & (1 << (target_index & 7))) != 0") and not alpha_overlap_source.contains("opaque_rows") and not alpha_overlap_source.contains("texture_b.get_image()") and not alpha_overlap_source.contains("image_b.get_pixel(")
	if not _check(alpha_mask_cache_valid, "Stage Two opaque alpha masks for both collision textures must be generated once, cached, and reused for subsequent wreck-contact checks without repeated texture image extraction or per-pixel image reads."): return

	var temporary_overlay_removed := not davy_script_text.contains("stage2_perf_overlay_layer") and not davy_script_text.contains("stage2_perf_overlay_label") and not davy_script_text.contains("_stage2_create_performance_overlay") and not davy_script_text.contains("_stage2_update_performance_overlay") and not davy_script_text.contains("STAGE 2 PERF")
	if not _check(temporary_overlay_removed, "The temporary Stage Two performance-testing overlay and its runtime update path must be removed from the shipped game."): return

	print("Gameplay smoke test passed.")
	_cleanup_game_under_test()
	get_tree().quit(0)



func _check(condition: bool, message: String) -> bool:
	if condition:
		return true
	push_error("Gameplay smoke test failed: " + message)
	_cleanup_game_under_test()
	get_tree().quit(1)
	return false

func _cleanup_game_under_test() -> void:
	if is_instance_valid(game_under_test):
		game_under_test.queue_free()
		game_under_test = null

# Android CI validation is required for the police pivot calibration commit above.
