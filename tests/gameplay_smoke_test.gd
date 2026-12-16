extends Node

var game_under_test: Node

const LEASIDE_PANORAMA_TEST_TEXTURE := preload("res://images/Leaside Part 2.png")

func _ready() -> void:
	var game: Node = load("res://scenes/main.tscn").instantiate()
	game_under_test = game
	add_child(game)
	await get_tree().process_frame
	var title_layer: CanvasLayer = game.get("title_layer")
	if not _check(title_layer != null, "Title screen missing."): return
	if not _check(int(game.get("player_lives")) == 3 and int(game.get("player_health")) == 5, "A fresh game must begin with three lives and five heart cells."): return
	var davy_script_text := (game.get_script() as GDScript).source_code
	for stage_clear_asset in ["Stage Cleared.jpeg", "Stage Clear Theme.ogg", "Skull_crosshair.png", "Brick_1up.png"]:
		if not _check(ResourceLoader.exists("res://images/" + stage_clear_asset), "Stage One Clear asset missing: " + stage_clear_asset): return
	if not _check(davy_script_text.contains("func _show_stage_one_clear_screen()") and davy_script_text.contains("_make_stage_select_font()") and davy_script_text.contains("STAGE_CLEAR_THEME") and davy_script_text.contains("stage_clear_music_player") and davy_script_text.contains("stage_clear_skip_tally"), "Stage One Clear screen must reuse Stage Select typography, play its supplied theme, and support tap-to-finish tally interaction."): return
	if not _check(davy_script_text.contains("func _finish_stage_clear_reveal()") and davy_script_text.contains("StageClearBossesHeading") and davy_script_text.contains("StageClearDavyJones") and davy_script_text.contains("StageClearMattijuana") and davy_script_text.contains("StageClearBrickOneUp") and davy_script_text.contains("StageClearContinuePrompt"), "Stage One Clear must expose all lower reveal sections and the tappable continue button."): return
	var clear_sequence_start := davy_script_text.find("func _run_stage_clear_sequence(")
	var clear_sequence_end := davy_script_text.find("func _finish_stage_clear_reveal()", clear_sequence_start)
	var clear_sequence_block := davy_script_text.substr(clear_sequence_start, clear_sequence_end - clear_sequence_start)
	if not _check(not clear_sequence_block.contains("await count_audio.finished") and not clear_sequence_block.contains("await bosses_pop.finished") and not clear_sequence_block.contains("await davy_pop.finished") and not clear_sequence_block.contains("await matt_pop.finished") and davy_script_text.contains("_complete_game_return(\"stage_select\")"), "Stage One Clear reveal must not wait indefinitely for audio/tween completion and must return directly to Stage Select."): return
	if not _check(davy_script_text.contains("stage_one_kill_count += 1") and davy_script_text.contains("stage_one_kill_count = 0") and davy_script_text.contains("stage_clear_reward_claimed = false") and davy_script_text.contains("player_lives = mini(player_lives + 1, 99)") and davy_script_text.contains("_play_stage_clear_reward_chime"), "Stage One enemy kill tracking must reset on a new run and the clear reward must grant exactly one extra life with procedural arcade feedback."): return
	var matt_clear_start := davy_script_text.find("func _finish_mattijuana_encounter()")
	var matt_clear_end := davy_script_text.find("func _show_stage_one_clear_screen()", matt_clear_start)
	var matt_clear_block := davy_script_text.substr(matt_clear_start, matt_clear_end - matt_clear_start)
	if not _check(matt_clear_block.contains("_play_post_boss_phone_cinematic()") and matt_clear_block.contains("_show_stage_one_clear_screen()") and not matt_clear_block.contains("_return_to_mission_select()"), "Stage One Clear must appear only after the Mattijuana victory and complete Johnny/Gil phone cinematic, replacing the immediate Mission Select return."): return
	if not _check(davy_script_text.contains("func _update_stage2_truck_hubcap_positions()") and davy_script_text.contains("truck_art.add_child(stage2_truck_rear_hubcap)"), "Truck hubcaps must be attached as direct Sprite2D children and positioned locally when animation frames change."): return
	var looping_tween_lines: Array[String] = []
	for source_line in davy_script_text.split("\n"):
		if source_line.contains("set_loops()"):
			looping_tween_lines.append(source_line)
	if not _check(looping_tween_lines.size() == 7 and looping_tween_lines.all(func(source_line: String) -> bool: return source_line.contains("bind_node(")), "Every infinite UI pulse tween must be bound to its animated target so it is cancelled automatically when that target is freed."): return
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
	if not _check(title_script.source_code.contains("_run_title_button_action(new_game, _start_new_game)") and title_script.source_code.contains("_run_title_button_action(continue_game, _continue_game)") and title_script.source_code.contains("_run_title_button_action(settings, _open_settings)") and title_script.source_code.contains("_run_title_button_action(exit_game, _exit_game)"), "All four title buttons must use the shared audio-then-action handler."): return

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
	if not _check(stage_two_marker != null and is_equal_approx(stage_two_marker.anchor_left, 0.873) and is_equal_approx(stage_two_marker.anchor_right, 0.943) and is_equal_approx(stage_two_marker.anchor_top, 0.1625) and is_equal_approx(stage_two_marker.anchor_bottom, 0.3025) and stage_two_hitbox != null and is_equal_approx(stage_two_hitbox.anchor_left, 0.83) and is_equal_approx(stage_two_hitbox.anchor_right, 0.99) and is_equal_approx(stage_two_hitbox.anchor_top, 0.12) and is_equal_approx(stage_two_hitbox.anchor_bottom, 0.35) and stage_two_hitbox.is_connected("pressed", game._show_stage_two_mission_one_briefing), "Stage 2 Mission 1 must have a pulsing first X marker that opens the briefing."): return
	for stage_two_asset in ["Stage 2 cinematic cutscene.jpg", "Stage 2 mission brief .jpg", "stage 2 cutscene cinematic.mp3"]:
		if not _check(ResourceLoader.exists("res://images/stage2_mission1_assets/" + stage_two_asset), "Stage 2 Mission 1 supplied asset missing: " + stage_two_asset): return
	if not _check(davy_script_text.contains("func _start_stage_two_opening_cinematic") and davy_script_text.contains("func _on_stage_two_cinematic_audio_finished") and davy_script_text.contains("func _show_stage_two_mission_one_briefing") and davy_script_text.contains("Make your way from Woodlawn Park to meet with Al at Toke Cannabis.") and davy_script_text.contains("STAGE 2  —  DEATH DRIVE") and davy_script_text.contains("CLICK HERE TO BEGIN MISSION") and davy_script_text.contains("STAGE_TWO_OPENING_CUTSCENE_DIALOGUE") and davy_script_text.contains("STAGE 2 — OPENING SCENE | GIL") and davy_script_text.contains("StageTwoCutsceneDialoguePanel") and not davy_script_text.contains("create_cutscene_atmosphere_material(true, 1.0, true)") and davy_script_text.contains("_create_transition_briefing_panel(") and davy_script_text.contains("hitbox.pressed.connect(_show_stage_two_mission_one_briefing)") and davy_script_text.contains("_start_stage2_driving()"), "Stage 2 briefing-to-cinematic-to-driving sequence, shared popup/button template, or approved copy is missing."): return
	game.call("_show_stage_two_mission_one_briefing")
	await get_tree().process_frame
	if not _check(game.get("stage2_blended_panorama") != null and davy_script_text.contains("func _show_stage_two_mission_one_briefing() -> void:\n\t# Mission One always uses the original Street 1–3 panorama") and davy_script_text.contains("# The Street 1–3 panorama is prepared during the Mission 1 briefing,"), "Stage 2 driving panorama must be cached during the briefing, before Gil's cinematic begins, so the audio-finished handoff does not build it."): return
	var stage_two_briefing := game.get("splash_layer") as CanvasLayer
	var stage_two_objective := stage_two_briefing.find_child("StageObjective", true, false) as Label if stage_two_briefing != null else null
	var stage_two_start_button := stage_two_briefing.find_child("StageBeginButton", true, false) as Button if stage_two_briefing != null else null
	if not _check(stage_two_briefing != null and stage_two_briefing.name == "StageTwoMissionOneBriefing" and stage_two_briefing.find_child("StageTwoBriefingArtwork", true, false) != null and stage_two_objective != null and stage_two_objective.text == "Make your way from Woodlawn Park to meet with Al at Toke Cannabis." and stage_two_start_button != null and stage_two_start_button.text == "CLICK HERE TO BEGIN MISSION", "Stage 2 Mission 1 briefing must appear first with the approved objective and start button."): return
	game.call("_start_stage_two_opening_cinematic")
	await get_tree().process_frame
	var stage_two_cinematic := game.get("stage_two_cutscene_layer") as CanvasLayer
	var stage_two_audio := game.get("stage_two_cutscene_audio_player") as AudioStreamPlayer
	var prebuilt_hud := game.get("stage2_drive_hud") as CanvasLayer
	var prebuilt_truck_layer := game.get("stage2_truck_layer") as CanvasLayer
	var prebuilt_clown_layer := game.get("stage2_drive_clown_layer") as CanvasLayer
	var prebuilt_menu_layer := game.get("stage2_menu_layer") as CanvasLayer
	if not _check(game.get("splash_layer") == null and stage_two_cinematic != null and stage_two_cinematic.name == "StageTwoOpeningCinematic" and stage_two_cinematic.find_child("StageTwoCinematicArtwork", true, false) != null and stage_two_audio != null and stage_two_audio.stream.resource_path == "res://images/stage2_mission1_assets/stage 2 cutscene cinematic.mp3" and prebuilt_hud != null and prebuilt_truck_layer != null and prebuilt_clown_layer != null and prebuilt_menu_layer != null and not prebuilt_hud.visible and not prebuilt_truck_layer.visible and not prebuilt_clown_layer.visible and not prebuilt_menu_layer.visible and game.get("stage2_truck_root") != null and game.get("stage2_drive_clowns").size() >= 12, "Gil's cinematic must play over a fully prebuilt but hidden Stage 2 driving scene, including truck, clowns, HUD and menu."): return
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
	var stage_two_clown_layer := game.get("stage2_drive_clown_layer") as CanvasLayer
	var stage_two_clowns: Array = game.get("stage2_drive_clowns")
	var stage_two_start_cue := game.find_child("Stage2DrivingStartCue", true, false) as AudioStreamPlayer
	var stage_two_driving_func_index := davy_script_text.find("func _start_stage2_driving(mission_two: bool = false) -> void:")
	var stage_two_prebuild_func_index := davy_script_text.find("func _prepare_stage2_driving_scene(prepare_clowns: bool = true, prepare_truck: bool = true) -> void:")
	var stage_two_prebuild_call_index := davy_script_text.find("_prepare_stage2_driving_scene()", davy_script_text.find("func _start_stage_two_opening_cinematic() -> void:"))
	var stage_two_yippee_start_index := davy_script_text.find("_play_stage2_one_shot(STAGE2_DRIVING_START_CUE", stage_two_driving_func_index)
	if not _check(stage_two_start_cue != null and stage_two_start_cue.playing and stage_two_start_cue.stream != null and stage_two_start_cue.stream.resource_path == "res://images/Yippee.mp3" and stage_two_prebuild_func_index > 0 and stage_two_prebuild_call_index > davy_script_text.find("stage_two_cutscene_audio_player.play()", davy_script_text.find("func _start_stage_two_opening_cinematic() -> void:")) and stage_two_yippee_start_index > stage_two_driving_func_index, "Stage 2 driving objects must be prebuilt during Gil's cinematic and Yippee must start only in the immediate driving handoff."): return
	if not _check(ResourceLoader.exists("res://images/Yippee.mp3") and ResourceLoader.exists("res://images/universfield-character-fall-impact-352287.mp3") and ResourceLoader.exists("res://images/universfield-slime-impact-352473.mp3") and ResourceLoader.exists("res://images/universfield-wet-squelch-impact-352302.mp3"), "All four supplied Stage 2 audio assets must be packaged."): return
	if not _check(stage_two_clown_layer != null and stage_two_clown_layer.layer == 24 and stage_two_clowns.size() >= 12 and stage_two_clowns.size() <= 22, "Stage 2 driving must place a dense stream of at least twelve clown enemies along the road beneath the truck layer."): return
	if not _check(davy_script_text.contains('encounter_count = clampi(int(ceil(road_scroll_limit / 78.0)) + 4, 16, 30)'), "Mission Two must preserve its denser 16–30 enemy encounter stream."): return
	var first_drive_clown: Dictionary = stage_two_clowns[0]
	var first_drive_clown_visual := first_drive_clown.get("visual") as Sprite2D
	var driving_truck := game.get("stage2_truck_root") as Control
	var truck_animation := driving_truck.get_node_or_null("Stage2TruckAnimatedSprite") as AnimatedSprite2D
	var rear_hubcap := truck_animation.get_node_or_null("RearHubcap") as Sprite2D if truck_animation != null else null
	var front_hubcap := truck_animation.get_node_or_null("FrontHubcap") as Sprite2D if truck_animation != null else null
	if not _check(truck_animation != null and truck_animation.sprite_frames != null and truck_animation.sprite_frames.get_frame_count("drive") == 8 and truck_animation.is_playing(), "The supplied transparent truck sprite sheet must play all eight animation cells in a continuous loop."): return
	if not _check(truck_animation.sprite_frames.has_animation("swerve_up") and truck_animation.sprite_frames.has_animation("swerve_down") and truck_animation.sprite_frames.get_frame_count("swerve_up") == 4 and truck_animation.sprite_frames.get_frame_count("swerve_down") == 4 and not truck_animation.sprite_frames.get_animation_loop("swerve_up") and not truck_animation.sprite_frames.get_animation_loop("swerve_down"), "The supplied swerve sheet must provide separate four-frame, non-looping up and down steering animations."): return
	var swerve_speed := truck_animation.sprite_frames.get_animation_speed("swerve_up")
	var swerve_duration := 0.0
	for frame_index in range(4):
		swerve_duration += truck_animation.sprite_frames.get_frame_duration("swerve_up", frame_index) / swerve_speed
	if not _check(is_equal_approx(swerve_duration, 0.52) and truck_animation.sprite_frames.get_frame_duration("swerve_up", 1) > truck_animation.sprite_frames.get_frame_duration("swerve_up", 0) and truck_animation.sprite_frames.get_frame_duration("swerve_up", 2) > truck_animation.sprite_frames.get_frame_duration("swerve_up", 3), "The four swerve frames must take exactly the eased lane-shift duration, with the two middle steering poses held longer."): return
	if not _check(rear_hubcap != null and front_hubcap != null and rear_hubcap.get_parent() == truck_animation and front_hubcap.get_parent() == truck_animation and rear_hubcap.centered and front_hubcap.centered and rear_hubcap.z_index > truck_animation.z_index and front_hubcap.z_index > truck_animation.z_index and rear_hubcap.texture != null and front_hubcap.texture != null, "Both hubcaps must be centered Sprite2D children of the truck sprite and render above the tire artwork."): return
	var hubcap_positions: Dictionary = game.get("stage2_truck_hubcap_positions")
	if not _check(hubcap_positions.has("drive") and not hubcap_positions.has("swerve_up") and not hubcap_positions.has("swerve_down"), "Hubcap position data must exist only for the straight-ahead drive animation."): return
	var drive_positions: Dictionary = hubcap_positions["drive"]
	var rear_drive_positions: Array = drive_positions["rear"]
	var front_drive_positions: Array = drive_positions["front"]
	if not _check(rear_drive_positions.size() == truck_animation.sprite_frames.get_frame_count("drive") and front_drive_positions.size() == rear_drive_positions.size(), "Forward driving must retain one local hubcap position per drive frame."): return
	truck_animation.play("drive")
	game.call("_update_stage2_truck_hubcap_positions")
	if not _check(rear_hubcap.visible and front_hubcap.visible, "Both hubcaps must be visible during forward driving."): return
	for frame_index in range(rear_drive_positions.size()):
		truck_animation.frame = frame_index
		if not _check(rear_hubcap.position.distance_to(rear_drive_positions[frame_index]) < 0.01 and front_hubcap.position.distance_to(front_drive_positions[frame_index]) < 0.01, "Forward-driving hubcaps must remain at their authored local tire centres on frame " + str(frame_index) + "."): return
	var saved_rear_drive_position := rear_hubcap.position
	var saved_front_drive_position := front_hubcap.position
	game.call("_set_stage2_truck_steering_animation", 1.0, 0.0)
	if not _check(not rear_hubcap.visible and not front_hubcap.visible, "Both hubcaps must be hidden throughout the up-steering animation."): return
	truck_animation.frame = 2
	if not _check(rear_hubcap.position == saved_rear_drive_position and front_hubcap.position == saved_front_drive_position, "Steering frames must not reposition or animate the hidden hubcap overlays."): return
	game.call("_set_stage2_truck_steering_animation", 0.0, 1.0)
	if not _check(not rear_hubcap.visible and not front_hubcap.visible, "Both hubcaps must remain hidden throughout the down-steering animation."): return
	truck_animation.play("drive")
	truck_animation.scale = Vector2.ONE * float(game.get("stage2_truck_drive_scale"))
	game.call("_update_stage2_truck_hubcap_positions")
	if not _check(rear_hubcap.visible and front_hubcap.visible, "Both hubcaps must reappear when forward driving resumes."): return
	var saved_rear_local := rear_hubcap.position
	var saved_front_local := front_hubcap.position
	truck_animation.pause()
	game.set_physics_process(false)
	var saved_rear_global := rear_hubcap.global_position
	var saved_front_global := front_hubcap.global_position
	var saved_truck_position: Vector2 = driving_truck.position
	driving_truck.position += Vector2(12.0, -18.0)
	await get_tree().process_frame
	if not _check(rear_hubcap.global_position.distance_to(saved_rear_global + Vector2(12.0, -18.0)) < 0.1 and front_hubcap.global_position.distance_to(saved_front_global + Vector2(12.0, -18.0)) < 0.1, "Both child hubcaps must inherit truck movement without screen-space repositioning math."): return
	var rear_rotation_before := rear_hubcap.rotation
	var front_rotation_before := front_hubcap.rotation
	game.call("_process", 0.1)
	if not _check(rear_hubcap.rotation > rear_rotation_before and front_hubcap.rotation > front_rotation_before, "Both hubcaps must spin during the forward-driving sequence."): return
	game.call("_set_stage2_truck_steering_animation", 1.0, 0.0)
	rear_rotation_before = rear_hubcap.rotation
	front_rotation_before = front_hubcap.rotation
	game.call("_process", 0.1)
	if not _check(is_equal_approx(rear_hubcap.rotation, rear_rotation_before) and is_equal_approx(front_hubcap.rotation, front_rotation_before), "Hidden hubcaps must not continue spinning during steering."): return
	truck_animation.play("drive")
	truck_animation.scale = Vector2.ONE * float(game.get("stage2_truck_drive_scale"))
	game.call("_update_stage2_truck_hubcap_positions")
	driving_truck.position = saved_truck_position
	game.set_physics_process(true)
	if not _check(rear_hubcap.position == saved_rear_local and front_hubcap.position == saved_front_local, "Truck movement and hubcap rotation must not alter local tire-centre coordinates."): return
	truck_animation.play("drive")
	var truck_lane_bounds: Vector2 = game.call("_get_stage2_truck_lane_bounds", get_viewport().get_visible_rect().size.y)
	var viewport_height := get_viewport().get_visible_rect().size.y
	var road_half_depth := (0.995 - 0.925) * viewport_height * 0.5
	var expected_lane_shift := minf(10.0, maxf(0.0, road_half_depth - 6.0))
	if not _check(is_equal_approx(absf(truck_lane_bounds.x), expected_lane_shift) and is_equal_approx(truck_lane_bounds.y, expected_lane_shift), "Stage 2 truck lane travel must stay small, symmetric and safely inside the narrow asphalt strip."): return
	# A short screen tap must dispatch steering on touch-down; releasing the
	# finger immediately must not cancel the lane change.
	var stage_two_direction_buttons: Dictionary = game.get("direction_touch_buttons")
	var stage_two_up_button := stage_two_direction_buttons["move_up"] as Button
	var stage_two_down_button := stage_two_direction_buttons["move_down"] as Button
	var up_tap := InputEventScreenTouch.new()
	up_tap.index = 17
	up_tap.position = stage_two_up_button.get_global_rect().get_center()
	up_tap.pressed = true
	game.call("_input", up_tap)
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and String(truck_animation.animation) == "swerve_up" and is_equal_approx(float(game.get("stage2_drive_lane_target")), truck_lane_bounds.x), "A single UP touchscreen tap must immediately start the existing upward swerve and target the upper lane."): return
	up_tap.pressed = false
	game.call("_input", up_tap)
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and String(truck_animation.animation) == "swerve_up", "Releasing UP immediately after the tap must not cancel the upward swerve."): return
	game.call("_complete_stage2_truck_lane_shift")
	var down_tap := InputEventScreenTouch.new()
	down_tap.index = 18
	down_tap.position = stage_two_down_button.get_global_rect().get_center()
	down_tap.pressed = true
	game.call("_input", down_tap)
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and String(truck_animation.animation) == "swerve_down" and is_equal_approx(float(game.get("stage2_drive_lane_target")), truck_lane_bounds.y), "A single DOWN touchscreen tap must immediately start the existing downward swerve and target the lower lane."): return
	down_tap.pressed = false
	game.call("_input", down_tap)
	if not _check(bool(game.get("stage2_drive_lane_shift_active")) and String(truck_animation.animation) == "swerve_down", "Releasing DOWN immediately after the tap must not cancel the downward swerve."): return
	game.call("_complete_stage2_truck_lane_shift")
	game.call("_update_stage2_drive_clowns", 0.016)
	var road_contact_y := float(game.get("stage2_drive_base_y")) + 139.0
	if not _check(first_drive_clown_visual != null and first_drive_clown_visual.texture != null and str(first_drive_clown_visual.get("current_frame_key")).begins_with("clown_walk:") and bool(first_drive_clown_visual.get("walking")) and first_drive_clown_visual.position.x > driving_truck.position.x + 300.0 and first_drive_clown_visual.position.x < get_viewport().get_visible_rect().size.x and first_drive_clown_visual.position.y < get_viewport().get_visible_rect().size.y - 48.0 and absf((first_drive_clown_visual.position.y + float(first_drive_clown_visual.call("get_ground_contact_offset"))) - (road_contact_y + float(first_drive_clown.get("current_lane_offset", first_drive_clown["lane_offset"])))) < 1.0, "Stage 2 must visibly spawn an actual clown walk animation cell ahead of the truck on the road."): return
	var clown_stride_frame_before_scroll := int(first_drive_clown_visual.get("clown_walk_frame_index"))
	game.call("_update_stage2_drive_clowns", 0.2, 35.0)
	first_drive_clown_visual.call("_process", 0.016)
	var clown_stride_frame_after_scroll := int(first_drive_clown_visual.get("clown_walk_frame_index"))
	if not _check(clown_stride_frame_after_scroll > clown_stride_frame_before_scroll and str(first_drive_clown_visual.get("current_frame_key")).begins_with("clown_walk:"), "Stage 2 clown stride must advance from its current walk frame when the scrolling street carries it 35 horizontal pixels."): return
	# CharacterVisual updates its own transform every frame; this catches a
	# regression where a driving clown briefly appears, then snaps to (0, 0).
	await get_tree().process_frame
	var expected_clown_x := float(first_drive_clown["world_x"]) - float(game.get("stage2_drive_scroll"))
	var expected_clown_y := road_contact_y + float(first_drive_clown.get("current_lane_offset", first_drive_clown["lane_offset"])) - float(first_drive_clown_visual.call("get_ground_contact_offset"))
	if not _check(first_drive_clown_visual != null and first_drive_clown_visual.visible and first_drive_clown_visual.position.distance_to(Vector2(expected_clown_x, expected_clown_y)) < 1.0, "Stage 2 clown sprites must remain visible on the road after CharacterVisual processes its next frame."): return
	first_drive_clown["world_x"] = driving_truck.position.x + 304.0 + float(game.get("stage2_drive_scroll")) + 50.0
	first_drive_clown["lane_offset"] = float(game.get("stage2_drive_lane"))
	first_drive_clown["current_lane_offset"] = float(game.get("stage2_drive_lane"))
	first_drive_clown["elapsed"] = 0.0
	first_drive_clown["attacking"] = false
	first_drive_clown["attack_elapsed"] = 0.0
	first_drive_clown["attack_cooldown"] = 0.0
	stage_two_clowns[0] = first_drive_clown
	game.call("_update_stage2_drive_clowns", 0.016)
	var attack_lunge_base: Vector2 = first_drive_clown_visual.get("base_position")
	var expected_attack_screen_x := float(first_drive_clown["world_x"]) - float(game.get("stage2_drive_scroll"))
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
	game.call("_finish_stage2_driving_sequence")
	await get_tree().create_timer(1.2).timeout
	var street_three_cinematic := game.get("stage2_street3_cinematic_layer") as CanvasLayer
	var street_three_video := street_three_cinematic.find_child("StageTwoStreetThreeVideo", true, false) as VideoStreamPlayer if street_three_cinematic != null else null
	if not _check(not bool(game.get("stage2_driving_active")) and street_three_cinematic != null and street_three_cinematic.name == "StageTwoStreetThreeCinematic" and street_three_video != null and street_three_video.stream != null and street_three_video.stream.resource_path == "res://videos/stage2_street3_cinematic.ogv" and game.get("map_layer") == null, "Reaching Golden Variety at the end of Street 3 must play the uploaded cinematic before returning to Mission Select."): return
	if not _check(bool(game.get("stage2_mission_two_preload_started")) and not bool(game.get("stage2_mission_two_preload_ready")) and game.get("stage2_mission_two_panorama") == null and game.get("stage2_drive_hud") != null and game.get("stage2_truck_layer") != null and game.get("stage2_menu_layer") != null, "The cinematic must prepare lightweight controls, menu and truck while deferring the five-image panorama and enemy wave."): return
	var lightweight_wait_frames := 0
	while not bool(game.get("stage2_mission_two_lightweight_ready")) and lightweight_wait_frames < 120:
		await get_tree().process_frame
		lightweight_wait_frames += 1
	var preloaded_mission_two_hud := game.get("stage2_drive_hud") as CanvasLayer
	var preloaded_mission_two_truck := game.get("stage2_truck_layer") as CanvasLayer
	var preloaded_mission_two_menu := game.get("stage2_menu_layer") as CanvasLayer
	print("[MISSION 2 SMOKE] lightweight_ready=", game.get("stage2_mission_two_lightweight_ready"),
		" preload_started=", game.get("stage2_mission_two_preload_started"),
		" mission=", game.get("stage2_current_mission"),
		" panorama_null=", game.get("stage2_mission_two_panorama") == null,
		" hud_valid_hidden=", preloaded_mission_two_hud != null and not preloaded_mission_two_hud.visible,
		" truck_valid_hidden=", preloaded_mission_two_truck != null and not preloaded_mission_two_truck.visible,
		" menu_valid_hidden=", preloaded_mission_two_menu != null and not preloaded_mission_two_menu.visible,
		" clown_layer_null=", game.get("stage2_drive_clown_layer") == null,
		" warmup_layer_valid=", is_instance_valid(game.get("stage2_enemy_sprite_warmup_layer")))
	if not _check(bool(game.get("stage2_mission_two_lightweight_ready")), "Mission Two lightweight readiness flag was not set after the cinematic preload."): return
	if not _check(bool(game.get("stage2_mission_two_preload_started")), "Mission Two cinematic preload was not marked as started."): return
	if not _check(int(game.get("stage2_current_mission")) == 2, "The staged preload did not select Mission Two."): return
	if not _check(game.get("stage2_mission_two_panorama") == null, "The large Woodlawn panorama must remain deferred until the briefing."): return
	if not _check(preloaded_mission_two_hud != null and not preloaded_mission_two_hud.visible, "Mission Two controls must be prepared but hidden during the cinematic."): return
	if not _check(preloaded_mission_two_truck != null and not preloaded_mission_two_truck.visible, "Mission Two truck must be prepared but hidden during the cinematic."): return
	if not _check(preloaded_mission_two_menu != null and not preloaded_mission_two_menu.visible, "Mission Two menu must be prepared but hidden during the cinematic."): return
	if not _check(game.get("stage2_drive_clown_layer") == null, "The full panorama-dependent clown wave must remain deferred until the briefing."): return
	if not _check(is_instance_valid(game.get("stage2_enemy_sprite_warmup_layer")), "The lightweight clown sprite warm-up layer must remain available after the cinematic preload."): return
