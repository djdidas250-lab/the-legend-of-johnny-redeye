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
var intro_progress_fill: ColorRect
var intro_active := false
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
