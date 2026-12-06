extends Node2D

const TITLE_IMAGE := preload("res://images/Gemini_Generated_Image_p080dtp080dtp080.jpeg")
const TITLE_MUSIC := preload("res://images/02 - Title Theme.wav")
const TITLE_CLICK_SOUND := preload("res://images/freesound_community-game-start-6104.mp3")
const TITLE_SCREEN_VOICE := preload("res://images/title_screen_voice.mp3")
const DEATH_SCREEN_IMAGE := preload("res://images/image_df287ed.jpg")
const DEATH_SOUND := preload("res://images/death.mp3")
const DEATH_SCREEN_MUSIC := preload("res://images/18. 'Till I Collapse.mp3")
const TITLE_MUSIC_VOLUME_DB := -18.0
const INTRO_IMAGES: Array[Texture2D] = [
	preload("res://images/intro_assets/Intro1.jpg"),
	preload("res://images/intro_assets/Intro2.jpg"),
	preload("res://images/intro_assets/Intro3.jpg"),
	preload("res://images/intro_assets/Intro4.jpg"),
	preload("res://images/intro_assets/Intro5.jpeg")
]
const INTRO_MUSIC := preload("res://images/intro_assets/01 Intro.mp3")
const INTRO_TRACK_DURATION := 81.690256
const INTRO_SLIDE_DURATION := INTRO_TRACK_DURATION / 5.0
const INTRO_TRANSITION_DURATION := 1.18
const TITLE_CLICK_VOLUME_DB := -2.0
const MAP_IMAGE := preload("res://images/stage 1 map.jpeg")
const STAGE_TWO_MAP_IMAGE := preload("res://images/Stage 2 map.jpg")
const STAGE2_STREET_1 := preload("res://images/Street 1.jpg")
const STAGE2_STREET_2 := preload("res://images/Street 2.jpg")
const STAGE2_STREET_3 := preload("res://images/Street 3.jpg")
const STAGE2_STREET3_CINEMATIC := preload("res://videos/stage2_street3_cinematic.ogv")
const STAGE2_DRIVING_MUSIC := preload("res://images/The Offspring - Smash - The Offspring - Bad Habit.mp3")
const STAGE2_DRIVING_MUSIC_DURATION := 80.0
const STAGE2_DRIVING_MUSIC_CINEMATIC_VOLUME_DB := -15.0
const STAGE_SELECT_IMAGE := preload("res://images/stage select screen.jpeg")
const MAP_CHECKPOINT_MARKER := preload("res://images/map_checkpoint_x.svg")
const MAP_MUSIC := preload("res://images/28. Holy Sanctuary.wav")
const STAGE_ONE_MUSIC := preload("res://images/7. Soldier.mp3")
const STAGE_ONE_MUSIC_VOLUME_DB := -15.0
const INTRO_MUSIC_VOLUME_DB := -9.09
const MAP_CLICK_SOUND := preload("res://images/sword-shine.mp3")
const SLINGSHOT_PICKUP_IMAGE := preload("res://images/pngtree-slingshot-tool-childhood-toy-png-image_3901241.jpg")
const BAGGY_PICKUP_IMAGE := preload("res://images/polyethylene-bag-dose-cocaine-concept-260nw-1056752228.jpg")
const SIX_BRICK_PICKUP_IMAGE := preload("res://images/six_brick_stash_source.jpg")
const BRICK_COKE_NOTICE_IMAGE := preload("res://images/Gemini_Generated_Image_mnuc8bmnuc8bmnuc.jpeg")
const BAGGY_NOTICE_IMAGE := preload("res://images/image_108a4396.jpg")
const BAGGY_CLOSE_SOUND := preload("res://images/long sniff.mp3")
const SLINGSHOT_NOTICE_IMAGE := preload("res://images/slingshot_notice.png")
const SLINGSHOT_FIRE_SOUND := preload("res://images/freesound_community-ricochet-4-101446.mp3")
const ITEM_COLLECTED_SOUND := preload("res://images/alexis_gaming_cam-item-collected-1-367087.mp3")
const STAGE_ONE_IMAGE := preload("res://images/image_a06e5bc7.jpg")
const STAGE_ONE_CUTSCENE_IMAGE := preload("res://images/stage1_cutscene/cutscene stage 1.jpeg")
const STAGE_ONE_CUTSCENE_AUDIO := preload("res://images/stage1_cutscene/John game intro.mp3")
const STAGE_ONE_CUTSCENE_DIALOGUE := "Welland's a sweaty demon orgy and the big top's burning—so clench up, cocksuckers, because I'm turning this whole circus into a fucking bloodbath."
const STAGE_TWO_OPENING_CUTSCENE_DIALOGUE := "Alright listen up, Johnny, strap your fuckin' tits down tight and grab a handle 'cause this piece-of-shit rig ain't gonna drive itself—and neither am I when I'm this fuckin' blazed! We're barrel-rollin' straight toward Toke Cannabis to link up with Al, and if you think the road's gonna be smooth, you're out of your goddamn mind. Hold onto your balls, hold onto your beer, and lock those man-tits in place before I send us airborne over every pothole in town—this ride's about to get fuckin' bumpy!"
const POST_BOSS_PHONE_SCENE_JOHNNY := preload("res://images/john_gil_cinematic/scene 1.jpeg")
const MATTIJUANA_VICTORY_IMAGE := preload("res://images/Gemini_Generated_Image_p5koerp5koerp5ko.jpeg")
const MATTIJUANA_VICTORY_AUDIO := preload("res://images/junkie bitch.mp3")
const MATTIJUANA_VICTORY_DIALOGUE := "Looks like you're the one who just got smoked like some cheap soggy wet sock weed, Mattijuana—I beat your ass so hard your mom's gonna feel the contact high. Now roll yourself up into a ditch and cry about it, bitch, 'cause the only thing that got lit today is your sorry fucking junkie ass you lil bitch!"
const POST_BOSS_PHONE_SCENE_SPLIT := preload("res://images/john_gil_cinematic/scene 2.jpeg")
const POST_BOSS_PHONE_RING := preload("res://images/john_gil_cinematic/1 ringing phone.mp3")
const POST_BOSS_PHONE_GIL_ANSWER := preload("res://images/john_gil_cinematic/2 Gil phone answer.mp3")
const POST_BOSS_PHONE_JOHNNY_LINE := preload("res://images/john_gil_cinematic/3 Johnny Phone.mp3")
const POST_BOSS_PHONE_GIL_REPLY := preload("res://images/john_gil_cinematic/4 Gil Phone.mp3")
const STREET_PANORAMA_IMAGE := preload("res://images/image_54ce9940.jpg")
const MCRAE_FORWARD_IMAGE := preload("res://images/Gemini_Generated_Image_q2lkc6q2lkc6q2lk.jpeg")
const NEWLEAF_FORWARD_IMAGE := preload("res://images/Gemini_Generated_Image_qkfscoqkfscoqkfs.jpeg")
const MCRAE_PANORAMA_IMAGE := preload("res://images/Gemini_Generated_Image_sa7xzcsa7xzcsa7x.jpeg")
const LEASIDE_FORWARD_IMAGE := preload("res://images/image_5ebbc907.jpg")
const LEASIDE_PANORAMA_IMAGE := preload("res://images/image_928e623e.jpg")
const WOODLAWN_BRIEFING_IMAGE := preload("res://images/Gemini_Generated_Image_hk86sthk86sthk86.jpeg")
const WOODLAWN_PARK_IMAGE := preload("res://images/image_4e2da26f.jpg")
const WOODLAWN_PLAYGROUND_BRIEFING_IMAGE := preload("res://images/Gemini_Generated_Image_glbu70glbu70glbu.jpeg")
const WOODLAWN_PLAYGROUND_IMAGE := preload("res://images/Gemini_Generated_Image_pn9mnhpn9mnhpn9m.jpeg")
const ENVIRONMENTAL_ATMOSPHERE := preload("res://scripts/environmental_atmosphere.gd")
const MISSION_SELECT_ATMOSPHERE := preload("res://scripts/mission_select_atmosphere.gd")
const CHARACTER_VISUAL := preload("res://scripts/character_visual.gd")
const FIGHTER_BASE := preload("res://scripts/fighter_base.gd")
const DAVY_VISUAL := preload("res://scripts/davy_jones_visual.gd")
const DAVY_HEALTH_BAR := preload("res://scripts/davy_boss_health_bar.gd")
const DAVY_BOSS_MUSIC := preload("res://images/01 - Falling Apart (Prologue).ogg")
const MATTIJUANA_BOSS_MUSIC := preload("res://images/10_Angel With The Scabbed Wings.mp3")
const MATTIJUANA_INTRO_VOICE := preload("res://images/ElevenLabs_2026-11-25T21_47_21_Angry Rob_pvc_s50_sim75_v4.mp3")
const MATTIJUANA_VISUAL := preload("res://scripts/mattijuana_visual.gd")
const MATTIJUANA_HUMAN_VISUAL := preload("res://scripts/mattijuana_human_visual.gd")
const MATTIJUANA_JOINT_VISUAL := preload("res://scripts/mattijuana_joint_visual.gd")
const MATTIJUANA_TRANSFORM_VISUAL := preload("res://scripts/mattijuana_transform_visual.gd")
const MATTIJUANA_MONSTER_VISUAL := preload("res://scripts/mattijuana_monster_visual.gd")
const MATTIJUANA_MONSTER_FIRE_VISUAL := preload("res://scripts/mattijuana_monster_fire_visual.gd")
const MATTIJUANA_MONSTER_TRANSFORM_VISUAL := preload("res://scripts/mattijuana_monster_transform_visual.gd")
const MATTIJUANA_HEALTH_BAR := preload("res://scripts/davy_boss_health_bar.gd")
const DAVY_INTRO_VOICE := preload("res://images/Davy Jones.mp3")
const DAVY_BOSS_MUSIC_VOLUME_DB := -11.0
const DAVY_DIALOGUE_MUSIC_VOLUME_DB := -23.0
const SAVE_PATH := "user://dorval_save.cfg"
const MUSIC_RATE := 22050
const BRIEFING_DISPLAY_SECONDS := 4.5
const PLAYER_DEPTH_MIN := 420.0
const PLAYER_DEPTH_MAX := 540.0
var world_end := 0.0
var stage2_driving_active := false
var stage2_drive_scroll := 0.0
var stage2_drive_lane := 0.0
var stage2_drive_speed := 185.0
var stage2_blended_panorama: Texture2D
var stage2_drive_hud: CanvasLayer
var stage2_truck_layer: CanvasLayer
var stage2_truck_root: Control
var stage2_drive_base_y := 0.0
var stage2_drive_exit_started := false
var stage2_driving_music_player: AudioStreamPlayer
var stage2_driving_music_elapsed := 0.0
var stage2_driving_music_active := false
var stage2_street3_cinematic_layer: CanvasLayer
const STAGE2_ROAD_TOP_RATIO := 0.925
const STAGE2_ROAD_BOTTOM_RATIO := 0.995
const STAGE2_TRUCK_WHEEL_CONTACT_Y := 139.0
const STAGE2_ROAD_EDGE_MARGIN := 6.0
var current_street := "NEWLEAF CRESCENT"
var street_transition_active := false
var awaiting_leaside_briefing := false
var active_save_slot := -1
var active_slot_unlocked_leaside := false
var active_slot_unlocked_mcrae := false
var active_slot_unlocked_newleaf_checkpoint := false
var active_slot_unlocked_woodlawn_checkpoint := false
var active_slot_unlocked_woodlawn_park_checkpoint := false
var active_slot_unlocked_stage2 := false
var active_stage_id := "woodlawn_suburbs"
var active_slot_area := "Newleaf Crescent"
var save_slot_layer: CanvasLayer
var stage_select_layer: CanvasLayer
var overwrite_slot_pending := -1

class IntroFlameSpinner extends Control:
	var spin_angle := 0.0

	func _process(delta: float) -> void:
		spin_angle = fposmod(spin_angle + delta * 3.8, TAU)
		queue_redraw()

	func _draw() -> void:
		var center := size * 0.5
		# A rotating broken ring of tapered ember/flame shapes reads as a
		# small fiery loading wheel rather than a static icon.
		for i in range(12):
			var angle := spin_angle + float(i) * TAU / 12.0
			var radius := 13.0
			var points := PackedVector2Array([
				Vector2(0.0, -radius - 7.0),
				Vector2(-4.0, -radius - 1.0),
				Vector2(-3.0, -radius + 5.0),
				Vector2(0.0, -radius + 2.0),
				Vector2(3.0, -radius + 5.0),
				Vector2(4.0, -radius - 1.0)
			])
			var rotated := PackedVector2Array()
			for point in points:
				rotated.append(center + point.rotated(angle))
			var strength := 0.38 + 0.62 * (float(i) / 11.0)
			var ember := Color("#ff4b12").lerp(Color("#ffd36a"), float(i) / 11.0)
			ember.a = strength
			draw_colored_polygon(rotated, ember)
		draw_arc(center, 9.0, spin_angle, spin_angle + TAU * 0.72, 32, Color(1.0, 0.31, 0.035, 0.72), 2.0, true)


class HeartMeter extends Control:
	var health := 5
	var lives := 3
	var bonus_heart := false

	func _draw() -> void:
		# The bonus heart occupies the far-left cell; the standard five shift right.
		var heart_count := 6 if bonus_heart else 5
		for i in range(heart_count):
			var x := float(i) * 38.0
			var points := PackedVector2Array([
				Vector2(x + 14, 34), Vector2(x + 3, 23),
				Vector2(x, 17), Vector2(x, 10), Vector2(x + 3, 4),
				Vector2(x + 8, 2), Vector2(x + 14, 7),
				Vector2(x + 20, 2), Vector2(x + 25, 4),
				Vector2(x + 28, 10), Vector2(x + 28, 17),
				Vector2(x + 25, 23)
			])
			var closed := points.duplicate()
			closed.append(points[0])
			# Only living hearts are drawn. Empty slots are completely transparent,
			# so each enemy hit visibly removes one solid red heart.
			if i >= health:
				continue
			draw_colored_polygon(points, Color("#f20d32"))
			draw_polyline(closed, Color("#ff6378"), 2.0, true)
			draw_line(Vector2(x + 6, 9), Vector2(x + 10, 6), Color("#ff9aa8"), 1.5, true)
		# Lives are displayed directly below the heart cells.
		draw_string(ThemeDB.fallback_font, Vector2(4, 66), "X %d" % lives, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color("#fff4d5"))


var player: CharacterBody2D
var rivals: Array[CharacterBody2D] = []
var davy_boss: CharacterBody2D
var davy_boss_active := false
var davy_boss_defeated := false
var davy_boss_state := "inactive"
var davy_boss_health := 20
var davy_boss_phase := 1
var davy_boss_intro_timer := 0.0
var davy_boss_handoff_timer := 0.0
var davy_boss_attack_cooldown := 1.1
var davy_boss_attack_timer := 0.0
var davy_boss_attack_hit_done := false
var davy_boss_dialogue_layer: CanvasLayer
var davy_boss_health_bar: Node2D
var davy_voice_player: AudioStreamPlayer
var mattijuana_boss: Node2D
var mattijuana_boss_visual: Sprite2D
var mattijuana_boss_active := false
var mattijuana_boss_state := "inactive"
var mattijuana_dialogue_layer: CanvasLayer
var mattijuana_voice_player: AudioStreamPlayer
var mattijuana_health_bar: Node2D
var mattijuana_health := 10
var mattijuana_phase := 1
var mattijuana_attack_cooldown := 1.4
var mattijuana_fire_cooldown := 2.8
var mattijuana_defeated := false
var davy_saved_music_stream: AudioStream
var davy_saved_music_position := 0.0
var davy_saved_music_volume_db := -15.0
var neighborhood_houses: Array[Dictionary] = []
var street_panorama: Texture2D
var game_started := false
var hud: CanvasLayer
var mission_label: Label
var location_label: Label
var notice_label: Label
var health_label: Control
var player_health := 5
var player_bonus_heart := false
var player_lives := 3
var game_over_pending := false
var resurrection_restart_pending := false
var player_invulnerable := 0.0
var player_recovery_active := false
var player_recovery_timer := 0.0
var player_recovery_pulse_timer := 0.0
var title_layer: CanvasLayer
var title_sting_player: AudioStreamPlayer
var intro_layer: CanvasLayer
var intro_audio_player: AudioStreamPlayer
var intro_image_current: TextureRect
var intro_image_next: TextureRect
var intro_transition_flare: ColorRect
var intro_progress_fill: ColorRectvar intro_active := false
var intro_elapsed := 0.0
var intro_image_index := -1
var map_layer: CanvasLayer
var death_layer: CanvasLayer
var splash_layer: CanvasLayer
var stage_two_cutscene_layer: CanvasLayer
var stage_two_cutscene_audio_player: AudioStreamPlayer
var stage_one_cutscene_layer: CanvasLayer
var stage_one_cutscene_audio_player: AudioStreamPlayer
var stage_one_cutscene_active := false
var post_boss_phone_cinematic_active := false
var post_boss_phone_cinematic_layer: CanvasLayer
var post_boss_phone_audio_player: AudioStreamPlayer
var music_player: AudioStreamPlayer
var sfx_player: AudioStreamPlayer
var baggy_close_player: AudioStreamPlayer
var baggy_close_sound_active := false
var baggy_saved_music_volume_db := 0.0
var baggy_music_volume_saved := false
var attack_cooldown := 0.0
var combo_step := 0
var combo_timer := 0.0
var save_timer := 0.0
var notice_timer := 0.0
var hitstop_active := false
var has_slingshot := false
var slingshot_pickup: Sprite2D
var baggy_pickup: Sprite2D
var brick_stash_pickup: Sprite2D
var baggy_notice: Control
var brick_coke_notice: Control
var brick_coke_notice_texture: Texture2D
var slingshot_notice: Control
var horror_atmosphere: Node2D
var slingshot_projectiles: Array[Dictionary] = []
var slingshot_cooldown := 0.0
var slingshot_shoot_button: Button
var direction_touch_buttons: Dictionary = {}
var touch_direction_by_finger: Dictionary = {}

func _ready() -> void:
	# Prepare the Brick of Coke popup artwork before gameplay so collection never
	# has to run a full-image background-removal pass mid-frame.
	brick_coke_notice_texture = _make_brick_stash_pickup_texture(BRICK_COKE_NOTICE_IMAGE)
	_setup_inputs()
	_generate_neighborhood()
	_build_street_panorama()
	sfx_player = AudioStreamPlayer.new()
	sfx_player.volume_db = -7.0
	add_child(sfx_player)
	baggy_close_player = AudioStreamPlayer.new()
	baggy_close_player.name = "BaggyNotificationCloseSound"
	baggy_close_player.stream = BAGGY_CLOSE_SOUND
	baggy_close_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(baggy_close_player)
	baggy_close_player.finished.connect(_on_baggy_close_sound_finished)
	_start_title_music()
	_show_title()
	_play_title_screen_voice_once()

func _setup_inputs() -> void:
	var keys := {
		"move_left": [KEY_A, KEY_LEFT],
		"move_right": [KEY_D, KEY_RIGHT],
		"move_up": [KEY_W, KEY_UP],
		"move_down": [KEY_S, KEY_DOWN],
		"attack": [KEY_SPACE, KEY_J],
		"fire_slingshot": [KEY_K, KEY_F]
	}
	for action in keys:
		if not InputMap.has_action(action):
			InputMap.add_action(action)
		for keycode in keys[action]:
			var event := InputEventKey.new()
			event.physical_keycode = keycode
			InputMap.action_add_event(action, event)

func _input(event: InputEvent) -> void:
	# Track each touchscreen finger independently so simultaneous movement
	# presses remain continuous instead of relying on simulated InputMap taps.
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			_set_touch_direction(touch.index, touch.position)
		else:
			touch_direction_by_finger.erase(touch.index)
	elif event is InputEventScreenDrag:
		var drag := event as InputEventScreenDrag
		_set_touch_direction(drag.index, drag.position)

func _set_touch_direction(finger: int, point: Vector2) -> void:
	for action in direction_touch_buttons:
		var button := direction_touch_buttons[action] as Button
		if is_instance_valid(button) and button.get_global_rect().has_point(point):
			touch_direction_by_finger[finger] = action
			return
	touch_direction_by_finger.erase(finger)

func _touch_direction_strength(action: String) -> float:
	for held_action in touch_direction_by_finger.values():
		if str(held_action) == action:
			return 1.0
	return 0.0

func _clear_touch_directions() -> void:
	touch_direction_by_finger.clear()

func _start_title_music() -> void:
	music_player = AudioStreamPlayer.new()
	music_player.stream = TITLE_MUSIC
	music_player.volume_db = TITLE_MUSIC_VOLUME_DB
	add_child(music_player)
	music_player.finished.connect(func() -> void:
		if not game_started and is_instance_valid(title_layer):
			music_player.play()
	)
	music_player.play()

func _play_title_screen_voice_once() -> void:
	# The title sting is a one-shot intro, independent of the looping title theme.
	# It is started only from _ready(), so returning to the title screen later
	# in the same app session does not replay the voiceover.
	if is_instance_valid(title_sting_player):
		return
	title_sting_player = AudioStreamPlayer.new()
	title_sting_player.name = "TitleScreenVoiceoverPlayer"
	title_sting_player.stream = TITLE_SCREEN_VOICE
	title_sting_player.volume_db = 0.0
	add_child(title_sting_player)
	title_sting_player.play()

func _restart_title_music() -> void:
	# Reuse the existing player so the title loop's finished callback remains
	# connected, while restarting the title theme from its opening beat.
	if not is_instance_valid(music_player):
		_start_title_music()
		return
	music_player.stream = TITLE_MUSIC
	music_player.volume_db = TITLE_MUSIC_VOLUME_DB
	music_player.play()

func _make_title_music() -> AudioStreamWAV:
	var melody := [659.25, 783.99, 987.77, 783.99, 659.25, 523.25, 587.33, 659.25,
		783.99, 987.77, 1174.66, 987.77, 783.99, 659.25, 587.33, 523.25,
		659.25, 783.99, 987.77, 1318.51, 1174.66, 987.77, 783.99, 659.25,
		587.33, 659.25, 783.99, 587.33, 523.25, 587.33, 659.25, 523.25]
	var note_duration := 0.18
	var total_samples := int(float(melody.size()) * note_duration * MUSIC_RATE)
	var pcm := PackedByteArray()
	pcm.resize(total_samples * 2)
	for i in range(total_samples):
		var time := float(i) / MUSIC_RATE
		var note_index := int(time / note_duration) % melody.size()
		var note_time := fposmod(time, note_duration)
		var lead_phase := fposmod(time * melody[note_index], 1.0)
		var lead := 0.13 if lead_phase < 0.5 else -0.13
		var bass_frequency := 110.0 if int(note_index / 4) % 2 == 0 else 146.83
		var bass_phase := fposmod(time * bass_frequency, 1.0)
		var bass := 0.075 if bass_phase < 0.5 else -0.075
		var envelope := minf(1.0, note_time * 45.0) * (0.82 - 0.25 * note_time / note_duration)
		var sample := clampf((lead * envelope) + bass, -0.8, 0.8)
		pcm.encode_s16(i * 2, int(sample * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = MUSIC_RATE
	wav.stereo = false
	wav.data = pcm
	wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wav.loop_begin = 0
	wav.loop_end = total_samples
	return wav

func _make_level_music() -> AudioStreamWAV:
	var melody := [523.25, 659.25, 783.99, 659.25, 587.33, 698.46, 880.0, 698.46,
		523.25, 659.25, 783.99, 987.77, 880.0, 783.99, 659.25, 587.33,
		523.25, 587.33, 659.25, 783.99, 880.0, 783.99, 659.25, 587.33,
		523.25, 659.25, 783.99, 880.0, 783.99, 659.25, 587.33, 523.25]
	var bass_roots := [98.0, 110.0, 130.81, 116.54]
	var note_duration := 0.16
	var total_samples := int(float(melody.size()) * note_duration * MUSIC_RATE)
	var pcm := PackedByteArray()
	pcm.resize(total_samples * 2)
	for i in range(total_samples):
		var time := float(i) / MUSIC_RATE
		var note_index := int(time / note_duration) % melody.size()
		var note_time := fposmod(time, note_duration)
		var lead_phase := fposmod(time * melody[note_index], 1.0)
		var lead := 0.12 if lead_phase < 0.5 else -0.12
		var bass_frequency: float = bass_roots[int(note_index / 8) % bass_roots.size()]
		var bass_phase := fposmod(time * bass_frequency, 1.0)
		var bass := 0.055 if bass_phase < 0.5 else -0.055
		var envelope := minf(1.0, note_time * 42.0) * (0.9 - 0.28 * note_time / note_duration)
		var sample := clampf((lead * envelope) + bass, -0.8, 0.8)
		pcm.encode_s16(i * 2, int(sample * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = MUSIC_RATE
	wav.stereo = false
	wav.data = pcm
	wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
	wav.loop_begin = 0
	wav.loop_end = total_samples
	return wav

func _play_sfx(frequency: float, duration: float, amplitude: float) -> void:
	if sfx_player == null:
		return
	var sample_count := int(MUSIC_RATE * duration)
	var pcm := PackedByteArray()
	pcm.resize(sample_count * 2)
	for i in range(sample_count):
		var progress := float(i) / float(sample_count)
		var time := float(i) / MUSIC_RATE
		var current_frequency := frequency * (1.0 - 0.28 * progress)
		var phase := fposmod(time * current_frequency, 1.0)
		var wave := amplitude if phase < 0.5 else -amplitude
		var envelope := (1.0 - progress) * (1.0 - progress)
		pcm.encode_s16(i * 2, int(wave * envelope * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = MUSIC_RATE
	wav.stereo = false
	wav.data = pcm
	sfx_player.stream = wav
	sfx_player.play()

func _slot_section(slot_index: int) -> String:
	return "slot_%d" % (slot_index + 1)

func _slot_exists(cfg: ConfigFile, slot_index: int) -> bool:
	return bool(cfg.get_value(_slot_section(slot_index), "available", false))

func _migrate_legacy_save(cfg: ConfigFile) -> void:
	if bool(cfg.get_value("save", "available", false)) and not _slot_exists(cfg, 0):
		cfg.set_value("slot_1", "available", true)
		cfg.set_value("slot_1", "has_slingshot", bool(cfg.get_value("save", "has_slingshot", false)))
		cfg.set_value("slot_1", "unlocked_leaside", true)
		cfg.set_value("slot_1", "area", "Leaside Drive")
		cfg.set_value("slot_1", "player_x", float(cfg.get_value("save", "player_x", 0.0)))
		cfg.set_value("slot_1", "player_y", float(cfg.get_value("save", "player_y", 0.0)))
		cfg.save(SAVE_PATH)

func _has_save() -> bool:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return false
	_migrate_legacy_save(cfg)
	for i in range(3):
		if _slot_exists(cfg, i):			return true
	return false

func _first_empty_save_slot() -> int:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return 0
	_migrate_legacy_save(cfg)
	for i in range(3):
		if not _slot_exists(cfg, i):
			return i
	return -1

func _corrected_area_spelling(area: String) -> String:
	# McCrae is the correct player-facing spelling; keep legacy saves readable.
	# Internal street IDs intentionally retain their existing names.
	return area.replace("McRae", "McCrae").replace("McRAE", "McCRAE")

func _slot_summary(cfg: ConfigFile, slot_index: int) -> String:
	if not _slot_exists(cfg, slot_index):
		return "EMPTY SLOT"
	var section := _slot_section(slot_index)
	var saved_area := str(cfg.get_value(section, "area", "Newleaf Crescent"))
	return "LATEST AREA: " + _corrected_area_spelling(saved_area)

func _show_title() -> void:
	queue_redraw()
	title_layer = CanvasLayer.new()
	add_child(title_layer)

	# Scale the original artwork uniformly until it covers the display.
	# Keep the source aspect ratio and let the viewport clip the small excess;
	# no blurred, stretched, or artificial side-fill is drawn.
	var viewport_size := get_viewport_rect().size
	var source_ratio := float(TITLE_IMAGE.get_width()) / float(TITLE_IMAGE.get_height())
	var viewport_ratio := viewport_size.x / maxf(viewport_size.y, 1.0)
	var art_size := viewport_size
	if viewport_ratio > source_ratio:
		art_size.y = viewport_size.x / source_ratio
	else:
		art_size.x = viewport_size.y * source_ratio
	var art_rect := Rect2((viewport_size - art_size) * 0.5, art_size)

	var title_art := TextureRect.new()
	title_art.name = "TitleArtwork"
	title_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	title_art.custom_minimum_size = Vector2.ZERO
	title_art.texture = TITLE_IMAGE
	title_art.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
	title_art.position = art_rect.position
	title_art.size = art_rect.size
	title_art.stretch_mode = TextureRect.STRETCH_SCALE
	title_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	title_layer.add_child(title_art)

	# Fine drifting smoke softens the scene edges; the separate additive light
	# pass gives the moon, Ferris wheel and fire-lit ground a restrained light spill.
	var title_haze := ColorRect.new()
	title_haze.name = "TitleAtmosphericHaze"
	title_haze.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	title_haze.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var haze_shader := Shader.new()
	haze_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
void fragment() {
	vec2 uv = UV;
	float t = TIME;
	float broad = sin(uv.x * 5.4 - t * 0.075 + sin(uv.y * 5.8 + t * 0.035) * 0.82);
	float fine = sin(uv.x * 11.0 + t * 0.052 + sin(uv.y * 8.0 - t * 0.028) * 0.55);
	float wisps = 0.5 + broad * 0.30 + fine * 0.20;
	float lower_bank = smoothstep(0.53, 0.96, uv.y);
	float side_bank = smoothstep(0.02, 0.28, uv.x) * (1.0 - smoothstep(0.72, 0.99, uv.x));
	float haze = lower_bank * (0.035 + smoothstep(0.22, 0.82, wisps) * 0.065);
	haze += (1.0 - side_bank) * smoothstep(0.58, 0.96, uv.y) * 0.035;
	float upper_smoke = exp(-pow((uv.y - (0.39 + sin(uv.x * 5.0 - t * 0.04) * 0.025)) * 16.0, 2.0));
	haze += upper_smoke * (0.012 + wisps * 0.012);
	COLOR = vec4(vec3(0.42, 0.49, 0.62), clamp(haze, 0.0, 0.12));
}
"""
	var haze_material := ShaderMaterial.new()
	haze_material.shader = haze_shader
	title_haze.material = haze_material
	title_layer.add_child(title_haze)

	var practical_glow := ColorRect.new()
	practical_glow.name = "TitlePracticalLightSpill"
	practical_glow.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	practical_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var practical_shader := Shader.new()
	practical_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
	vec2 uv = UV;
	float moon = exp(-length((uv - vec2(0.690, 0.105)) * vec2(8.0, 10.0)) * 2.2) * 0.12;
	float wheel = exp(-length((uv - vec2(0.755, 0.355)) * vec2(11.0, 8.0)) * 2.0) * 0.10;
	float ground = exp(-length((uv - vec2(0.50, 0.86)) * vec2(4.2, 8.0)) * 2.1) * (0.07 + 0.025 * sin(TIME * 2.4));
	float flicker = 0.90 + 0.07 * sin(TIME * 5.1) + 0.03 * sin(TIME * 11.7);
	vec3 cool = vec3(0.36, 0.52, 0.78) * moon;
	vec3 amber = vec3(1.0, 0.34, 0.075) * (wheel + ground) * flicker;
	COLOR = vec4(cool + amber, clamp(moon + wheel + ground, 0.0, 0.22));
}
"""
	var practical_material := ShaderMaterial.new()
	practical_material.shader = practical_shader
	practical_glow.material = practical_material
	title_layer.add_child(practical_glow)

	# A sampled amber aura follows the gold lettering in the supplied title artwork,
	# gently illuminating the actual letter strokes without washing out the logo.
	var logo_glow := ColorRect.new()
	logo_glow.name = "TitleLogoFireGlow"
	logo_glow.position = art_rect.position
	logo_glow.size = art_rect.size
	logo_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var logo_shader := Shader.new()
	logo_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
uniform sampler2D title_texture : source_color;
float gold_mask(vec3 sample_color) {
	float warm = smoothstep(0.08, 0.28, sample_color.r - sample_color.b);
	float bright = smoothstep(0.24, 0.48, sample_color.r);
	float gold = smoothstep(0.16, 0.40, sample_color.g);
	return warm * bright * gold;
}
void fragment() {
	vec2 px = vec2(1.0 / 1584.0, 1.0 / 672.0);
	vec3 center = texture(title_texture, UV).rgb;
	float core = gold_mask(center);
	float aura = 0.0;
	aura = max(aura, gold_mask(texture(title_texture, UV + vec2(px.x * 3.0, 0.0)).rgb));
	aura = max(aura, gold_mask(texture(title_texture, UV - vec2(px.x * 3.0, 0.0)).rgb));
	aura = max(aura, gold_mask(texture(title_texture, UV + vec2(0.0, px.y * 3.0)).rgb));
	aura = max(aura, gold_mask(texture(title_texture, UV - vec2(0.0, px.y * 3.0)).rgb));
	aura = max(aura, gold_mask(texture(title_texture, UV + px * 2.0).rgb));
	aura = max(aura, gold_mask(texture(title_texture, UV - px * 2.0).rgb));
	// Strong additive light is concentrated on the complete title lockup:
	// the small header, large JOHNNY REDEYE lettering, shield and subtitle.
	float title_region = smoothstep(0.245, 0.275, UV.x) * (1.0 - smoothstep(0.735, 0.765, UV.x))
		* (1.0 - smoothstep(0.355, 0.385, UV.y));
	float main_title_halo = exp(-pow((UV.y - 0.185) * 8.5, 2.0))
		* exp(-pow((UV.x - 0.505) * 3.0, 4.0));
	float header_halo = exp(-pow((UV.y - 0.075) * 30.0, 2.0))
		* smoothstep(0.445, 0.475, UV.x) * (1.0 - smoothstep(0.625, 0.655, UV.x));
	float subtitle_halo = exp(-pow((UV.y - 0.305) * 35.0, 2.0))
		* smoothstep(0.43, 0.46, UV.x) * (1.0 - smoothstep(0.62, 0.66, UV.x));
	float flicker = 0.78 + 0.16 * sin(TIME * 3.2) + 0.06 * sin(TIME * 8.7 + UV.x * 34.0);
	float letter_glow = (core * 0.22 + aura * 0.17) * flicker * title_region;
	float emblem_glow = main_title_halo * (0.07 + flicker * 0.035)
		+ header_halo * (0.065 + flicker * 0.03)
		+ subtitle_halo * (0.06 + flicker * 0.025);
	vec3 amber = mix(vec3(1.0, 0.24, 0.025), vec3(1.0, 0.78, 0.34), core);
	COLOR = vec4(amber, clamp(letter_glow + emblem_glow, 0.0, 0.40));
}
"""
	var logo_material := ShaderMaterial.new()
	logo_material.shader = logo_shader
	logo_material.set_shader_parameter("title_texture", TITLE_IMAGE)
	logo_glow.material = logo_material
	title_layer.add_child(logo_glow)

	# A localized animated amber shader follows the blade from its tip down
	# its centerline, stopping at the crossguard before reaching Johnny's hands.
	# It also adds a soft bounce to the existing fire ring without drawing a new one.
	var sword_glow := ColorRect.new()
	sword_glow.name = "TitleSwordGlow"
	sword_glow.position = art_rect.position
	sword_glow.size = art_rect.size
	sword_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sword_shader := Shader.new()
	sword_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
float segment_distance(vec2 p, vec2 a, vec2 b) {
	vec2 pa = p - a;
	vec2 ba = b - a;
	float h = clamp(dot(pa, ba) / max(dot(ba, ba), 0.00001), 0.0, 1.0);
	return length(pa - ba * h);
}
void fragment() {
	// Glow overlay shares the original artwork's full aspect-preserved rect.
	vec2 p = UV;
	float pulse = 0.5 + 0.5 * sin(TIME * 2.1);
	float flicker = 0.5 + 0.5 * sin(TIME * 10.5 + sin(TIME * 4.7));
	// Centerline traced down the visible flaming blade; stop at the crossguard.
	float blade_d = min(
		min(segment_distance(p, vec2(0.642, 0.310), vec2(0.620, 0.375)),
			segment_distance(p, vec2(0.620, 0.375), vec2(0.596, 0.435))),
		min(segment_distance(p, vec2(0.596, 0.435), vec2(0.570, 0.485)),
			segment_distance(p, vec2(0.570, 0.485), vec2(0.540, 0.530)))
	);
	float blade_halo = exp(-blade_d * 82.0) * (0.68 + pulse * 0.27) * (0.68 + flicker * 0.32);
	float blade_edge = exp(-abs(blade_d - 0.0045) * 190.0) * (0.34 + flicker * 0.24);
	float blade_core = exp(-blade_d * 300.0) * 0.38;
	float tip_bloom = exp(-length((p - vec2(0.642, 0.310)) * vec2(1.0, 0.82)) * 105.0) * (0.42 + pulse * 0.28);
	// Warm, localized reflection and an animated halo around the existing fire ring.
	vec2 ground_p = vec2((p.x - 0.500) * 1.05, (p.y - 0.820) * 3.8);
	float ground_d = length(ground_p);
	float ground_bloom = exp(-ground_d * 10.5) * (0.28 + pulse * 0.20);
	float ground_ripple = (0.5 + 0.5 * sin(ground_p.x * 34.0 - TIME * 3.0 + sin(TIME * 1.7) * 2.0))
		* exp(-ground_d * 5.0) * (0.09 + pulse * 0.07);
	// The supplied artwork already paints the complete fire ring around Johnny's feet.
	// Do not draw another ellipse/ring over it: keep only a soft ground bounce,
	// so the original flame outline remains on the ground and never crosses his legs.
	vec3 amber = vec3(1.0, 0.27, 0.018);
	vec3 gold = vec3(1.0, 0.82, 0.38);
	vec3 rgb = amber * (blade_halo + blade_core + tip_bloom + ground_bloom * 0.62)
		+ gold * blade_edge;
	float alpha = clamp(blade_halo * 0.72 + blade_edge * 0.90 + blade_core + tip_bloom
		+ ground_bloom * 0.62, 0.0, 1.0);
	COLOR = vec4(rgb, alpha);
}
"""
	var sword_material := ShaderMaterial.new()
	sword_material.shader = sword_shader
	sword_glow.material = sword_material
	title_layer.add_child(sword_glow)

	# Menu hit areas follow the aspect-fitted artwork rather than the full display,
	# so each printed label remains clickable on both 16:9 and ultrawide phones.
	_add_title_particles(title_layer, viewport_size)
	var new_game_top_left := _title_art_anchor(art_rect, viewport_size, 0.708, 0.445)
	var new_game_bottom_right := _title_art_anchor(art_rect, viewport_size, 0.866, 0.520)
	var new_game := _make_title_hitbox(new_game_top_left.x, new_game_top_left.y, new_game_bottom_right.x, new_game_bottom_right.y)
	new_game.name = "NewGameHitbox"
	new_game.pressed.connect(func() -> void: _run_title_button_action(new_game, _start_new_game))
	title_layer.add_child(new_game)

	var continue_top_left := _title_art_anchor(art_rect, viewport_size, 0.708, 0.530)
	var continue_bottom_right := _title_art_anchor(art_rect, viewport_size, 0.866, 0.605)
	var continue_game := _make_title_hitbox(continue_top_left.x, continue_top_left.y, continue_bottom_right.x, continue_bottom_right.y)
	continue_game.name = "ContinueHitbox"
	continue_game.disabled = not _has_save()
	continue_game.pressed.connect(func() -> void: _run_title_button_action(continue_game, _continue_game))
	title_layer.add_child(continue_game)

	# Settings intentionally has no action yet, but still plays the menu click.
	var settings_top_left := _title_art_anchor(art_rect, viewport_size, 0.708, 0.615)
	var settings_bottom_right := _title_art_anchor(art_rect, viewport_size, 0.866, 0.690)
	var settings := _make_title_hitbox(settings_top_left.x, settings_top_left.y, settings_bottom_right.x, settings_bottom_right.y)
	settings.name = "SettingsHitbox"
	settings.pressed.connect(func() -> void: _run_title_button_action(settings, _open_settings))
	title_layer.add_child(settings)

	var exit_top_left := _title_art_anchor(art_rect, viewport_size, 0.708, 0.700)
	var exit_bottom_right := _title_art_anchor(art_rect, viewport_size, 0.866, 0.765)
	var exit_game := _make_title_hitbox(exit_top_left.x, exit_top_left.y, exit_bottom_right.x, exit_bottom_right.y)
	exit_game.name = "ExitGameHitbox"	exit_game.pressed.connect(func() -> void: _run_title_button_action(exit_game, _exit_game))
	title_layer.add_child(exit_game)


func _start_intro_sequence() -> void:
	# New Game enters the cinematic only after its fresh slot is safely created.
	# Continue never calls this path and therefore keeps its direct save-slot flow.
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if intro_audio_player != null:
		intro_audio_player.stop()
		intro_audio_player.queue_free()
		intro_audio_player = null
	if intro_layer != null:
		intro_layer.queue_free()
		intro_layer = null
	if music_player != null:
		music_player.stop()

	intro_active = true
	intro_elapsed = 0.0
	intro_image_index = 0
	intro_layer = CanvasLayer.new()
	intro_layer.name = "CinematicIntroLayer"
	intro_layer.layer = 24
	add_child(intro_layer)

	var viewport_size := get_viewport_rect().size
	var black := ColorRect.new()
	black.name = "IntroLetterboxBackdrop"
	black.color = Color.BLACK
	black.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	intro_layer.add_child(black)

	intro_image_current = _make_intro_image(INTRO_IMAGES[0], "IntroImageCurrent")
	intro_image_current.z_index = 1
	intro_layer.add_child(intro_image_current)
	intro_image_next = _make_intro_image(INTRO_IMAGES[1], "IntroImageIncoming")
	intro_image_next.z_index = 2
	intro_image_next.visible = false
	intro_layer.add_child(intro_image_next)

	# A restrained blue-grey atmospheric veil and warm practical-light spill
	# reproduce the title screen's drifting haze and carnival/fire illumination.
	var haze := ColorRect.new()
	haze.name = "IntroAtmosphericHaze"
	haze.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	haze.mouse_filter = Control.MOUSE_FILTER_IGNORE
	haze.z_index = 4
	var haze_shader := Shader.new()
	haze_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
void fragment() {
	vec2 uv = UV;
	float t = TIME;
	float broad = sin(uv.x * 5.4 - t * 0.075 + sin(uv.y * 5.8 + t * 0.035) * 0.82);
	float fine = sin(uv.x * 11.0 + t * 0.052 + sin(uv.y * 8.0 - t * 0.028) * 0.55);
	float wisps = 0.5 + broad * 0.30 + fine * 0.20;
	float lower_bank = smoothstep(0.53, 0.96, uv.y);
	float side_bank = smoothstep(0.02, 0.28, uv.x) * (1.0 - smoothstep(0.72, 0.99, uv.x));
	float haze_alpha = lower_bank * (0.035 + smoothstep(0.22, 0.82, wisps) * 0.065);
	haze_alpha += (1.0 - side_bank) * smoothstep(0.58, 0.96, uv.y) * 0.035;
	float upper_smoke = exp(-pow((uv.y - (0.39 + sin(uv.x * 5.0 - t * 0.04) * 0.025)) * 16.0, 2.0));
	haze_alpha += upper_smoke * (0.012 + wisps * 0.012);
	COLOR = vec4(vec3(0.42, 0.49, 0.62), clamp(haze_alpha, 0.0, 0.12));
}
"""
	var haze_material := ShaderMaterial.new()
	haze_material.shader = haze_shader
	haze.material = haze_material
	intro_layer.add_child(haze)

	var light_spill := ColorRect.new()
	light_spill.name = "IntroPracticalLightSpill"
	light_spill.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	light_spill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	light_spill.z_index = 5
	var light_shader := Shader.new()
	light_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
	vec2 uv = UV;
	float t = TIME;
	float left_fire = exp(-length((uv - vec2(0.12, 0.78)) * vec2(3.4, 5.0)) * 2.0) * 0.12;
	float right_fire = exp(-length((uv - vec2(0.88, 0.76)) * vec2(3.4, 5.0)) * 2.0) * 0.11;
	float center_glow = exp(-length((uv - vec2(0.52, 0.50)) * vec2(2.2, 2.8)) * 2.2) * 0.035;
	float flicker = 0.90 + 0.07 * sin(t * 5.1) + 0.03 * sin(t * 11.7);
	vec3 amber = vec3(1.0, 0.34, 0.075) * (left_fire + right_fire) * flicker;
	vec3 warm = vec3(1.0, 0.54, 0.20) * center_glow;
	COLOR = vec4(amber + warm, clamp(left_fire + right_fire + center_glow, 0.0, 0.20));
}
"""
	var light_material := ShaderMaterial.new()
	light_material.shader = light_shader
	light_spill.material = light_material
	intro_layer.add_child(light_spill)

	# One transition shader supports crossfade, directional light-sweep,
	# organic layered dissolve and smoke-veiled reveal, driven by soundtrack time.
	var transition_shader := Shader.new()
	transition_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform int transition_style = 0;
float hash(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}
void fragment() {
	vec4 source = texture(TEXTURE, UV);
	float reveal = progress;
	if (transition_style == 1) {
		float edge = UV.x + (hash(floor(UV * vec2(42.0, 22.0))) - 0.5) * 0.045;
		reveal = smoothstep(progress - 0.075, progress + 0.075, edge);
		reveal = 1.0 - reveal;
	} else if (transition_style == 2) {
		vec2 cell = floor(UV * vec2(70.0, 30.0));
		float noise_value = hash(cell) * 0.72 + hash(cell * 0.47 + vec2(13.0, 7.0)) * 0.28;
		reveal = 1.0 - smoothstep(progress - 0.12, progress + 0.12, noise_value);
	} else if (transition_style == 3) {
		float smoke_edge = UV.x + sin(UV.y * 13.0 + TIME * 0.22) * 0.045;
		float soft_noise = hash(floor(UV * vec2(34.0, 18.0))) * 0.035;
		reveal = 1.0 - smoothstep(progress - 0.10 - soft_noise, progress + 0.10 + soft_noise, smoke_edge);
	}
	source.a *= reveal;
	COLOR = source;
}
"""
	var transition_material := ShaderMaterial.new()
	transition_material.shader = transition_shader
	intro_image_next.material = transition_material

	intro_transition_flare = ColorRect.new()
	intro_transition_flare.name = "IntroTransitionLightSweep"
	intro_transition_flare.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	intro_transition_flare.mouse_filter = Control.MOUSE_FILTER_IGNORE
	intro_transition_flare.z_index = 7
	var flare_shader := Shader.new()
	flare_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform float strength = 0.0;
void fragment() {
	float sweep = exp(-abs(UV.x - progress) * 34.0);
	float bloom = exp(-abs(UV.x - progress) * 5.5) * 0.22;
	float vertical = 0.35 + 0.65 * exp(-pow((UV.y - 0.5) * 1.4, 2.0));
	float alpha = (sweep * 0.22 + bloom) * vertical * strength;
	COLOR = vec4(vec3(1.0, 0.28, 0.045), alpha);
}
"""
	var flare_material := ShaderMaterial.new()
	flare_material.shader = flare_shader
	intro_transition_flare.material = flare_material
	intro_transition_flare.visible = false
	intro_layer.add_child(intro_transition_flare)

	_add_title_particles(intro_layer, viewport_size)

	# Native loading indicator: no source image or matte is layered over the
	# five cinematic backgrounds. The flame ring is drawn procedurally and rotates.
	var loading_indicator := HBoxContainer.new()
	loading_indicator.name = "IntroLoadingIndicator"
	loading_indicator.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	loading_indicator.anchor_left = 1.0
	loading_indicator.anchor_top = 1.0
	loading_indicator.anchor_right = 1.0
	loading_indicator.anchor_bottom = 1.0
	loading_indicator.offset_left = -202.0
	loading_indicator.offset_top = -66.0
	loading_indicator.offset_right = -14.0
	loading_indicator.offset_bottom = -14.0
	loading_indicator.alignment = BoxContainer.ALIGNMENT_END
	loading_indicator.add_theme_constant_override("separation", 8)
	loading_indicator.mouse_filter = Control.MOUSE_FILTER_IGNORE
	loading_indicator.z_index = 30
	intro_layer.add_child(loading_indicator)

	var loading_text := Label.new()
	loading_text.name = "LoadingText"
	loading_text.text = "LOADING"
	loading_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	loading_text.add_theme_font_size_override("font_size", 17)
	loading_text.add_theme_color_override("font_color", Color("#ffb04a"))
	loading_text.add_theme_color_override("font_shadow_color", Color("#6d1d08"))
	loading_text.add_theme_constant_override("shadow_offset_x", 2)
	loading_text.add_theme_constant_override("shadow_offset_y", 2)
	loading_indicator.add_child(loading_text)

	var loading_spinner := IntroFlameSpinner.new()
	loading_spinner.name = "LoadingFlameSpinner"
	loading_spinner.custom_minimum_size = Vector2(44.0, 44.0)
	loading_indicator.add_child(loading_spinner)


	# One soft ember bloom, centered directly behind the progress track.
	# Its vertical falloff prevents a second hard-edged stripe from appearing.
	var progress_glow := ColorRect.new()
	progress_glow.name = "IntroProgressGlow"
	progress_glow.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	progress_glow.offset_left = 0
	progress_glow.offset_right = 0
	progress_glow.offset_top = -19
	progress_glow.offset_bottom = 5
	progress_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	progress_glow.z_index = 39
	var progress_glow_shader := Shader.new()
	progress_glow_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
	float vertical = exp(-pow((UV.y - 0.5) * 2.6, 2.0));
	float flicker = 0.92 + 0.08 * sin(TIME * 7.0 + UV.x * 19.0);
	float alpha = vertical * flicker * 0.82;
	COLOR = vec4(vec3(1.0, 0.19, 0.012), alpha);
}
"""
	var progress_glow_material := ShaderMaterial.new()
	progress_glow_material.shader = progress_glow_shader
	progress_glow.material = progress_glow_material
	intro_layer.add_child(progress_glow)

	var progress_track := ColorRect.new()
	progress_track.name = "IntroProgressTrack"
	progress_track.color = Color(0.035, 0.018, 0.012, 0.92)
	progress_track.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	progress_track.offset_left = 0
	progress_track.offset_right = 0
	progress_track.offset_top = -8
	progress_track.offset_bottom = -2
	progress_track.mouse_filter = Control.MOUSE_FILTER_IGNORE
	progress_track.z_index = 40
	intro_layer.add_child(progress_track)

	intro_progress_fill = ColorRect.new()
	intro_progress_fill.name = "IntroProgressFill"
	intro_progress_fill.color = Color("#ff6a18")
	intro_progress_fill.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	intro_progress_fill.anchor_left = 0.0
	intro_progress_fill.anchor_right = 0.0
	intro_progress_fill.anchor_top = 1.0
	intro_progress_fill.anchor_bottom = 1.0
	intro_progress_fill.offset_left = 0	intro_progress_fill.offset_right = 0
	intro_progress_fill.offset_top = -8
	intro_progress_fill.offset_bottom = -2
	intro_progress_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	intro_progress_fill.z_index = 41
	intro_layer.add_child(intro_progress_fill)

	intro_audio_player = AudioStreamPlayer.new()
	intro_audio_player.name = "IntroSoundtrack"
	intro_audio_player.stream = INTRO_MUSIC
	intro_audio_player.volume_db = INTRO_MUSIC_VOLUME_DB
	intro_audio_player.bus = "Master"
	add_child(intro_audio_player)
	intro_audio_player.finished.connect(_finish_intro_sequence, CONNECT_ONE_SHOT)
	intro_audio_player.play()
	_update_intro_sequence()

func _make_intro_image(texture: Texture2D, node_name: String) -> TextureRect:
	var image := TextureRect.new()
	image.name = node_name
	image.texture = texture
	image.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	# Cover the entire viewport with the original artwork at uniform scale.
	# This intentionally trims only the excess dimension; it never distorts the image
	# and never exposes letterbox bars at either screen edge.
	image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	image.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	image.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return image

func _update_intro_sequence() -> void:
	if not intro_active or not is_instance_valid(intro_audio_player) or not is_instance_valid(intro_layer):
		return
	# AudioStreamPlayer can report playback position 0 on the frame after
	# the stream ends but before its finished signal is dispatched. Never feed
	# that reset position back into the slide index: it briefly reloaded Intro1.
	if not intro_audio_player.playing:
		return
	var playback_time := intro_audio_player.get_playback_position()
	playback_time += AudioServer.get_time_since_last_mix()
	intro_elapsed = clampf(playback_time, 0.0, INTRO_TRACK_DURATION)
	var next_index := mini(int(floor(intro_elapsed / INTRO_SLIDE_DURATION)), INTRO_IMAGES.size() - 1)
	if next_index != intro_image_index:
		intro_image_index = next_index
		intro_image_current.texture = INTRO_IMAGES[intro_image_index]
		intro_image_current.modulate = Color.WHITE
		intro_image_next.visible = false
		intro_image_next.material = null
		if intro_image_index < INTRO_IMAGES.size() - 1:
			var transition_shader := Shader.new()
			transition_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
uniform float progress : hint_range(0.0, 1.0) = 0.0;
uniform int transition_style = 0;
float hash(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
void fragment() {
	vec4 src = texture(TEXTURE, UV);
	float reveal = progress;
	if (transition_style == 1) {
		float edge = UV.x + (hash(floor(UV * vec2(42.0, 22.0))) - 0.5) * 0.045;
		reveal = 1.0 - smoothstep(progress - 0.075, progress + 0.075, edge);
	} else if (transition_style == 2) {
		vec2 cell = floor(UV * vec2(70.0, 30.0));
		float n = hash(cell) * 0.72 + hash(cell * 0.47 + vec2(13.0, 7.0)) * 0.28;
		reveal = 1.0 - smoothstep(progress - 0.12, progress + 0.12, n);
	} else if (transition_style == 3) {
		float edge = UV.x + sin(UV.y * 13.0 + TIME * 0.22) * 0.045;
		float n = hash(floor(UV * vec2(34.0, 18.0))) * 0.035;
		reveal = 1.0 - smoothstep(progress - 0.10 - n, progress + 0.10 + n, edge);
	}
	src.a *= reveal;
	COLOR = src;
}
"""
			var mat := ShaderMaterial.new()
			mat.shader = transition_shader
			intro_image_next.material = mat

	var local_time := intro_elapsed - float(intro_image_index) * INTRO_SLIDE_DURATION
	var transition_start := INTRO_SLIDE_DURATION - INTRO_TRANSITION_DURATION
	var transitioning := intro_image_index < INTRO_IMAGES.size() - 1 and local_time >= transition_start
	if transitioning:
		var progress := clampf((local_time - transition_start) / INTRO_TRANSITION_DURATION, 0.0, 1.0)
		intro_image_next.texture = INTRO_IMAGES[intro_image_index + 1]
		intro_image_next.visible = true
		var mat := intro_image_next.material as ShaderMaterial
		if mat != null:
			mat.set_shader_parameter("progress", progress)
			mat.set_shader_parameter("transition_style", 0)
		if is_instance_valid(intro_transition_flare):
			intro_transition_flare.visible = true
			var flare_mat := intro_transition_flare.material as ShaderMaterial
			flare_mat.set_shader_parameter("progress", progress)
			var pulse := sin(progress * PI)
			flare_mat.set_shader_parameter("strength", pulse * 0.48)
	else:
		intro_image_next.visible = false
		if is_instance_valid(intro_transition_flare):
			intro_transition_flare.visible = false
	if is_instance_valid(intro_progress_fill):
		var view_width := get_viewport_rect().size.x
		intro_progress_fill.size.x = view_width * clampf(intro_elapsed / INTRO_TRACK_DURATION, 0.0, 1.0)

func _finish_intro_sequence() -> void:
	if not intro_active:
		return
	intro_active = false
	if is_instance_valid(intro_audio_player):
		intro_audio_player.stop()
		intro_audio_player.queue_free()
	intro_audio_player = null
	if is_instance_valid(intro_progress_fill):
		intro_progress_fill.size.x = get_viewport_rect().size.x
	if is_instance_valid(intro_layer):
		var fade_overlay := ColorRect.new()
		fade_overlay.name = "IntroFinalFadeToBlack"
		fade_overlay.color = Color(0.0, 0.0, 0.0, 0.0)
		fade_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		fade_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
		fade_overlay.z_index = 100
		intro_layer.add_child(fade_overlay)
		var fade := create_tween()
		fade.tween_property(fade_overlay, "color", Color.BLACK, 0.48)
		await fade.finished
		intro_layer.queue_free()
	intro_layer = null
	_show_stage_select_screen()


func _make_stage_select_font() -> SystemFont:
	var display_font := SystemFont.new()
	display_font.font_names = PackedStringArray(["Arial Black", "Roboto Condensed", "sans-serif-condensed", "DejaVu Sans"])
	display_font.font_weight = 900
	display_font.font_italic = true
	return display_font

func _show_stage_select_screen() -> void:
	if is_instance_valid(stage_select_layer):
		stage_select_layer.queue_free()
	stage_select_layer = CanvasLayer.new()
	stage_select_layer.name = "StageSelectLayer"
	stage_select_layer.layer = 12
	add_child(stage_select_layer)
	if is_instance_valid(title_layer):
		title_layer.queue_free()
		title_layer = null
	if is_instance_valid(map_layer):
		map_layer.queue_free()
		map_layer = null
	if music_player != null:
		music_player.stop()
		music_player.stream = MAP_MUSIC
		music_player.volume_db = -10.0
		if not music_player.finished.is_connected(_loop_stage_select_music):
			music_player.finished.connect(_loop_stage_select_music)
		music_player.play()

	var viewport_size := get_viewport_rect().size
	# Fill the complete viewport while preserving the artwork's aspect ratio.
	# Scale to cover (rather than contain) so no black bars or underlying
	# gameplay pixels can show at the left/right edges on wider phone screens.
	var source_size := Vector2(float(STAGE_SELECT_IMAGE.get_width()), float(STAGE_SELECT_IMAGE.get_height()))
	var cover_scale := maxf(viewport_size.x / maxf(source_size.x, 1.0), viewport_size.y / maxf(source_size.y, 1.0))
	var art_size := source_size * cover_scale
	var art_position := (viewport_size - art_size) * 0.5

	var artwork := TextureRect.new()
	artwork.name = "StageSelectArtwork"
	artwork.texture = STAGE_SELECT_IMAGE
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_SCALE
	artwork.position = art_position
	artwork.size = art_size
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_select_layer.add_child(artwork)

	# Atmospheric light, fog, embers and menu graphics are independent overlays;
	# the original background texture is never painted on or altered.
	var atmosphere := ColorRect.new()
	atmosphere.name = "StageSelectAtmosphericFog"
	atmosphere.position = art_position
	atmosphere.size = art_size
	atmosphere.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var fog_shader := Shader.new()
	fog_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
void fragment() {
 vec2 uv = UV;
 float t = TIME;
 float drift = sin(uv.x * 8.0 - t * 0.035 + sin(uv.y * 7.0 + t * 0.02));
 float river = exp(-pow((uv.y - (0.78 + sin(uv.x * 4.0 - t * 0.025) * 0.025)) * 12.0, 2.0));
 float low = exp(-pow((uv.y - 0.96) * 13.0, 2.0));
 float alpha = river * (0.025 + 0.025 * (0.5 + drift * 0.5)) + low * 0.035;
 COLOR = vec4(vec3(0.66, 0.70, 0.76), alpha);
}
"""
	var fog_material := ShaderMaterial.new()
	fog_material.shader = fog_shader
	atmosphere.material = fog_material
	stage_select_layer.add_child(atmosphere)

	var ember_texture := _make_title_particle_texture(32)
	var ember_ramp := _make_title_particle_ramp(Color(1.0, 0.82, 0.40, 0.9), Color(1.0, 0.28, 0.045, 0.65), Color(0.65, 0.08, 0.01, 0.0))
	var embers := CPUParticles2D.new()
	embers.name = "StageSelectRisingEmbers"
	embers.amount = 42
	embers.lifetime = 4.0
	embers.preprocess = 1.5
	embers.emitting = true
	embers.local_coords = false
	embers.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	embers.emission_rect_extents = Vector2(art_size.x * 0.45, art_size.y * 0.045)
	embers.direction = Vector2(-0.08, -1.0)
	embers.spread = 26.0
	embers.gravity = Vector2(0.8, -3.5)
	embers.initial_velocity_min = 6.0
	embers.initial_velocity_max = 16.0
	embers.scale_amount_min = 0.10
	embers.scale_amount_max = 0.35
	embers.color = Color(1.0, 0.55, 0.20, 0.82)
	embers.color_ramp = ember_ramp
	embers.texture = ember_texture
	embers.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	embers.position = art_position + Vector2(art_size.x * 0.52, art_size.y * 0.84)
	embers.z_index = 3
	stage_select_layer.add_child(embers)

	# Rough crimson brush stroke behind the title, matching the approved mockups.
	var red_stroke := ColorRect.new()
	red_stroke.name = "StageSelectCrimsonBrushStroke"
	red_stroke.position = Vector2(viewport_size.x * 0.555, viewport_size.y * 0.205)
	red_stroke.size = Vector2(viewport_size.x * 0.405, viewport_size.y * 0.105)
	red_stroke.mouse_filter = Control.MOUSE_FILTER_IGNORE
	red_stroke.z_index = 4
	var stroke_shader := Shader.new()
	stroke_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
void fragment() {
 vec2 uv = UV;
 float rough = 0.5 + 0.22 * sin(uv.x * 91.0) + 0.13 * sin(uv.x * 173.0 + uv.y * 19.0);
 float top = smoothstep(0.03, 0.25, uv.y + (rough - 0.5) * 0.20);
 float bottom = 1.0 - smoothstep(0.72, 0.98, uv.y - (rough - 0.5) * 0.22);
 float ends = smoothstep(0.0, 0.09, uv.x) * (1.0 - smoothstep(0.88, 1.0, uv.x));
 float streaks = 0.72 + 0.28 * sin(uv.x * 145.0 + uv.y * 17.0);
 float alpha = top * bottom * ends * streaks * 0.76;
 COLOR = vec4(vec3(0.68, 0.012, 0.055), alpha);}
"""
	var stroke_material := ShaderMaterial.new()
	stroke_material.shader = stroke_shader
	red_stroke.material = stroke_material
	stage_select_layer.add_child(red_stroke)

	var display_font := _make_stage_select_font()
	var heading := Label.new()
	heading.name = "StageSelectHeading"
	heading.text = "STAGE SELECT"
	heading.position = Vector2(viewport_size.x * 0.535, viewport_size.y * 0.145)
	heading.size = Vector2(viewport_size.x * 0.425, viewport_size.y * 0.19)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	heading.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	heading.add_theme_font_override("font", display_font)
	heading.add_theme_font_size_override("font_size", clampi(int(viewport_size.y * 0.082), 34, 76))
	heading.add_theme_color_override("font_color", Color("#fffaf6"))
	heading.add_theme_color_override("font_outline_color", Color("#1a090e"))
	heading.add_theme_constant_override("outline_size", 3)
	heading.add_theme_color_override("font_shadow_color", Color(0.86, 0.025, 0.09, 0.95))
	heading.add_theme_constant_override("shadow_offset_x", 3)
	heading.add_theme_constant_override("shadow_offset_y", 4)
	heading.add_theme_constant_override("shadow_outline_size", 8)
	heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	heading.z_index = 5
	stage_select_layer.add_child(heading)

	var subtitle_glow := ColorRect.new()
	subtitle_glow.name = "StageSelectSubtitleGlow"
	subtitle_glow.position = Vector2(viewport_size.x * 0.625, viewport_size.y * 0.435)
	subtitle_glow.size = Vector2(viewport_size.x * 0.335, viewport_size.y * 0.035)
	subtitle_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	subtitle_glow.z_index = 5
	var glow_shader := Shader.new()
	glow_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
 vec2 p = UV - vec2(0.5);
 float core = exp(-pow(p.x * 5.0, 2.0) - pow(p.y * 19.0, 2.0));
 float halo = exp(-pow(p.x * 3.0, 2.0) - pow(p.y * 5.0, 2.0));
 float pulse = 0.72 + 0.28 * sin(TIME * 2.2);
 COLOR = vec4(vec3(0.84, 0.90, 1.0), (core * 0.58 + halo * 0.26) * pulse);
}
"""
	var glow_material := ShaderMaterial.new()
	glow_material.shader = glow_shader
	subtitle_glow.material = glow_material
	stage_select_layer.add_child(subtitle_glow)

	var stage_button := Button.new()
	stage_button.name = "WoodlawnSuburbsStageButton"
	stage_button.text = "STAGE 1 – WOODLAWN SUBURBS"
	stage_button.position = Vector2(viewport_size.x * 0.525, viewport_size.y * 0.335)
	stage_button.size = Vector2(viewport_size.x * 0.44, viewport_size.y * 0.13)
	stage_button.flat = true
	stage_button.focus_mode = Control.FOCUS_NONE
	stage_button.add_theme_font_override("font", display_font)
	stage_button.add_theme_font_size_override("font_size", clampi(int(viewport_size.y * 0.037), 17, 36))
	stage_button.add_theme_color_override("font_color", Color("#fffaf6"))
	stage_button.add_theme_color_override("font_hover_color", Color.WHITE)
	stage_button.add_theme_color_override("font_pressed_color", Color.WHITE)
	stage_button.add_theme_color_override("font_outline_color", Color("#16090d"))
	stage_button.add_theme_constant_override("outline_size", 2)
	stage_button.add_theme_color_override("font_shadow_color", Color(0.88, 0.94, 1.0, 0.95))
	stage_button.add_theme_constant_override("shadow_offset_x", 0)
	stage_button.add_theme_constant_override("shadow_offset_y", 0)
	stage_button.add_theme_constant_override("shadow_outline_size", 8)
	stage_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	stage_button.add_theme_stylebox_override("hover", StyleBoxEmpty.new())
	stage_button.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
	stage_button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	stage_button.z_index = 6
	stage_select_layer.add_child(stage_button)
	stage_button.pressed.connect(func() -> void:
		_run_title_button_action(stage_button, Callable(self, "_on_stage_selected").bind("woodlawn_suburbs"))
	)
	var stage_pulse := create_tween().set_loops()
	stage_pulse.tween_property(stage_button, "modulate", Color(1.0, 1.0, 1.0, 0.70), 1.25)
	stage_pulse.tween_property(stage_button, "modulate", Color.WHITE, 1.25)

	# Stage Two uses the same typography, glow, transparent button treatment and
	# pulse as Stage One. It remains visible but unavailable until Matt-ijuana falls.
	var stage_two_button := Button.new()
	stage_two_button.name = "StageTwoButton"
	stage_two_button.text = "STAGE 2 — DEATH DRIVE" if active_slot_unlocked_stage2 else "STAGE 2 — DEATH DRIVE — LOCKED"
	stage_two_button.position = Vector2(viewport_size.x * 0.525, viewport_size.y * 0.49)
	stage_two_button.size = Vector2(viewport_size.x * 0.44, viewport_size.y * 0.13)
	stage_two_button.flat = true
	stage_two_button.focus_mode = Control.FOCUS_NONE
	stage_two_button.disabled = not active_slot_unlocked_stage2
	stage_two_button.add_theme_font_override("font", display_font)
	stage_two_button.add_theme_font_size_override("font_size", clampi(int(viewport_size.y * 0.037), 17, 36))
	stage_two_button.add_theme_color_override("font_color", Color("#fffaf6"))
	stage_two_button.add_theme_color_override("font_hover_color", Color.WHITE)
	stage_two_button.add_theme_color_override("font_pressed_color", Color.WHITE)
	stage_two_button.add_theme_color_override("font_outline_color", Color("#16090d"))
	stage_two_button.add_theme_constant_override("outline_size", 2)
	stage_two_button.add_theme_color_override("font_shadow_color", Color(0.88, 0.94, 1.0, 0.95))
	stage_two_button.add_theme_constant_override("shadow_offset_x", 0)
	stage_two_button.add_theme_constant_override("shadow_offset_y", 0)
	stage_two_button.add_theme_constant_override("shadow_outline_size", 8)
	stage_two_button.add_theme_stylebox_override("normal", StyleBoxEmpty.new())
	stage_two_button.add_theme_stylebox_override("hover", StyleBoxEmpty.new())
	stage_two_button.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
	stage_two_button.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
	stage_two_button.z_index = 6
	if not active_slot_unlocked_stage2:
		stage_two_button.modulate = Color(0.55, 0.55, 0.55, 0.72)
	stage_select_layer.add_child(stage_two_button)
	if active_slot_unlocked_stage2:
		stage_two_button.pressed.connect(func() -> void:
			_run_title_button_action(stage_two_button, Callable(self, "_on_stage_selected").bind("stage_two"))
		)
		var stage_two_pulse := create_tween().set_loops()
		stage_two_pulse.tween_property(stage_two_button, "modulate", Color(1.0, 1.0, 1.0, 0.70), 1.25)
		stage_two_pulse.tween_property(stage_two_button, "modulate", Color.WHITE, 1.25)

func _loop_stage_select_music() -> void:
	if is_instance_valid(stage_select_layer) and music_player != null:
		music_player.play()

func _on_stage_selected(stage_id: String) -> void:
	if not is_instance_valid(stage_select_layer):
		return
	if stage_id == "woodlawn_suburbs":
		active_stage_id = "woodlawn_suburbs"
	elif stage_id == "stage_two" and active_slot_unlocked_stage2:
		active_stage_id = "stage_two"
	else:
		return
	stage_select_layer.queue_free()
	stage_select_layer = null
	_show_map_screen()


func _play_title_click() -> void:
	if sfx_player == null:
		return
	sfx_player.stream = TITLE_CLICK_SOUND
	sfx_player.volume_db = TITLE_CLICK_VOLUME_DB
	sfx_player.play()

func _run_title_button_action(button: Button, action: Callable) -> void:
	if not is_instance_valid(button) or button.disabled:
		return
	button.disabled = true
	_play_title_click()
	# Wait for the click sound to finish, then run the selected action immediately.
	if sfx_player != null and sfx_player.playing:
		await sfx_player.finished
	if is_instance_valid(button):
		action.call()

func _open_settings() -> void:
	# Settings has no screen yet; the button still completes its audio feedback
	# and delay without unexpectedly leaving the title screen.
	pass

func _title_art_anchor(art_rect: Rect2, viewport_size: Vector2, u: float, v: float) -> Vector2:
	return Vector2(
		(art_rect.position.x + art_rect.size.x * u) / maxf(viewport_size.x, 1.0),
		(art_rect.position.y + art_rect.size.y * v) / maxf(viewport_size.y, 1.0)
	)

func _make_title_particle_texture(size: int = 48) -> Texture2D:
	var image := Image.create(size, size, false, Image.FORMAT_RGBA8)
	var center := Vector2((size - 1) * 0.5, (size - 1) * 0.5)
	for y in range(size):
		for x in range(size):
			var radius := Vector2(float(x), float(y)).distance_to(center) / (float(size) * 0.5)
			var alpha := pow(1.0 - smoothstep(0.04, 1.0, radius), 2.1)
			image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
	return ImageTexture.create_from_image(image)

func _make_title_particle_ramp(first: Color, middle: Color, last: Color) -> Gradient:
	var ramp := Gradient.new()
	ramp.set_color(0, first)
	ramp.add_point(0.46, middle)
	ramp.set_color(ramp.get_point_count() - 1, last)
	return ramp

func _add_title_particles(layer: CanvasLayer, viewport_size: Vector2) -> void:
	var soft_particle := _make_title_particle_texture()
	var ember_ramp := _make_title_particle_ramp(
		Color(1.0, 0.82, 0.42, 0.92),
		Color(1.0, 0.34, 0.055, 0.72),
		Color(0.75, 0.10, 0.015, 0.0)
	)
	var embers := CPUParticles2D.new()
	embers.name = "TitleRisingEmbers"
	embers.amount = 96
	embers.lifetime = 3.6
	embers.preprocess = 2.0
	embers.emitting = true
	embers.local_coords = false
	embers.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	embers.emission_rect_extents = Vector2(viewport_size.x * 0.34, viewport_size.y * 0.085)
	embers.direction = Vector2(-0.12, -1.0)
	embers.spread = 36.0
	embers.gravity = Vector2(2.0, -7.0)
	embers.initial_velocity_min = 13.0
	embers.initial_velocity_max = 34.0
	embers.angular_velocity_min = -38.0
	embers.angular_velocity_max = 38.0
	embers.scale_amount_min = 0.22
	embers.scale_amount_max = 0.82
	embers.color = Color(1.0, 0.68, 0.28, 1.0)
	embers.color_ramp = ember_ramp
	embers.texture = soft_particle
	embers.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	embers.position = Vector2(viewport_size.x * 0.50, viewport_size.y * 0.81)
	embers.z_index = 20
	layer.add_child(embers)

	var smoke := CPUParticles2D.new()
	smoke.name = "TitleDriftingSmoke"
	smoke.amount = 15
	smoke.lifetime = 8.5
	smoke.preprocess = 3.0
	smoke.emitting = true
	smoke.local_coords = false
	smoke.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	smoke.emission_rect_extents = Vector2(viewport_size.x * 0.42, viewport_size.y * 0.10)
	smoke.direction = Vector2(1.0, -0.12)
	smoke.spread = 24.0
	smoke.gravity = Vector2(4.0, -1.5)
	smoke.initial_velocity_min = 3.0
	smoke.initial_velocity_max = 8.0
	smoke.angular_velocity_min = -8.0
	smoke.angular_velocity_max = 8.0
	smoke.scale_amount_min = 0.95
	smoke.scale_amount_max = 2.0
	smoke.color = Color(0.54, 0.62, 0.76, 0.15)
	smoke.texture = soft_particle
	smoke.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	smoke.position = Vector2(viewport_size.x * 0.50, viewport_size.y * 0.84)
	smoke.z_index = 18
	layer.add_child(smoke)

func _make_title_hitbox(left: float, top: float, right: float, bottom: float) -> Button:
	var button := Button.new()
	button.anchor_left = left
	button.anchor_top = top
	button.anchor_right = right
	button.anchor_bottom = bottom
	button.offset_left = 0
	button.offset_top = 0
	button.offset_right = 0	button.offset_bottom = 0
	button.text = ""
	button.focus_mode = Control.FOCUS_NONE
	button.modulate = Color(1, 1, 1, 0)
	var clear_style := StyleBoxFlat.new()
	clear_style.bg_color = Color(0, 0, 0, 0)
	clear_style.border_color = Color(0, 0, 0, 0)
	clear_style.set_border_width_all(0)
	button.add_theme_stylebox_override("normal", clear_style)
	button.add_theme_stylebox_override("hover", clear_style)
	button.add_theme_stylebox_override("pressed", clear_style)
	button.add_theme_stylebox_override("focus", clear_style)
	return button

func _make_menu_button(caption: String) -> Button:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(280, 52)
	button.add_theme_font_size_override("font_size", 23)
	button.add_theme_color_override("font_color", Color("#f4f1f2"))
	button.add_theme_color_override("font_hover_color", Color("#ffffff"))
	button.add_theme_color_override("font_pressed_color", Color("#ffffff"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color("#09080d")
	normal.border_color = Color("#a90f2b")
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(4)
	normal.shadow_color = Color(0.72, 0.0, 0.10, 0.55)
	normal.shadow_size = 9
	button.add_theme_stylebox_override("normal", normal)
	var hover: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#35101a")
	hover.border_color = Color("#ff294b")
	hover.shadow_color = Color(1.0, 0.0, 0.16, 0.82)
	hover.shadow_size = 13
	button.add_theme_stylebox_override("hover", hover)
	var pressed: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color("#19070d")
	pressed.border_color = Color("#e51b3d")
	button.add_theme_stylebox_override("pressed", pressed)
	return button

func _exit_game() -> void:
	get_tree().quit()

func _start_new_game() -> void:
	var empty_slot := _first_empty_save_slot()
	if empty_slot >= 0:
		_begin_fresh_save_slot(empty_slot)
	else:
		_show_save_slot_picker(true)

func _begin_fresh_save_slot(slot_index: int) -> void:
	active_save_slot = slot_index
	active_slot_unlocked_leaside = false
	active_slot_unlocked_mcrae = false
	active_slot_unlocked_newleaf_checkpoint = false
	active_slot_unlocked_woodlawn_checkpoint = false
	active_slot_unlocked_woodlawn_park_checkpoint = false
	active_slot_unlocked_stage2 = false
	active_stage_id = "woodlawn_suburbs"
	active_slot_area = "Newleaf Crescent"
	has_slingshot = false
	player_lives = 3
	game_over_pending = false
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		cfg = ConfigFile.new()
	var section := _slot_section(slot_index)
	cfg.set_value(section, "available", true)
	cfg.set_value(section, "unlocked_leaside", false)
	cfg.set_value(section, "unlocked_mcrae", false)
	cfg.set_value(section, "unlocked_newleaf_checkpoint", false)
	cfg.set_value(section, "unlocked_woodlawn_checkpoint", false)
	cfg.set_value(section, "unlocked_woodlawn_park_checkpoint", false)
	cfg.set_value(section, "unlocked_stage2", false)
	cfg.set_value(section, "area", active_slot_area)
	cfg.set_value(section, "has_slingshot", false)
	cfg.set_value(section, "lives", 3)
	cfg.set_value(section, "player_x", 0.0)
	cfg.set_value(section, "player_y", 0.0)
	cfg.save(SAVE_PATH)
	if save_slot_layer != null:
		save_slot_layer.queue_free()
		save_slot_layer = null
	_start_intro_sequence()

func _continue_game() -> void:
	_show_save_slot_picker(false)

func _show_save_slot_picker(for_new_game: bool) -> void:
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	if save_slot_layer != null:
		save_slot_layer.queue_free()
	save_slot_layer = CanvasLayer.new()
	save_slot_layer.layer = 30
	add_child(save_slot_layer)
	var backdrop := ColorRect.new()
	backdrop.color = Color(0.015, 0.025, 0.04, 0.94)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	save_slot_layer.add_child(backdrop)
	var panel := PanelContainer.new()
	panel.anchor_left = 0.12
	panel.anchor_right = 0.88
	panel.anchor_top = 0.12
	panel.anchor_bottom = 0.88
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#08070c")
	panel_style.border_color = Color("#b10e2d")
	panel_style.set_border_width_all(3)
	panel_style.set_corner_radius_all(8)
	panel.add_theme_stylebox_override("panel", panel_style)
	save_slot_layer.add_child(panel)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 18)
	margin.add_theme_constant_override("margin_right", 18)
	margin.add_theme_constant_override("margin_top", 16)
	margin.add_theme_constant_override("margin_bottom", 16)
	panel.add_child(margin)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 12)
	margin.add_child(content)
	var heading := Label.new()
	heading.text = "SELECT A SAVE SLOT" if not for_new_game else "CHOOSE A SLOT TO OVERWRITE"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 25)
	heading.add_theme_color_override("font_color", Color("#ffffff"))
	content.add_child(heading)
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		cfg = ConfigFile.new()
	_migrate_legacy_save(cfg)
	for i in range(3):
		var slot_button := _make_menu_button("SAVE SLOT %d\n%s" % [i + 1, _slot_summary(cfg, i)])
		slot_button.custom_minimum_size = Vector2(280, 72)
		slot_button.disabled = not for_new_game and not _slot_exists(cfg, i)
		content.add_child(slot_button)
		slot_button.pressed.connect(_on_save_slot_selected.bind(i, for_new_game))
	var cancel := _make_menu_button("CANCEL")
	cancel.custom_minimum_size = Vector2(280, 46)
	content.add_child(cancel)
	cancel.pressed.connect(_cancel_save_slot_picker)

func _on_save_slot_selected(slot_index: int, for_new_game: bool) -> void:
	if for_new_game:
		var cfg := ConfigFile.new()
		if cfg.load(SAVE_PATH) != OK:
			cfg = ConfigFile.new()
		_migrate_legacy_save(cfg)
		if _slot_exists(cfg, slot_index):
			_show_overwrite_confirmation(slot_index, _slot_summary(cfg, slot_index))
			return
		_begin_fresh_save_slot(slot_index)
		return
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK or not _slot_exists(cfg, slot_index):
		return
	active_save_slot = slot_index
	active_stage_id = "woodlawn_suburbs"
	var section := _slot_section(slot_index)
	active_slot_unlocked_leaside = bool(cfg.get_value(section, "unlocked_leaside", false))
	active_slot_unlocked_mcrae = bool(cfg.get_value(section, "unlocked_mcrae", false))
	active_slot_unlocked_newleaf_checkpoint = bool(cfg.get_value(section, "unlocked_newleaf_checkpoint", false))
	active_slot_unlocked_woodlawn_checkpoint = bool(cfg.get_value(section, "unlocked_woodlawn_checkpoint", false))
	active_slot_unlocked_woodlawn_park_checkpoint = bool(cfg.get_value(section, "unlocked_woodlawn_park_checkpoint", false))
	active_slot_unlocked_stage2 = bool(cfg.get_value(section, "unlocked_stage2", false))
	active_slot_area = _corrected_area_spelling(str(cfg.get_value(section, "area", "Newleaf Crescent")))
	has_slingshot = bool(cfg.get_value(section, "has_slingshot", false))
	player_lives = clampi(int(cfg.get_value(section, "lives", 3)), 0, 99)
	game_over_pending = false
	if save_slot_layer != null:
		save_slot_layer.queue_free()
		save_slot_layer = null
	if music_player != null:
		music_player.stop()
	_show_map_screen()

func _show_overwrite_confirmation(slot_index: int, progress_text: String) -> void:
	if save_slot_layer != null:
		save_slot_layer.queue_free()
	save_slot_layer = CanvasLayer.new()
	save_slot_layer.layer = 31
	add_child(save_slot_layer)
	var backdrop := ColorRect.new()
	backdrop.color = Color(0.015, 0.025, 0.04, 0.96)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	save_slot_layer.add_child(backdrop)
	var panel := PanelContainer.new()
	panel.anchor_left = 0.14
	panel.anchor_right = 0.86
	panel.anchor_top = 0.30
	panel.anchor_bottom = 0.72
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#08070c")
	style.border_color = Color("#b10e2d")
	style.set_border_width_all(3)
	style.set_corner_radius_all(8)
	panel.add_theme_stylebox_override("panel", style)
	save_slot_layer.add_child(panel)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 12)
	panel.add_child(content)
	var message := Label.new()
	message.text = "OVERWRITE SAVE SLOT %d?\n%s\nThis permanently replaces this slot's progress." % [slot_index + 1, progress_text]
	message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message.add_theme_color_override("font_color", Color("#fff4d5"))
	message.add_theme_font_size_override("font_size", 19)
	content.add_child(message)
	var confirm := _make_menu_button("OVERWRITE AND START NEW GAME")
	content.add_child(confirm)
	confirm.pressed.connect(func() -> void: _begin_fresh_save_slot(slot_index))
	var cancel := _make_menu_button("CANCEL")
	content.add_child(cancel)
	cancel.pressed.connect(func() -> void: _show_save_slot_picker(true))

func _cancel_save_slot_picker() -> void:
	if save_slot_layer != null:
		save_slot_layer.queue_free()
		save_slot_layer = null
	_show_title()
	_restart_title_music()

func _show_map_screen() -> void:
	intro_active = false
	if intro_audio_player != null:
		intro_audio_player.stop()
		intro_audio_player.queue_free()
		intro_audio_player = null
	if intro_layer != null:
		intro_layer.queue_free()
		intro_layer = null
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	if is_instance_valid(stage_select_layer):
		stage_select_layer.queue_free()
		stage_select_layer = null
	if music_player != null:
		music_player.stop()
		music_player.stream = MAP_MUSIC
		music_player.volume_db = -10.0
		music_player.finished.connect(func() -> void:
			if is_instance_valid(map_layer) and not game_started:
				music_player.play()
		)
		music_player.play()
	map_layer = CanvasLayer.new()	map_layer.layer = 10
	add_child(map_layer)

	# Keep the complete supplied neighborhood map visible edge-to-edge.
	var map_art := TextureRect.new()
	map_art.name = "StageTwoMapArtwork" if active_stage_id == "stage_two" else "MissionSelectMapArtwork"
	map_art.texture = STAGE_TWO_MAP_IMAGE if active_stage_id == "stage_two" else MAP_IMAGE
	map_art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	map_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	map_art.stretch_mode = TextureRect.STRETCH_SCALE
	map_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	map_layer.add_child(map_art)
	# Attach atmosphere to the map image itself; checkpoint markers remain siblings above it.
	var map_atmosphere := MISSION_SELECT_ATMOSPHERE.new()
	map_atmosphere.name = "MissionSelectAtmosphere"
	map_atmosphere.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	map_art.add_child(map_atmosphere)

	if active_stage_id == "woodlawn_suburbs":
		# John's X is centred in the gap between the fourth and fifth houses
		# to the right of the SILVAN DR label. The hitbox shares its bounds.
		var john_marker := _make_checkpoint_marker(0.79, 0.745, 0.835, 0.855, not active_slot_unlocked_mcrae)
		john_marker.name = "JohnHouseCheckpointMarker"
		map_layer.add_child(john_marker)

		var john_hitbox := Button.new()
		john_hitbox.name = "JohnHouseCheckpointHitbox"
		john_hitbox.anchor_left = 0.79
		john_hitbox.anchor_right = 0.835
		john_hitbox.anchor_top = 0.745
		john_hitbox.anchor_bottom = 0.855
		john_hitbox.offset_left = 0
		john_hitbox.offset_right = 0
		john_hitbox.offset_top = 0
		john_hitbox.offset_bottom = 0
		john_hitbox.focus_mode = Control.FOCUS_NONE
		john_hitbox.text = ""
		john_hitbox.modulate = Color(1, 1, 1, 0.02)
		var clear_style := StyleBoxFlat.new()
		clear_style.bg_color = Color(0, 0, 0, 0)
		clear_style.border_color = Color(0, 0, 0, 0)
		john_hitbox.add_theme_stylebox_override("normal", clear_style)
		john_hitbox.add_theme_stylebox_override("hover", clear_style)
		john_hitbox.add_theme_stylebox_override("pressed", clear_style)
		john_hitbox.add_theme_stylebox_override("focus", clear_style)
		john_hitbox.pressed.connect(_play_map_click)
		john_hitbox.pressed.connect(_show_stage_one_splash)
		map_layer.add_child(john_hitbox)

		# The only additional mission marker is the Leeside–McRae intersection.
		# It remains hidden until the player reaches that intersection and the
		# McRae progress flag is saved. There is no separate Leaside marker.
		if active_slot_unlocked_mcrae:
			# Center the X on the Leeside Drive–McRae Drive road junction.
			# Coordinates are normalized to the supplied Mission Select artwork.
			var mcrae_marker := _make_checkpoint_marker(0.528, 0.62, 0.608, 0.75, not active_slot_unlocked_newleaf_checkpoint)
			mcrae_marker.name = "McRaeCheckpointMarker"
			map_layer.add_child(mcrae_marker)
			var mcrae_hitbox := Button.new()
			mcrae_hitbox.name = "McRaeCheckpointHitbox"
			mcrae_hitbox.anchor_left = 0.533
			mcrae_hitbox.anchor_right = 0.603
			mcrae_hitbox.anchor_top = 0.635
			mcrae_hitbox.anchor_bottom = 0.735
			mcrae_hitbox.focus_mode = Control.FOCUS_NONE
			mcrae_hitbox.text = ""
			mcrae_hitbox.modulate = Color(1, 1, 1, 0.02)
			mcrae_hitbox.add_theme_stylebox_override("normal", clear_style)
			mcrae_hitbox.add_theme_stylebox_override("hover", clear_style)
			mcrae_hitbox.add_theme_stylebox_override("pressed", clear_style)
			mcrae_hitbox.add_theme_stylebox_override("focus", clear_style)
			mcrae_hitbox.pressed.connect(_play_map_click)
			mcrae_hitbox.pressed.connect(_show_mcrae_checkpoint_from_map)
			map_layer.add_child(mcrae_hitbox)

		# The Newleaf–McRae checkpoint unlocks only after the player has
		# travelled from McRae back onto Newleaf during normal progression.
		if active_slot_unlocked_newleaf_checkpoint:
			var newleaf_marker := _make_checkpoint_marker(0.519, 0.345, 0.581, 0.505, not active_slot_unlocked_woodlawn_checkpoint)
			newleaf_marker.name = "NewleafMcRaeCheckpointMarker"
			map_layer.add_child(newleaf_marker)
			var newleaf_hitbox := Button.new()
			newleaf_hitbox.name = "NewleafMcRaeCheckpointHitbox"
			newleaf_hitbox.anchor_left = 0.525
			newleaf_hitbox.anchor_right = 0.575
			newleaf_hitbox.anchor_top = 0.370
			newleaf_hitbox.anchor_bottom = 0.480
			newleaf_hitbox.offset_left = 0
			newleaf_hitbox.offset_right = 0
			newleaf_hitbox.offset_top = 0
			newleaf_hitbox.offset_bottom = 0
			newleaf_hitbox.focus_mode = Control.FOCUS_NONE
			newleaf_hitbox.text = ""
			newleaf_hitbox.modulate = Color(1, 1, 1, 0.02)
			newleaf_hitbox.add_theme_stylebox_override("normal", clear_style)
			newleaf_hitbox.add_theme_stylebox_override("hover", clear_style)
			newleaf_hitbox.add_theme_stylebox_override("pressed", clear_style)
			newleaf_hitbox.add_theme_stylebox_override("focus", clear_style)
			newleaf_hitbox.pressed.connect(_play_map_click)
			newleaf_hitbox.pressed.connect(_show_newleaf_checkpoint_from_map)
			map_layer.add_child(newleaf_hitbox)

		# The Road to Woodlawn checkpoint appears only after the secret-path handoff
		# has delivered the player into Woodlawn Park. Its position matches the
		# red-dot reference on the upper Leeside Drive segment.
		if active_slot_unlocked_woodlawn_checkpoint:
			var woodlawn_marker := _make_checkpoint_marker(0.216, 0.145, 0.279, 0.285, not active_slot_unlocked_woodlawn_park_checkpoint)
			woodlawn_marker.name = "RoadToWoodlawnCheckpointMarker"
			map_layer.add_child(woodlawn_marker)
			var woodlawn_hitbox := Button.new()
			woodlawn_hitbox.name = "RoadToWoodlawnCheckpointHitbox"
			woodlawn_hitbox.anchor_left = 0.225
			woodlawn_hitbox.anchor_right = 0.270
			woodlawn_hitbox.anchor_top = 0.165
			woodlawn_hitbox.anchor_bottom = 0.265
			woodlawn_hitbox.offset_left = 0
			woodlawn_hitbox.offset_right = 0
			woodlawn_hitbox.offset_top = 0
			woodlawn_hitbox.offset_bottom = 0
			woodlawn_hitbox.focus_mode = Control.FOCUS_NONE
			woodlawn_hitbox.text = ""
			woodlawn_hitbox.modulate = Color(1, 1, 1, 0.02)
			woodlawn_hitbox.add_theme_stylebox_override("normal", clear_style)
			woodlawn_hitbox.add_theme_stylebox_override("hover", clear_style)
			woodlawn_hitbox.add_theme_stylebox_override("pressed", clear_style)
			woodlawn_hitbox.add_theme_stylebox_override("focus", clear_style)
			woodlawn_hitbox.pressed.connect(_play_map_click)
			woodlawn_hitbox.pressed.connect(_show_woodlawn_checkpoint_from_map)
			map_layer.add_child(woodlawn_hitbox)

		# The actual Woodlawn Park checkpoint sits within the wooded park area,
		# left of the vertical WOODLAWN PARK lettering so the label remains clear.
		if active_slot_unlocked_woodlawn_park_checkpoint:
			var park_marker := _make_checkpoint_marker(0.025, 0.545, 0.095, 0.685, not mattijuana_defeated)
			park_marker.name = "WoodlawnParkCheckpointMarker"
			map_layer.add_child(park_marker)
			var park_hitbox := Button.new()
			park_hitbox.name = "WoodlawnParkCheckpointHitbox"
			park_hitbox.anchor_left = 0.025
			park_hitbox.anchor_right = 0.095
			park_hitbox.anchor_top = 0.545
			park_hitbox.anchor_bottom = 0.685
			park_hitbox.offset_left = 0
			park_hitbox.offset_right = 0
			park_hitbox.offset_top = 0
			park_hitbox.offset_bottom = 0
			park_hitbox.focus_mode = Control.FOCUS_NONE
			park_hitbox.text = ""
			park_hitbox.modulate = Color(1, 1, 1, 0.02)
			park_hitbox.add_theme_stylebox_override("normal", clear_style)
			park_hitbox.add_theme_stylebox_override("hover", clear_style)
			park_hitbox.add_theme_stylebox_override("pressed", clear_style)
			park_hitbox.add_theme_stylebox_override("focus", clear_style)
			park_hitbox.pressed.connect(_play_map_click)
			park_hitbox.pressed.connect(_show_woodlawn_park_checkpoint_from_map)
			map_layer.add_child(park_hitbox)

	if active_stage_id == "stage_two":
		_add_stage_two_mission_one_marker()

	# Compact reusable Mission Select header. Keep it shallow so the supplied map
	# remains visible; future stages only need different title strings.
	var mission_header := _create_mission_select_header("STAGE TWO", "DEATH DRIVE", "MISSION SELECT") if active_stage_id == "stage_two" else _create_mission_select_header("STAGE ONE", "WOODLAWN SUBURBS", "MISSION SELECT")
	map_layer.add_child(mission_header)

	# A quiet text-only return shortcut sits in the upper-right corner without
	# covering the checkpoint markers or adding a panel to the supplied map.
	var stage_return := Button.new()
	stage_return.name = "ReturnToStageSelectButton"
	stage_return.text = "RETURN TO STAGE SELECT"
	stage_return.anchor_left = 0.69
	stage_return.anchor_right = 0.985
	stage_return.anchor_top = 0.018
	stage_return.anchor_bottom = 0.085
	stage_return.offset_left = 0
	stage_return.offset_right = 0
	stage_return.offset_top = 0
	stage_return.offset_bottom = 0
	stage_return.flat = true
	stage_return.focus_mode = Control.FOCUS_NONE
	stage_return.add_theme_font_size_override("font_size", 15)
	stage_return.add_theme_color_override("font_color", Color("#ffffff"))
	stage_return.add_theme_color_override("font_hover_color", Color("#ffffff"))
	stage_return.add_theme_color_override("font_pressed_color", Color("#ffffff"))
	stage_return.add_theme_color_override("font_shadow_color", Color(0.72, 0.84, 1.0, 0.82))
	stage_return.add_theme_constant_override("shadow_offset_x", 0)
	stage_return.add_theme_constant_override("shadow_offset_y", 0)
	stage_return.add_theme_constant_override("shadow_outline_size", 8)
	for state in ["normal", "hover", "pressed", "focus"]:
		stage_return.add_theme_stylebox_override(state, StyleBoxEmpty.new())
	stage_return.pressed.connect(_return_to_stage_select)
	map_layer.add_child(stage_return)
	var stage_return_pulse := stage_return.create_tween().set_loops()
	stage_return_pulse.tween_property(stage_return, "modulate:a", 0.70, 1.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	stage_return_pulse.tween_property(stage_return, "modulate:a", 1.0, 1.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)



func _add_stage_two_mission_one_marker() -> void:
	# Restored from commit 1c923e8: the annotated 1079x458 reference places
	# Mission One on Woodlawn Road immediately above the Woodlawn Park label.
	# Keep the compact marker footprint from the later approved refinement.
	var marker := _make_checkpoint_marker(0.873, 0.1625, 0.943, 0.3025, false)
	marker.name = "StageTwoMissionOneMarker"
	map_layer.add_child(marker)
	var pulse := create_tween().set_loops()
	pulse.tween_property(marker, "modulate:a", 0.58, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	pulse.tween_property(marker, "modulate:a", 1.0, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	var hitbox := Button.new()
	hitbox.name = "StageTwoMissionOneHitbox"
	hitbox.anchor_left = 0.83
	hitbox.anchor_right = 0.99
	hitbox.anchor_top = 0.12
	hitbox.anchor_bottom = 0.35
	hitbox.offset_left = 0
	hitbox.offset_right = 0
	hitbox.offset_top = 0
	hitbox.offset_bottom = 0
	hitbox.focus_mode = Control.FOCUS_NONE
	hitbox.text = ""
	hitbox.modulate = Color(1, 1, 1, 0.0)
	var clear_style := StyleBoxEmpty.new()
	hitbox.add_theme_stylebox_override("normal", clear_style)
	hitbox.add_theme_stylebox_override("hover", clear_style)
	hitbox.add_theme_stylebox_override("pressed", clear_style)
	hitbox.add_theme_stylebox_override("focus", clear_style)
	hitbox.pressed.connect(_show_stage_two_mission_one_briefing)
	map_layer.add_child(hitbox)



func _start_stage2_driving() -> void:
	# Enter Stage 2 driving from the normal Mission One cinematic.
	# Clear the previous scene while preserving the active save slot.
	_clear_gameplay_for_menu()
	if is_instance_valid(map_layer):
		map_layer.queue_free()
		map_layer = null
	if is_instance_valid(horror_atmosphere):
		remove_child(horror_atmosphere)
		horror_atmosphere.free()
	horror_atmosphere = null
	material = null
	# Prepare the finite Street 1–3 panorama before physics begins so the
	# end-of-road distance is valid on the very first driving frame.
	_build_stage2_blended_panorama()
	stage2_driving_active = true
	stage2_drive_scroll = 0.0
	stage2_drive_lane = 0.0
	stage2_drive_speed = 185.0	stage2_drive_exit_started = false
	_start_stage2_driving_music()
	game_started = true
	player = null
	street_panorama = null
	direction_touch_buttons.clear()
	_clear_touch_directions()
	queue_redraw()

	# Retain the lane controls; remove test labels, speed toggles and the exit shortcut.
	stage2_drive_hud = CanvasLayer.new()
	stage2_drive_hud.name = "Stage2DrivingControls"
	stage2_drive_hud.layer = 20
	add_child(stage2_drive_hud)
	_add_stage2_drive_touch_button("▲", Vector2(78, -130), "move_up")
	_add_stage2_drive_touch_button("▼", Vector2(78, -60), "move_down")

	# The temporary truck is created AFTER the controls on a higher canvas
	# layer, so it cannot be hidden behind the touch-control layer.
	stage2_truck_layer = CanvasLayer.new()
	stage2_truck_layer.name = "Stage2TemporaryTruckLayer"
	stage2_truck_layer.layer = 25
	add_child(stage2_truck_layer)
	var viewport := get_viewport_rect().size
	stage2_truck_root = Control.new()
	stage2_truck_root.name = "TemporaryPickupTruck"
	stage2_truck_root.size = Vector2(330, 150)
	stage2_truck_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage2_truck_layer.add_child(stage2_truck_root)
	# The panorama is fitted to the viewport height. Its asphalt begins at
	# roughly 92.5% of the image height; place the truck by its wheel contact
	# line (not its top edge) at the centre of that road band.
	var road_top_y := viewport.y * STAGE2_ROAD_TOP_RATIO
	var road_bottom_y := viewport.y * STAGE2_ROAD_BOTTOM_RATIO
	stage2_drive_base_y = (road_top_y + road_bottom_y) * 0.5 - STAGE2_TRUCK_WHEEL_CONTACT_Y
	# Keep the truck left of centre, with clear space from the on-screen controls.
	stage2_truck_root.position = Vector2(viewport.x * 0.24, stage2_drive_base_y)

	# Use the actual supplied pickup artwork as a static placeholder. The
	# white studio background is removed with an edge-connected flood fill,
	# preserving enclosed white paint and highlights on the truck itself.
	var truck_texture := _make_stage2_truck_texture()
	if truck_texture != null:
		var truck_art := TextureRect.new()
		truck_art.name = "ActualPickupTruckPlaceholder"
		truck_art.texture = truck_texture
		truck_art.position = Vector2(26, 0)
		truck_art.size = Vector2(278, 139)
		truck_art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		truck_art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		truck_art.mouse_filter = Control.MOUSE_FILTER_IGNORE
		stage2_truck_root.add_child(truck_art)

func _make_stage2_truck_texture() -> Texture2D:
	var source_texture := load("res://images/stage2_truck_placeholder.jpg") as Texture2D
	if source_texture == null:
		push_warning("Stage 2 truck placeholder image could not be loaded.")
		return null
	var truck_image := source_texture.get_image()
	if truck_image == null:
		return null
	if truck_image.is_compressed() and truck_image.decompress() != OK:
		return null
	truck_image.convert(Image.FORMAT_RGBA8)
	var image_width := truck_image.get_width()
	var image_height := truck_image.get_height()
	var visited := PackedByteArray()
	visited.resize(image_width * image_height)
	var queue := PackedInt32Array()
	# Seed only near-white pixels touching the outer image border. White paint
	# and highlights enclosed by the truck's dark outlines remain opaque.
	for x in range(image_width):
		for y in [0, image_height - 1]:
			var index: int = y * image_width + x
			if _is_stage2_truck_background(truck_image.get_pixel(x, y)) and visited[index] == 0:
				visited[index] = 1
				queue.append(index)
	for y in range(image_height):
		for x in [0, image_width - 1]:
			var index: int = y * image_width + x
			if _is_stage2_truck_background(truck_image.get_pixel(x, y)) and visited[index] == 0:
				visited[index] = 1
				queue.append(index)
	var cursor := 0
	while cursor < queue.size():
		var index := queue[cursor]
		cursor += 1
		var pixel_x := index % image_width
		var pixel_y := int(index / image_width)
		truck_image.set_pixel(pixel_x, pixel_y, Color(0, 0, 0, 0))
		for offset in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			var next_x: int = pixel_x + offset.x
			var next_y: int = pixel_y + offset.y
			if next_x < 0 or next_x >= image_width or next_y < 0 or next_y >= image_height:
				continue
			var next_index: int = next_y * image_width + next_x
			if visited[next_index] != 0:
				continue
			if _is_stage2_truck_background(truck_image.get_pixel(next_x, next_y)):
				visited[next_index] = 1
				queue.append(next_index)
	# Crop transparent margins so the truck occupies its intended road footprint.
	var min_x := image_width
	var min_y := image_height
	var max_x := -1
	var max_y := -1
	for y in range(image_height):
		for x in range(image_width):
			if truck_image.get_pixel(x, y).a > 0.01:
				min_x = mini(min_x, x)
				min_y = mini(min_y, y)
				max_x = maxi(max_x, x)
				max_y = maxi(max_y, y)
	if max_x < min_x or max_y < min_y:
		return null
	var cropped_image := truck_image.get_region(Rect2i(min_x, min_y, max_x - min_x + 1, max_y - min_y + 1))
	return ImageTexture.create_from_image(cropped_image)

func _is_stage2_truck_background(pixel: Color) -> bool:
	var darkest := minf(pixel.r, minf(pixel.g, pixel.b))
	var brightest := maxf(pixel.r, maxf(pixel.g, pixel.b))
	return darkest > 0.88 and brightest - darkest < 0.12 and pixel.a > 0.0

func _add_stage2_drive_touch_button(caption: String, at: Vector2, action: String) -> void:
	var button := Button.new()
	button.text = caption
	button.size = Vector2(58, 58)
	button.position = at
	button.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	button.focus_mode = Control.FOCUS_NONE
	button.keep_pressed_outside = true
	button.add_theme_font_size_override("font_size", 24)
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.08, 0.06, 0.08, 0.78)
	style.border_color = Color("#d52b43")
	style.set_border_width_all(2)
	style.set_corner_radius_all(12)
	button.add_theme_stylebox_override("normal", style)
	button.add_theme_stylebox_override("pressed", style)
	stage2_drive_hud.add_child(button)
	direction_touch_buttons[action] = button

func _finish_stage2_driving_sequence() -> void:
	if not stage2_driving_active:
		return
	stage2_driving_active = false
	game_started = false
	_clear_touch_directions()
	direction_touch_buttons.clear()
	if is_instance_valid(stage2_drive_hud):
		stage2_drive_hud.queue_free()
	stage2_drive_hud = null
	if is_instance_valid(stage2_truck_layer):
		stage2_truck_layer.queue_free()
	stage2_truck_layer = null
	stage2_truck_root = null
	# Street 3 ends at Golden Variety. Fade directly into the supplied cinematic;
	# the map is shown only after that video has completely finished.
	await _play_stage2_street3_cinematic()


func _play_stage2_street3_cinematic() -> void:
	# Duck the continuous driving soundtrack as the cinematic begins; its
	# elapsed-time clock is intentionally not reset at this transition.
	if stage2_driving_music_active and is_instance_valid(stage2_driving_music_player):
		stage2_driving_music_player.volume_db = STAGE2_DRIVING_MUSIC_CINEMATIC_VOLUME_DB
	if is_instance_valid(stage2_street3_cinematic_layer):
		stage2_street3_cinematic_layer.queue_free()
	stage2_street3_cinematic_layer = CanvasLayer.new()
	stage2_street3_cinematic_layer.name = "StageTwoStreetThreeCinematic"
	stage2_street3_cinematic_layer.layer = 50
	add_child(stage2_street3_cinematic_layer)

	var video := VideoStreamPlayer.new()
	video.name = "StageTwoStreetThreeVideo"
	video.stream = STAGE2_STREET3_CINEMATIC
	video.expand = true
	video.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
	video.mouse_filter = Control.MOUSE_FILTER_IGNORE
	video.finished.connect(_on_stage2_street3_cinematic_finished)
	stage2_street3_cinematic_layer.add_child(video)

	var fade := ColorRect.new()
	fade.name = "StageTwoStreetThreeVideoFade"
	fade.color = Color.BLACK
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage2_street3_cinematic_layer.add_child(fade)

	video.play()
	# Wait for the decoder to expose the source texture, then fit its native
	# dimensions inside the viewport without changing its original aspect ratio.
	for frame_wait in range(30):
		await get_tree().process_frame
		var source_texture: Texture2D = video.get_video_texture()
		if source_texture != null:
			var source_size := source_texture.get_size()
			if source_size.x > 0.0 and source_size.y > 0.0:
				var viewport_size := get_viewport_rect().size
				var fit_scale := minf(viewport_size.x / source_size.x, viewport_size.y / source_size.y)
				video.size = source_size * fit_scale
				video.position = (viewport_size - video.size) * 0.5
				break

	var fade_tween := create_tween()
	fade_tween.tween_property(fade, "color:a", 0.0, 1.0)
	await fade_tween.finished
	if is_instance_valid(fade):
		fade.queue_free()


func _on_stage2_street3_cinematic_finished() -> void:
	if not is_instance_valid(stage2_street3_cinematic_layer):
		return
	var fade := ColorRect.new()
	fade.name = "StageTwoStreetThreeVideoEndFade"
	fade.color = Color(0, 0, 0, 0)
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage2_street3_cinematic_layer.add_child(fade)
	var tween := create_tween()
	tween.tween_property(fade, "color:a", 1.0, 0.9)
	await tween.finished
	if is_instance_valid(stage2_street3_cinematic_layer):
		stage2_street3_cinematic_layer.queue_free()
	stage2_street3_cinematic_layer = null
	_show_map_screen()


func _build_stage2_blended_panorama() -> void:
	# Build one raw panorama from the three supplied street images. The source
	# images remain untouched; only their joins are feather-blended to remove
	# the hard vertical cuts seen during the first driving test.
	var source_textures: Array[Texture2D] = [STAGE2_STREET_1, STAGE2_STREET_2, STAGE2_STREET_3]
	var target_height := 0
	for texture in source_textures:
		target_height = maxi(target_height, texture.get_height())
	if target_height <= 0:
		return

	var source_images: Array[Image] = []
	var blend_widths: Array[int] = []
	for texture in source_textures:
		var source_image := texture.get_image()
		if source_image == null:
			return
		if source_image.is_compressed():
			if source_image.decompress() != OK:
				return
		source_image.convert(Image.FORMAT_RGBA8)		if source_image.get_height() != target_height:
			var resized_width := maxi(1, int(round(float(source_image.get_width()) * float(target_height) / float(source_image.get_height()))))
			source_image.resize(resized_width, target_height, Image.INTERPOLATE_LANCZOS)
		source_images.append(source_image)

	# A broad, gradual dissolve keeps the raw artwork and its colors intact
	# while softening both joins. This is image-to-image blending, not a filter.
	for i in range(1, source_images.size()):
		var available_width := mini(source_images[i - 1].get_width(), source_images[i].get_width())
		# Keep the proven first join broad, but use a short handoff at Street 2 -> Street 3
		# so mismatched trees and utility poles do not ghost over one another.
		var desired_blend_width := 240 if i == 1 else 48
		blend_widths.append(mini(desired_blend_width, maxi(1, int(round(float(available_width) * 0.117)))))

	var output_width := source_images[0].get_width()
	for i in range(1, source_images.size()):
		output_width += source_images[i].get_width() - blend_widths[i - 1]
	var panorama := Image.create(output_width, target_height, false, Image.FORMAT_RGBA8)
	panorama.blit_rect(source_images[0], Rect2i(0, 0, source_images[0].get_width(), target_height), Vector2i.ZERO)

	var cursor_x := source_images[0].get_width()
	for i in range(1, source_images.size()):
		var incoming := source_images[i]
		var overlap := blend_widths[i - 1]
		var seam_start := cursor_x - overlap
		# Blend every row so the curb, road, sidewalk, buildings, trees, sky
		# and overhead wires all transition over the same smooth horizontal span.
		for y in range(target_height):
			for x in range(overlap):
				var amount := float(x + 1) / float(overlap + 1)
				var existing_color := panorama.get_pixel(seam_start + x, y)
				var incoming_color := incoming.get_pixel(x, y)
				var blended_color := existing_color.lerp(incoming_color, amount)
				blended_color.a = 1.0
				panorama.set_pixel(seam_start + x, y, blended_color)
		var remaining_width := incoming.get_width() - overlap
		panorama.blit_rect(
			incoming,
			Rect2i(overlap, 0, remaining_width, target_height),
			Vector2i(cursor_x, 0)
		)
		cursor_x += remaining_width

	stage2_blended_panorama = ImageTexture.create_from_image(panorama)


func _draw_stage2_driving() -> void:
	# Draw one finite panorama; Street 3 never wraps back to Street 1.
	if stage2_blended_panorama == null:
		_build_stage2_blended_panorama()
	if stage2_blended_panorama == null:
		return
	var viewport := get_viewport_rect().size
	var draw_width := viewport.y * float(stage2_blended_panorama.get_width()) / float(stage2_blended_panorama.get_height())
	if draw_width <= 0.0:
		return
	draw_texture_rect(stage2_blended_panorama, Rect2(-stage2_drive_scroll, 0.0, draw_width, viewport.y), false)

func _start_stage_two_opening_cinematic() -> void:
	# The briefing is the screen immediately before this cinematic; remove it
	# before showing the existing cutscene artwork and dialogue.
	if is_instance_valid(splash_layer):
		splash_layer.queue_free()
		splash_layer = null
	if is_instance_valid(map_layer):
		map_layer.queue_free()
		map_layer = null
	if music_player != null:
		music_player.stop()
	if is_instance_valid(stage_two_cutscene_layer):
		stage_two_cutscene_layer.queue_free()
	stage_two_cutscene_layer = CanvasLayer.new()
	stage_two_cutscene_layer.name = "StageTwoOpeningCinematic"
	stage_two_cutscene_layer.layer = 30
	add_child(stage_two_cutscene_layer)
	var art := TextureRect.new()
	art.name = "StageTwoCinematicArtwork"
	art.texture = load("res://images/stage2_mission1_assets/Stage 2 cinematic cutscene.jpg") as Texture2D
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	art.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material(true, 1.0, true)
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_two_cutscene_layer.add_child(art)
	var fade := ColorRect.new()
	fade.name = "StageTwoCinematicFade"
	fade.color = Color.BLACK
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	stage_two_cutscene_layer.add_child(fade)
	var fade_tween := create_tween()
	fade_tween.tween_property(fade, "color:a", 0.0, 0.9)

	# Restore Gil's approved top-of-screen dialogue panel for the Stage Two opening.
	var dialogue_panel := PanelContainer.new()
	dialogue_panel.name = "StageTwoCutsceneDialoguePanel"
	dialogue_panel.anchor_left = 0.06
	dialogue_panel.anchor_right = 0.94
	dialogue_panel.anchor_top = 0.025
	dialogue_panel.anchor_bottom = 0.225
	var dialogue_style := StyleBoxFlat.new()
	dialogue_style.bg_color = Color("#07060b")
	dialogue_style.border_color = Color("#b10e2d")
	dialogue_style.set_border_width_all(3)
	dialogue_style.set_corner_radius_all(4)
	dialogue_style.shadow_color = Color(0.82, 0.0, 0.12, 0.72)
	dialogue_style.shadow_size = 16
	dialogue_panel.add_theme_stylebox_override("panel", dialogue_style)
	stage_two_cutscene_layer.add_child(dialogue_panel)

	var dialogue_margin := MarginContainer.new()
	dialogue_margin.add_theme_constant_override("margin_left", 14)
	dialogue_margin.add_theme_constant_override("margin_right", 14)
	dialogue_margin.add_theme_constant_override("margin_top", 8)
	dialogue_margin.add_theme_constant_override("margin_bottom", 8)
	dialogue_panel.add_child(dialogue_margin)

	var dialogue_content := VBoxContainer.new()
	dialogue_content.add_theme_constant_override("separation", 5)
	dialogue_margin.add_child(dialogue_content)

	var dialogue_heading := _make_hud_label("STAGE 2 — OPENING SCENE | GIL", Vector2.ZERO, 17)
	dialogue_heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dialogue_heading.add_theme_color_override("font_color", Color("#ffffff"))
	dialogue_content.add_child(dialogue_heading)

	var dialogue_text := _make_hud_label(STAGE_TWO_OPENING_CUTSCENE_DIALOGUE, Vector2.ZERO, 13)
	dialogue_text.name = "StageTwoCutsceneDialogue"
	dialogue_text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue_text.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dialogue_content.add_child(dialogue_text)

	stage_two_cutscene_audio_player = AudioStreamPlayer.new()
	stage_two_cutscene_audio_player.stream = load("res://images/stage2_mission1_assets/stage 2 cutscene cinematic.mp3") as AudioStream
	stage_two_cutscene_audio_player.finished.connect(_on_stage_two_cinematic_audio_finished)
	add_child(stage_two_cutscene_audio_player)
	stage_two_cutscene_audio_player.play()


func _on_stage_two_cinematic_audio_finished() -> void:
	if is_instance_valid(stage_two_cutscene_audio_player):
		stage_two_cutscene_audio_player.queue_free()
	stage_two_cutscene_audio_player = null
	if is_instance_valid(stage_two_cutscene_layer):
		stage_two_cutscene_layer.queue_free()
	stage_two_cutscene_layer = null
	_start_stage2_driving()


func _show_stage_two_mission_one_briefing() -> void:
	if music_player != null:
		music_player.stop()
	if is_instance_valid(map_layer):
		map_layer.queue_free()
		map_layer = null
	if is_instance_valid(splash_layer):
		splash_layer.queue_free()
	splash_layer = CanvasLayer.new()
	splash_layer.name = "StageTwoMissionOneBriefing"
	splash_layer.layer = 30
	add_child(splash_layer)
	var art := TextureRect.new()
	art.name = "StageTwoBriefingArtwork"
	art.texture = load("res://images/stage2_mission1_assets/Stage 2 mission brief .jpg") as Texture2D
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	art.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material(true)
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	splash_layer.add_child(art)

	# The approved briefing leads into Gil's cinematic, then the driving sequence.
	_create_transition_briefing_panel(
		splash_layer,
		"STAGE 2  —  DEATH DRIVE",
		"Make your way from Woodlawn Park to meet with Al at Toke Cannabis.",
		"CLICK HERE TO BEGIN MISSION",
		_start_stage_two_opening_cinematic
	)



func _create_mission_select_header(stage_title: String, location_title: String, screen_title: String) -> Control:
	var header := Control.new()
	header.name = "MissionSelectHeaderOverlay"
	header.anchor_left = 0.0
	header.anchor_right = 1.0
	header.anchor_top = 0.0
	header.anchor_bottom = 0.0
	header.offset_left = 0.0
	header.offset_right = 0.0
	header.offset_top = 0.0
	header.offset_bottom = 52.0
	header.mouse_filter = Control.MOUSE_FILTER_IGNORE

	var backing := ColorRect.new()
	backing.name = "MissionSelectHeaderBacking"
	backing.color = Color(0.012, 0.010, 0.020, 0.84)
	backing.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	backing.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(backing)

	var display_font := _make_stage_select_font()
	var stage_label := Label.new()
	stage_label.name = "MissionSelectStageTitle"
	stage_label.text = stage_title
	stage_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	stage_label.offset_top = 2.0
	stage_label.offset_bottom = -40.0
	stage_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	stage_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	stage_label.add_theme_font_override("font", display_font)
	stage_label.add_theme_font_size_override("font_size", 9)
	stage_label.add_theme_color_override("font_color", Color("#e5e5e5"))
	stage_label.add_theme_color_override("font_outline_color", Color(0.015, 0.012, 0.02, 0.95))
	stage_label.add_theme_constant_override("outline_size", 2)
	stage_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(stage_label)

	var location_label := Label.new()
	location_label.name = "MissionSelectLocationTitle"
	location_label.text = location_title
	location_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	location_label.offset_top = 10.0
	location_label.offset_bottom = -18.0
	location_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	location_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	location_label.add_theme_font_override("font", display_font)
	location_label.add_theme_font_size_override("font_size", 19)
	location_label.add_theme_color_override("font_color", Color("#f2f0ed"))
	location_label.add_theme_color_override("font_outline_color", Color(0.015, 0.012, 0.02, 0.98))
	location_label.add_theme_constant_override("outline_size", 3)
	location_label.add_theme_color_override("font_shadow_color", Color(0.55, 0.04, 0.08, 0.78))
	location_label.add_theme_constant_override("shadow_offset_x", 0)
	location_label.add_theme_constant_override("shadow_offset_y", 1)
	location_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(location_label)

	var screen_label := Label.new()
	screen_label.name = "MissionSelectScreenTitle"
	screen_label.text = screen_title
	screen_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	screen_label.offset_top = 34.0
	screen_label.offset_bottom = -1.0
	screen_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	screen_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	screen_label.add_theme_font_override("font", display_font)
	screen_label.add_theme_font_size_override("font_size", 9)
	screen_label.add_theme_color_override("font_color", Color("#f4f0ee"))	screen_label.add_theme_color_override("font_outline_color", Color(0.015, 0.012, 0.02, 0.95))
	screen_label.add_theme_constant_override("outline_size", 2)
	screen_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(screen_label)

	var red_accent := ColorRect.new()
	red_accent.name = "MissionSelectHeaderRedAccent"
	red_accent.anchor_left = 0.39
	red_accent.anchor_right = 0.61
	red_accent.anchor_top = 1.0
	red_accent.anchor_bottom = 1.0
	red_accent.offset_top = -1.5
	red_accent.offset_bottom = 0.0
	red_accent.color = Color("#bd102d")
	red_accent.mouse_filter = Control.MOUSE_FILTER_IGNORE
	header.add_child(red_accent)
	return header

func _make_checkpoint_marker(left: float, top: float, right: float, bottom: float, should_pulse: bool = true) -> TextureRect:
	var marker := TextureRect.new()
	marker.texture = MAP_CHECKPOINT_MARKER
	marker.anchor_left = left
	marker.anchor_right = right
	marker.anchor_top = top
	marker.anchor_bottom = bottom
	marker.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	marker.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	marker.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if should_pulse:
		var pulse := create_tween().set_loops()
		pulse.tween_property(marker, "modulate:a", 0.48, 0.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		pulse.tween_property(marker, "modulate:a", 1.0, 0.6).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	return marker


func _show_mcrae_checkpoint_from_map() -> void:
	# This marker is earned only when the player reaches McRae from Leaside.
	# Selecting it resumes at McRae rather than restarting the Leaside mission.
	if not active_slot_unlocked_mcrae:
		return
	if music_player != null:
		music_player.stop()
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	street_panorama = MCRAE_PANORAMA_IMAGE
	world_end = float(street_panorama.get_width())
	current_street = "McRAE DRIVE"
	active_slot_area = "McCrae Drive"
	_save_slot_progress()
	_start_game(world_end - 45.0, 475.0)
	if is_instance_valid(player):
		player.get_child(0).set("facing", -1.0)
		var camera := player.get_node_or_null("Camera2D") as Camera2D
		if camera != null:
			camera.position.x = 0.0
			camera.limit_left = 0
			camera.limit_right = int(world_end)
			camera.reset_smoothing()


func _show_newleaf_checkpoint_from_map() -> void:
	# This checkpoint is available only after the saved progression flag is set.
	if not active_slot_unlocked_newleaf_checkpoint:
		return
	if music_player != null:
		music_player.stop()
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	street_panorama = STREET_PANORAMA_IMAGE
	world_end = float(street_panorama.get_width())
	current_street = "NEWLEAF CRESCENT"
	# Rebuild the full-world atmosphere for Newleaf before revealing the panorama.
	_setup_horror_atmosphere()
	active_slot_area = "Newleaf Crescent"
	_save_slot_progress()
	_start_game(55.0, 475.0)
	if is_instance_valid(player):
		player.get_child(0).set("facing", 1.0)
		var camera := player.get_node_or_null("Camera2D") as Camera2D
		if camera != null:
			camera.position.x = 180.0
			camera.limit_left = 0
			camera.limit_right = int(world_end)
			camera.reset_smoothing()


func _show_woodlawn_checkpoint_from_map() -> void:
	if not active_slot_unlocked_woodlawn_checkpoint:
		return
	if music_player != null:
		music_player.stop()
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	street_panorama = _make_woodlawn_park_panorama()
	world_end = float(street_panorama.get_width())
	current_street = "WOODLAWN PARK"
	# Rebuild fog, lighting and canopy shadows for the road-to-park panorama.
	_setup_horror_atmosphere()
	active_slot_area = "Woodlawn Park"
	_save_slot_progress()
	_start_game(world_end - 320.0, 475.0)
	if is_instance_valid(player):
		player.get_child(0).set("facing", -1.0)
		var camera := player.get_node_or_null("Camera2D") as Camera2D
		if camera != null:
			camera.position.x = 0.0
			camera.limit_left = 0
			camera.limit_right = int(world_end)
			camera.reset_smoothing()


func _show_woodlawn_park_checkpoint_from_map() -> void:
	if not active_slot_unlocked_woodlawn_park_checkpoint:
		return
	if music_player != null:
		music_player.stop()
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	street_panorama = _make_woodlawn_playground_panorama()
	world_end = float(street_panorama.get_width())
	current_street = "WOODLAWN PARK PLAYGROUND"
	active_slot_area = "Woodlawn Park"
	_save_slot_progress()
	_start_game(world_end - 320.0, 475.0)
	if is_instance_valid(player):
		player.get_child(0).set("facing", -1.0)
		var camera := player.get_node_or_null("Camera2D") as Camera2D
		if camera != null:
			camera.position.x = 0.0
			camera.limit_left = 0
			camera.limit_right = int(world_end)
			camera.reset_smoothing()


func _show_leaside_checkpoint_from_map() -> void:
	if music_player != null:
		music_player.stop()
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	awaiting_leaside_briefing = true
	_show_leaside_checkpoint_briefing()

func _play_map_click() -> void:
	if sfx_player == null:
		return
	sfx_player.stream = MAP_CLICK_SOUND
	sfx_player.volume_db = -7.0
	sfx_player.play()

func _show_stage_one_splash() -> void:
	if music_player != null:
		music_player.stop()
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	splash_layer = CanvasLayer.new()
	splash_layer.name = "StageOneMissionBriefing"
	splash_layer.layer = 10
	add_child(splash_layer)

	# Keep the supplied house artwork, but present it like every later
	# transition scene: full-screen, aspect-covered, and atmospherically graded.
	var artwork := TextureRect.new()
	artwork.name = "StageOneBackground"
	artwork.texture = STAGE_ONE_IMAGE
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material()
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	splash_layer.add_child(artwork)

	# This shared briefing builder is intentionally reusable for later stages:
	# each stage can supply its own title, objective, prompt and start action
	# while retaining the same established transition-screen visual language.
	_create_transition_briefing_panel(
		splash_layer,
		"STAGE 1  —  JOHN'S HOUSE",
		"Make your way along Leaside Drive to Woodlawn Park.",
		"CLICK HERE TO BEGIN MISSION",
		_start_stage_one_cutscene
	)


func _create_transition_briefing_panel(
	layer: CanvasLayer,
	heading_text: String,
	objective_text: String,
	prompt_text: String,
	action: Callable
) -> PanelContainer:
	var panel := PanelContainer.new()
	panel.name = "StageOneBriefingPanel" if heading_text.begins_with("STAGE 1") else "StageBriefingPanel"
	panel.anchor_left = 0.10
	panel.anchor_right = 0.90
	panel.anchor_top = 0.68
	panel.anchor_bottom = 0.97
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#08070c")
	panel_style.border_color = Color("#b10e2d")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(9)
	panel_style.shadow_color = Color(0, 0, 0, 0.55)
	panel_style.shadow_size = 8
	panel.add_theme_stylebox_override("panel", panel_style)
	layer.add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 18)
	margin.add_theme_constant_override("margin_right", 18)
	margin.add_theme_constant_override("margin_top", 8)
	margin.add_theme_constant_override("margin_bottom", 8)
	panel.add_child(margin)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 4)
	margin.add_child(content)

	var heading := Label.new()
	heading.name = "StageOneHeading" if heading_text.begins_with("STAGE 1") else "StageHeading"
	heading.text = heading_text
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 25)
	heading.add_theme_color_override("font_color", Color("#ffffff"))
	content.add_child(heading)
