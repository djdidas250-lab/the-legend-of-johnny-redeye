extends Node2D

const TITLE_IMAGE := preload("res://images/Gemini_Generated_Image_p080dtp080dtp080.jpeg")
const TITLE_MUSIC := preload("res://images/02 - Title Theme.wav")
const TITLE_CLICK_SOUND := preload("res://images/freesound_community-game-start-6104.mp3")
const TITLE_SCREEN_VOICE := preload("res://images/title_screen_voice.mp3")
const DEATH_SCREEN_IMAGE := preload("res://images/image_df287ed.jpg")
const DEATH_SOUND := preload("res://images/death.mp3")
const PLAYER_DAMAGE_SOUND := preload("res://images/take damage.mp3")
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
var STAGE2_STREET_1: Texture2D
var STAGE2_STREET_2: Texture2D
var STAGE2_STREET_3: Texture2D
var STAGE2_STREET3_CINEMATIC: VideoStream
var STAGE2_MISSION3_FINAL_CINEMATIC: VideoStream
# VideoStreamTheora exposes playback position/finished but no get_length().
# This is the measured duration of the supplied Street 3 source cinematic.
const STAGE2_STREET3_CINEMATIC_DURATION := 120.12
# Source-video transition onsets measured from the uploaded Street 3 cinematic.
const STAGE2_GOLDEN_VARIETY_FIRST_BELL_TIME := 50.75
const STAGE2_CASH_REGISTER_TIME := 81.75
var STAGE2_GOLDEN_VARIETY_BELL: AudioStream
var STAGE2_CASH_REGISTER_SOUND: AudioStream
const STAGE2_GOLDEN_VARIETY_SCENE_PATHS: Array[String] = [
	"res://images/Golden Variety Cut Scene 1.jpg",
	"res://images/Golden Variety Cut Scene 2.jpg",
	"res://images/Golden Variety Cut Scene 3.jpg",
	"res://images/Golden Variety Cut Scene 4.jpg"
]
var STAGE2_GOLDEN_VARIETY_EFFECTS_SCRIPT: Script
var STAGE2_GOLDEN_VARIETY_DOOR_AUDIO: AudioStream
var STAGE2_GOLDEN_VARIETY_DIALOGUE_AUDIO: AudioStream
var STAGE2_GOLDEN_VARIETY_TRUCK_START_AUDIO: AudioStream
var STAGE2_GOLDEN_VARIETY_LETS_ROLL_AUDIO: AudioStream
var STAGE2_GOLDEN_VARIETY_PULL_OUT_AUDIO: AudioStream
# The door-close transient lands near the end of the combined open/close cue.
const STAGE2_GOLDEN_VARIETY_DOOR_CLOSE_LEAD_SECONDS := 1.5
const STAGE2_GOLDEN_VARIETY_TRUCK_START_TAIL_SECONDS := 2.0
var STAGE2_MISSION_TWO_BRIEFING_IMAGE: Texture2D
var STAGE2_MISSION_TWO_MUSIC: AudioStream
var STAGE2_MISSION_TWO_LEFT_IMAGE: Texture2D
var STAGE2_MISSION_TWO_RIGHT_IMAGE: Texture2D
var STAGE2_MISSION_TWO_WOODLAWN_3_IMAGE: Texture2D
var STAGE2_MISSION_TWO_WOODLAWN_4_IMAGE: Texture2D
var STAGE2_MISSION_TWO_WOODLAWN_5_IMAGE: Texture2D
var STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE: Texture2D
var STAGE2_SOUTH_PELHAM_DRIVING_IMAGE: Texture2D
var STAGE2_DRIVING_MUSIC: AudioStream
var STAGE2_TRUCK_CHASSIS_TEXTURE: Texture2D
var STAGE2_TRUCK_CHASSIS_UP_TEXTURE: Texture2D
var STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE: Texture2D
var STAGE2_TRUCK_WHEEL_TEXTURE: Texture2D
var STAGE2_TRUCK_WHEEL_UP_TEXTURE: Texture2D
var STAGE2_TRUCK_WHEEL_DOWN_TEXTURE: Texture2D
var STAGE2_POLICE_CAR_SPRITE_SHEET: Texture2D
var STAGE2_POLICE_LANE_CHANGE_SPRITE_SHEET: Texture2D
var STAGE2_POLICE_CHASSIS_TEXTURE: Texture2D
var STAGE2_POLICE_CHASSIS_UP_TEXTURE: Texture2D
var STAGE2_POLICE_CHASSIS_DOWN_TEXTURE: Texture2D
var STAGE2_POLICE_EXPLOSION_SPRITE_SHEET: Texture2D
var STAGE2_POLICE_EXPLOSION_SOUND: AudioStream
# Exact alpha-component crops measured from the two uploaded source sheets.
# The drive sheet contains 12 independent car frames; no guessed uniform grid is used.
const STAGE2_POLICE_FRAME_RECTS: Array[Rect2i] = [
	Rect2i(5, 20, 220, 130),
	Rect2i(235, 20, 220, 130),
	Rect2i(466, 20, 220, 130),
	Rect2i(696, 20, 220, 130),
	Rect2i(927, 20, 220, 130),
	Rect2i(5, 193, 220, 130),
	Rect2i(235, 193, 220, 130),
	Rect2i(466, 193, 220, 130),
	Rect2i(696, 193, 220, 130),
	Rect2i(927, 193, 220, 130),
	Rect2i(5, 366, 220, 130),
	Rect2i(235, 366, 220, 130),
	Rect2i(466, 366, 220, 130),
	Rect2i(696, 366, 220, 130),
	Rect2i(927, 366, 220, 130),
	Rect2i(5, 538, 220, 130),
	Rect2i(235, 538, 220, 130),
	Rect2i(466, 538, 220, 130),
	Rect2i(696, 538, 220, 130),
	Rect2i(927, 538, 220, 130),
	Rect2i(5, 711, 220, 130),
	Rect2i(235, 711, 220, 130),
	Rect2i(466, 711, 220, 130),
	Rect2i(696, 711, 220, 130),
	Rect2i(927, 711, 220, 130)
]
const STAGE2_POLICE_FRAME_OFFSETS: Array[Vector2i] = [
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5),
	Vector2i(2, 5)
]
const STAGE2_POLICE_LIGHT_POSITIONS: Array[Vector2] = [
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0),
	Vector2(112.0, 40.0)
]
const STAGE2_POLICE_LIGHT_COLORS: Array[Color] = [
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06),
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06),
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06),
	Color(1.0, 0.08, 0.06),
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06),
	Color(0.12, 0.42, 1.0),
	Color(0.12, 0.42, 1.0),
	Color(1.0, 0.08, 0.06)
]
var STAGE2_DRIVING_START_CUE: AudioStream
var STAGE2_TIRE_SCREECH_SOUND: AudioStream
var STAGE2_CAR_COLLISION_SOUND: AudioStream
var STAGE2_CLOWN_IMPACT_SOUNDS: Array[AudioStream] = []
const STAGE2_DRIVING_MUSIC_CINEMATIC_STOP_SECONDS := 45.0
const STAGE2_DRIVING_MUSIC_CINEMATIC_VOLUME_DB := -17.0
const STAGE_SELECT_IMAGE := preload("res://images/stage select screen.jpeg")
const MAP_CHECKPOINT_MARKER := preload("res://images/map_checkpoint_x.svg")
const MAP_MUSIC := preload("res://images/28. Holy Sanctuary.wav")
const STAGE_ONE_MUSIC := preload("res://images/7. Soldier.mp3")
const STAGE_CLEAR_IMAGE := preload("res://images/Stage Cleared.jpeg")
const STAGE_CLEAR_THEME := preload("res://images/Stage Clear Theme.ogg")
const STAGE_CLEAR_SKULL := preload("res://images/Skull_crosshair.png")
const STAGE_CLEAR_BRICK := preload("res://images/Brick_1up.png")
const STAGE_ONE_MUSIC_VOLUME_DB := -15.0
const INTRO_MUSIC_VOLUME_DB := -9.09
const MAP_CLICK_SOUND := preload("res://images/sword-shine.mp3")
const SLINGSHOT_PICKUP_IMAGE := preload("res://images/pngtree-slingshot-tool-childhood-toy-png-image_3901241.jpg")
const BAGGY_PICKUP_IMAGE := preload("res://images/polyethylene-bag-dose-cocaine-concept-260nw-1056752228.jpg")
const SIX_BRICK_PICKUP_IMAGE := preload("res://images/six_brick_stash_source.jpg")
const BRICK_COKE_NOTICE_IMAGE := preload("res://images/Gemini_Generated_Image_mnuc8bmnuc8bmnuc.jpeg")
const BAGGY_NOTICE_IMAGE := preload("res://images/image_108a4396.jpg")
const BAGGY_CLOSE_SOUND := preload("res://images/long sniff.mp3")
const SLINGSHOT_FIRE_SOUND := preload("res://images/freesound_community-ricochet-4-101446.mp3")
const ITEM_COLLECTED_SOUND := preload("res://images/alexis_gaming_cam-item-collected-1-367087.mp3")
const STAGE_ONE_IMAGE := preload("res://images/Stage 1 Begin Mission.jpg")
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
const STREET_PANORAMA_IMAGE := preload("res://images/Newleaf.png")
const MCRAE_FORWARD_IMAGE := preload("res://images/Leaside to McRae.png")
const NEWLEAF_FORWARD_IMAGE := preload("res://images/McRae to NewLeaf.png")
const MCRAE_PANORAMA_IMAGE := preload("res://images/MCrae.png")
const LEASIDE_FORWARD_IMAGE := preload("res://images/Leaside Drive.png")
const LEASIDE_PANORAMA_IMAGE := preload("res://images/Leaside Part 2.png")
const WOODLAWN_BRIEFING_IMAGE := preload("res://images/Newleaf to Leaside (Secret Path).png")
const WOODLAWN_PARK_IMAGE := preload("res://images/Woodlawn Park.png")
const WOODLAWN_PLAYGROUND_BRIEFING_IMAGE := preload("res://images/Woodlawn Enter.png")
const WOODLAWN_PLAYGROUND_IMAGE := preload("res://images/Woodlawn Park.png")
const ENVIRONMENTAL_ATMOSPHERE := preload("res://scripts/environmental_atmosphere.gd")
const STAGE2_VISUAL_EFFECTS := preload("res://scripts/stage2_visual_effects.gd")
# Headlamp UVs are pose-specific because the up/down chassis art changes the visible
# front face. UVs are measured against each active texture, then transformed through
# the live sprite so beams track both lane motion and the authored chassis pose.
const STAGE2_TRUCK_HEADLIGHT_UVS_BY_POSE := {
	"drive": [Vector2(0.916, 0.658), Vector2(0.966, 0.735)],
	"swerve_up": [Vector2(0.916, 0.658), Vector2(0.936, 0.658)],
	"swerve_down": [Vector2(0.879, 0.708), Vector2(0.879, 0.797)]
}
const STAGE2_POLICE_HEADLIGHT_UVS_BY_POSE := {
	"drive": [Vector2(0.932, 0.662), Vector2(0.951, 0.662)],
	"swerve_up": [Vector2(0.932, 0.662), Vector2(0.951, 0.662)],
	"swerve_down": [Vector2(0.951, 0.667), Vector2(0.951, 0.708)]
}

const STREET_CANVAS_HEIGHT := 512.0
# Stage One pursuers retain their physical speed while the 14-frame gait reaches
# a natural cadence. The 24 px visual stride threshold itself remains unchanged.
const STAGE1_CLOWN_WALK_DISTANCE_SCALE := 8.0

func _normalize_street_panorama(source: Texture2D, street_name: String) -> Texture2D:
	# Normalize full-width captures to a shared canvas height while deriving
	# width from the source aspect ratio. Never crop or scale axes independently.
	if source == null:
		push_error("%s panorama texture is missing." % street_name)
		return source
	var panorama := source.get_image()
	if panorama == null or panorama.is_empty() or panorama.get_height() <= 0:
		push_error("%s panorama image is empty." % street_name)
		return source
	var target_width := maxi(1, int(round(float(panorama.get_width()) * STREET_CANVAS_HEIGHT / float(panorama.get_height()))))
	if panorama.get_height() != int(STREET_CANVAS_HEIGHT) or panorama.get_width() != target_width:
		panorama.resize(target_width, int(STREET_CANVAS_HEIGHT), Image.INTERPOLATE_LANCZOS)
	return ImageTexture.create_from_image(panorama)

const MISSION_SELECT_ATMOSPHERE := preload("res://scripts/mission_select_atmosphere.gd")
const CHARACTER_VISUAL := preload("res://scripts/character_visual.gd")
const FIGHTER_BASE := preload("res://scripts/fighter_base.gd")
const DAVY_VISUAL := preload("res://scripts/davy_jones_visual.gd")
const DAVY_HEALTH_BAR := preload("res://scripts/davy_boss_health_bar.gd")
const DAVY_BOSS_MUSIC := preload("res://images/01 - Falling Apart (Prologue).ogg")
const MATTIJUANA_BOSS_MUSIC := preload("res://images/10_Angel With The Scabbed Wings.mp3")
const MATTIJUANA_JOINT_TRANSFORM_AUDIO := preload("res://images/Joint Transform.mp3")
const MATTIJUANA_DEMON_TRANSFORM_AUDIO := preload("res://images/Demon Transform.mp3")
const MATTIJUANA_DEMON_DEATH_AUDIO := preload("res://images/Demon Death.mp3")
const MATTIJUANA_ENTRANCE_START_SCALE := 0.22
const MATTIJUANA_HUMAN_FIGHT_SCALE := 0.62
const MATTIJUANA_INTRO_VOICE := preload("res://images/ElevenLabs_2026-11-25T21_47_21_Angry Rob_pvc_s50_sim75_v4.mp3")
const MATTIJUANA_VISUAL := preload("res://scripts/mattijuana_visual.gd")
const MATTIJUANA_HUMAN_VISUAL := preload("res://scripts/mattijuana_human_visual.gd")
const MATTIJUANA_JOINT_VISUAL := preload("res://scripts/mattijuana_joint_visual.gd")
const MATTIJUANA_TRANSFORM_VISUAL := preload("res://scripts/mattijuana_transform_visual.gd")
const MATTIJUANA_MONSTER_VISUAL := preload("res://scripts/mattijuana_monster_visual.gd")
const MATTIJUANA_MONSTER_TRANSFORM_VISUAL := preload("res://scripts/mattijuana_monster_transform_visual.gd")
const MATTIJUANA_HEALTH_BAR := preload("res://scripts/davy_boss_health_bar.gd")
const DAVY_INTRO_VOICE := preload("res://images/Davy Jones.mp3")
const DAVY_DEATH_AUDIO := preload("res://images/Davy Death.mp3")
# Approved spoken introduction retained as encounter metadata; no legacy dialogue panel is displayed.
const DAVY_INTRO_DIALOGUE := "Johnny Redeye, you little bitch! You think you can just waltz in my neighbourhood and use the secret path leading to Woodlawn Park? I don't think so. Not on my watch. You think this octopus is for show? I'm gonna send you to Davy Jones's locker, bitch!"
const DAVY_BOSS_MUSIC_VOLUME_DB := -11.0
const DAVY_DIALOGUE_MUSIC_VOLUME_DB := -23.0
const SAVE_PATH := "user://dorval_save.cfg"
const MUSIC_RATE := 22050
# 0.55s reveal + 3.0s hold + 0.45s cover = 4.0s total visible transition.
const BRIEFING_DISPLAY_SECONDS := 3.0
const PLAYER_DEPTH_MIN := 420.0
const PLAYER_DEPTH_MAX := 510.0
var world_end := 0.0
var stage2_driving_active := false
var stage2_drive_scroll := 0.0
var stage2_drive_scroll_delta := 0.0
var stage2_drive_lane := 0.0
var stage2_drive_lane_target := 0.0
var stage2_truck_lane_index := 1
var stage2_drive_lane_shift_start := 0.0
var stage2_drive_lane_shift_elapsed := 0.0
var stage2_drive_lane_shift_active := false
var stage2_truck_lane_bump_active := false
var stage2_truck_lane_bump_elapsed := 0.0
var stage2_truck_lane_bump_x_offset := 0.0
var stage2_truck_collision_recoil_active := false
var stage2_last_safe_truck_lane_index := 1
# Directional hold state is reset on every driving-scene entry.
var stage2_drive_up_was_held := false
var stage2_drive_down_was_held := false
var stage2_drive_speed := 260.0
var stage2_blended_panorama: Texture2D
var stage2_mission_two_panorama: Texture2D
var stage2_current_mission := 1
var stage2_mission_two_music_player: AudioStreamPlayer
var stage2_mission_two_sequence_audio_player: AudioStreamPlayer
var stage2_mission_two_briefing_transition_started := false
var stage2_south_pelham_segment_active := false
var stage2_mission_two_preload_started := false
var stage2_mission_two_lightweight_ready := false
var stage2_mission_two_preload_ready := false
var stage2_mission_two_preload_failed := false
var stage2_pipeline_one_started := false
var stage2_pipeline_one_ready := false
var stage2_pipeline_one_failed := false
var stage2_pipeline_one_golden_textures: Dictionary = {}
var stage2_south_pelham_preload_started := false
var stage2_south_pelham_preload_ready := false
var stage2_south_pelham_preload_failed := false
var stage2_enemy_sprite_warmup_layer: CanvasLayer
var stage2_golden_variety_exit_layer: CanvasLayer
var stage2_drive_hud: CanvasLayer
var stage2_menu_layer: CanvasLayer
var stage2_truck_layer: CanvasLayer
var stage2_truck_root: Control
var stage2_truck_calibration_layer: CanvasLayer
var stage2_truck_art: Sprite2D
var stage2_truck_front_wheel: Sprite2D
var stage2_truck_rear_wheel: Sprite2D
var stage2_truck_front_axle: Marker2D
var stage2_truck_rear_axle: Marker2D
var stage2_truck_rear_axle_offsets: Dictionary = {}
var stage2_truck_front_axle_offsets: Dictionary = {}
var stage2_truck_animation_name := "drive"
var stage2_truck_animation_frame := 0
var stage2_truck_animation_elapsed := 0.0
var stage2_truck_animation_frames: Dictionary = {}
var stage2_truck_animation_sheets: Dictionary = {}
var stage2_truck_frame_vertical_offsets: Dictionary = {}
var stage2_truck_chassis_baseline_bottom := 0.0
var stage2_truck_art_home_y := 0.0
var stage2_truck_wheel_spin := 0.0
var stage2_truck_front_wheel_spin := 0.0
var stage2_truck_rear_wheel_spin := 0.0
var stage2_truck_wheel_radius := 79.0
var stage2_truck_drive_scale := 1.0
var stage2_truck_wheel_scale := 1.0
var stage2_truck_front_wheel_scale := 1.0
var stage2_truck_swerve_scales: Dictionary = {}
var stage2_drive_clown_layer: Node2D
var stage2_drive_clowns: Array[Dictionary] = []
var stage2_police_sprite_frames_cache: Dictionary = {}
var stage2_police_layer: Node2D
var stage2_police_wreck_layer: Node2D
var stage2_police_wreck_root: Node2D
var stage2_police_wreck_sprite: AnimatedSprite2D
var stage2_police_older_wreck_roots: Array[Node2D] = []
var stage2_police_older_wreck_sprites: Array[AnimatedSprite2D] = []
var stage2_police_root: Node2D
var stage2_police_sprite: AnimatedSprite2D
var stage2_police_front_axle: Marker2D
var stage2_police_rear_axle: Marker2D
var stage2_police_front_wheel: Sprite2D
var stage2_police_rear_wheel: Sprite2D
var stage2_police_front_wheel_spin := 0.0
var stage2_police_rear_wheel_spin := 0.0
var stage2_police_chassis_scale := 1.0
var stage2_police_wheel_scale := 1.0
var stage2_police_rear_axle_offsets: Dictionary = {}
var stage2_police_front_axle_offsets: Dictionary = {}
var stage2_police_explosion_sprite: AnimatedSprite2D
var stage2_police_explosion_frames_cache: SpriteFrames
var stage2_police_explosion_finished := false
var stage2_police_rubble_hold_remaining := 0.0
var stage2_police_wreck_y := 0.0
var stage2_police_wreck_lane_index := 1
var stage2_police_wreck_impact_active := false
var stage2_police_wreck_contact_sound_played := false
var stage2_police_wreck_impact_elapsed := 0.0
var stage2_police_wreck_impact_start_y := 0.0
var stage2_police_wreck_impact_target_y := 0.0
var stage2_police_wreck_impact_target_lane := 1
var stage2_police_drive_bottom_offset := 0.0
var stage2_police_explosion_bottom_offsets: Array[float] = []
var stage2_police_contact_bump_elapsed := 0.22
var stage2_police_destroy_elapsed := 0.0
var stage2_police_destroy_start_x := 0.0
var stage2_police_light_glow: Sprite2D
var stage2_police_light_glow_texture: Texture2D
var stage2_police_wreck_shadow: Polygon2D
var stage2_texture_visible_bounds_cache: Dictionary = {}
var stage2_texture_alpha_mask_cache: Dictionary = {}
var stage2_texture_contact_edge_cache: Dictionary = {}
var stage2_animation_visible_bounds_cache: Dictionary = {}
var stage2_truck_collision_textures: Array[Texture2D] = []
var stage2_police_collision_textures: Array[Texture2D] = []

enum Stage2PolicePhase {
	APPROACH_PASS,
	ADVANCE_AHEAD,
	HOLD_ENGAGEMENT,
}

# Encounter-owned guard: no RAM eligibility until the cruiser clears the truck footprint.
var stage2_passing_lock := false
# Latches the first confirmed full pass so later frame jitter cannot re-lock RAM.
var stage2_police_pass_completed := false
var stage2_police_phase: int = Stage2PolicePhase.APPROACH_PASS
var stage2_police_phase_timer := 0.0
var stage2_police_screen_x := 0.0
var stage2_police_light_elapsed := 0.0
var stage2_police_lane_index := 1
var stage2_police_lane_swerve_active := false
var stage2_police_lane_swerve_start_y := 0.0
var stage2_police_lane_swerve_target_y := 0.0
var stage2_police_lane_swerve_visual_y := 0.0
var stage2_police_lane_swerve_elapsed := 0.0
var stage2_police_lane_swerve_start_lane := 1
var stage2_police_wrecked := false
var stage2_truck_ram_intent_active := false
var stage2_truck_ram_lunge_elapsed := 0.0
var stage2_truck_ram_lunge_offset := 0.0
var stage2_truck_ram_lunge_active := false
var stage2_police_ram_hit_applied := false
var stage2_police_hp := 1
var stage2_police_scale := 1.05
var stage2_drive_base_y := 0.0
var stage2_drive_exit_started := false
var stage2_driving_music_player: AudioStreamPlayer
var stage2_driving_start_cue_player: AudioStreamPlayer
var stage2_driving_music_elapsed := 0.0
var stage2_driving_music_active := false
var stage2_driving_music_cinematic_timer_active := false
var stage2_street3_cinematic_layer: CanvasLayer
var stage2_mission3_final_cinematic_layer: CanvasLayer
var stage2_street3_cinematic_finished := false
var stage2_street3_final_bell_player: AudioStreamPlayer
const STAGE2_CLOWN_FORWARD_SPEED := 34.0
const STAGE2_ROAD_TOP_RATIO := 0.823
# Top wheel-contact target follows the upper guide mark on the supplied road reference image (row 93.5 of 102).
# Steering spans the measured asphalt depth while keeping tire contact inside
# the road-edge margin. The starting lane remains centred.
const STAGE2_TRUCK_LANE_SHIFT_SECONDS := 0.38
const STAGE2_POLICE_LANE_SWERVE_SECONDS := STAGE2_TRUCK_LANE_SHIFT_SECONDS
const STAGE2_VEHICLE_CLEARANCE_PIXELS := 2.0
# Start the blocked-swerve recoil slightly before the alpha-bound chassis
# rectangles touch, preventing the large truck body from visibly clipping the
# police chassis while preserving a short, readable steering attempt.
const STAGE2_VEHICLE_CONTACT_BUFFER_PIXELS := 12.0
const STAGE2_TRUCK_LANE_BUMP_SECONDS := 0.14
const STAGE2_TRUCK_LANE_BUMP_DISTANCE := 9.0
const STAGE2_TRUCK_SWERVE_FRAME_WEIGHT_TOTAL := 4.65
const STAGE2_ROAD_BOTTOM_RATIO := 0.9765
const STAGE2_TRUCK_CALIBRATION_DEBUG := false
const STAGE2_TRUCK_WHEEL_CONTACT_Y := 139.0
const STAGE2_POLICE_RUBBLE_HOLD_SECONDS := 0.18
const STAGE2_RAM_BUMPER_TARGET_GAP := 4.0
const STAGE2_RAM_BUMPER_MIN_GAP := 0.0
const STAGE2_RAM_BUMPER_MAX_GAP := 8.0
const STAGE2_TRUCK_RAM_LUNGE_DISTANCE := 0.0
const STAGE2_TRUCK_RAM_LUNGE_SECONDS := 0.40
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
var active_slot_unlocked_stage2_mission_two := false
var active_slot_unlocked_stage2_mission_three := false
var active_slot_progress_label := "Stage 1 — Newleaf Crescent"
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


func _run_stage_one_briefing_loading_timer(parent_layer: CanvasLayer, duration: float) -> void:
	# Stage One keeps its established briefing duration and transition timing.
	# This UI is a visual timer only; it does not alter scene loading or handoff.
	if not is_instance_valid(parent_layer) or duration <= 0.0:
		await get_tree().create_timer(maxf(duration, 0.0)).timeout
		return

	var indicator := HBoxContainer.new()
	indicator.name = "BriefingLoadingIndicator"
	indicator.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	indicator.offset_left = -202.0
	indicator.offset_top = -66.0
	indicator.offset_right = -14.0
	indicator.offset_bottom = -14.0
	indicator.alignment = BoxContainer.ALIGNMENT_END
	indicator.add_theme_constant_override("separation", 8)
	indicator.mouse_filter = Control.MOUSE_FILTER_IGNORE
	indicator.z_index = 30
	parent_layer.add_child(indicator)

	var loading_text := Label.new()
	loading_text.name = "LoadingText"
	loading_text.text = "LOADING"
	loading_text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	loading_text.add_theme_font_size_override("font_size", 17)
	loading_text.add_theme_color_override("font_color", Color("#ffb04a"))
	loading_text.add_theme_color_override("font_shadow_color", Color("#6d1d08"))
	loading_text.add_theme_constant_override("shadow_offset_x", 2)
	loading_text.add_theme_constant_override("shadow_offset_y", 2)
	indicator.add_child(loading_text)

	var spinner := IntroFlameSpinner.new()
	spinner.name = "LoadingFlameSpinner"
	spinner.custom_minimum_size = Vector2(44.0, 44.0)
	indicator.add_child(spinner)

	var glow := ColorRect.new()
	glow.name = "IntroProgressGlow"
	glow.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	glow.offset_top = -19.0
	glow.offset_bottom = 5.0
	glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	glow.z_index = 39
	var glow_shader := Shader.new()
	glow_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
	float vertical = exp(-pow((UV.y - 0.5) * 2.6, 2.0));
	float flicker = 0.92 + 0.08 * sin(TIME * 7.0 + UV.x * 19.0);
	COLOR = vec4(vec3(1.0, 0.19, 0.012), vertical * flicker * 0.82);
}
"""
	var glow_material := ShaderMaterial.new()
	glow_material.shader = glow_shader
	glow.material = glow_material
	parent_layer.add_child(glow)

	var track := ColorRect.new()
	track.name = "IntroProgressTrack"
	track.color = Color(0.035, 0.018, 0.012, 0.92)
	track.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
	track.offset_top = -8.0
	track.offset_bottom = -2.0
	track.mouse_filter = Control.MOUSE_FILTER_IGNORE
	track.z_index = 40
	parent_layer.add_child(track)

	var fill := ColorRect.new()
	fill.name = "IntroProgressFill"
	fill.color = Color("#ff6a18")
	fill.anchor_top = 1.0
	fill.anchor_bottom = 1.0
	fill.offset_top = -8.0
	fill.offset_bottom = -2.0
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fill.z_index = 41
	parent_layer.add_child(fill)

	var elapsed := 0.0
	while elapsed < duration and is_instance_valid(parent_layer) and is_instance_valid(fill):
		await get_tree().process_frame
		# The screen (and its child fill) can be freed while this coroutine is
		# suspended. Revalidate both nodes before touching the progress control.
		if not is_instance_valid(parent_layer) or not is_instance_valid(fill):
			return
		elapsed = minf(elapsed + get_process_delta_time(), duration)
		fill.offset_right = get_viewport_rect().size.x * (elapsed / duration)
	if is_instance_valid(fill):
		fill.offset_right = get_viewport_rect().size.x


class TrashCanIcon extends Control:
	func _draw() -> void:
		var ink := Color("#f4f1f2")
		draw_line(Vector2(3.0, 5.0), Vector2(17.0, 5.0), ink, 1.8, true)
		draw_line(Vector2(6.0, 7.0), Vector2(7.0, 17.0), ink, 1.8, true)
		draw_line(Vector2(14.0, 7.0), Vector2(13.0, 17.0), ink, 1.8, true)
		draw_line(Vector2(4.5, 7.0), Vector2(5.5, 18.0), ink, 1.8, true)
		draw_line(Vector2(15.5, 7.0), Vector2(14.5, 18.0), ink, 1.8, true)
		draw_line(Vector2(5.5, 18.0), Vector2(14.5, 18.0), ink, 1.8, true)
		draw_line(Vector2(8.0, 3.0), Vector2(12.0, 3.0), ink, 1.8, true)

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
var davy_boss_health := 10
var davy_human_hits_since_knockdown := 0
var davy_boss_phase := 1
var davy_boss_intro_timer := 0.0
var davy_boss_handoff_timer := 0.0
var davy_boss_attack_cooldown := 1.1
var davy_boss_attack_timer := 0.0
var davy_boss_attack_hit_done := false
var davy_boss_dialogue_layer: CanvasLayer
var davy_boss_health_bar: Node2D
# Screen-space HUD exists only while Davy's actual combat state is active.
var davy_boss_hud_layer: CanvasLayer
var davy_voice_player: AudioStreamPlayer
var davy_death_audio_player: AudioStreamPlayer
var davy_death_audio_finished := false
var davy_death_impact_frame_presented := false
var mattijuana_boss: Node2D
var mattijuana_boss_visual: Sprite2D
var mattijuana_boss_active := false
var mattijuana_boss_state := "inactive"
var mattijuana_dialogue_layer: CanvasLayer
var mattijuana_voice_player: AudioStreamPlayer
var mattijuana_health_bar: Node2D
var mattijuana_boss_hud_layer: CanvasLayer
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
var stage_one_kill_count := 0
var stage_two_kill_count := 0
var stage_two_clown_kill_count := 0
var stage_two_pig_kill_count := 0
var stage_clear_kill_total := 0
var stage_clear_stage_number := 1
var stage_clear_reward_claimed := false
var stage_clear_layer: CanvasLayer
var stage_clear_music_player: AudioStreamPlayer
var stage_clear_tally_finished := false
var stage_clear_sequence_complete := false
var stage_clear_skip_tally := false
var stage_clear_transition_started := false
var stage_clear_prompt_pulse: Tween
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
var player_damage_player: AudioStreamPlayer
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
var stage2_visual_effects: Node2D
var slingshot_projectiles: Array[Dictionary] = []
var slingshot_cooldown := 0.0
var slingshot_shoot_button: Button
var direction_touch_buttons: Dictionary = {}
var combat_touch_buttons: Dictionary = {}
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
	player_damage_player = AudioStreamPlayer.new()
	player_damage_player.name = "JohnnyDamageSound"
	player_damage_player.stream = PLAYER_DAMAGE_SOUND
	player_damage_player.volume_db = -7.0
	add_child(player_damage_player)
	baggy_close_player = AudioStreamPlayer.new()
	baggy_close_player.name = "BaggyNotificationCloseSound"
	baggy_close_player.stream = BAGGY_CLOSE_SOUND
	baggy_close_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(baggy_close_player)
	baggy_close_player.finished.connect(_on_baggy_close_sound_finished)
	_start_title_music()
	_show_title()
	_play_title_screen_voice_once()

func _start_mattijuana_sequence_audio(stream: AudioStream, pitch_scale: float = 1.0, volume_db: float = 0.0) -> AudioStreamPlayer:
	var audio_player := AudioStreamPlayer.new()
	audio_player.process_mode = Node.PROCESS_MODE_ALWAYS
	audio_player.stream = stream
	audio_player.pitch_scale = pitch_scale
	audio_player.volume_db = volume_db
	add_child(audio_player)
	audio_player.play()
	return audio_player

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
	if event is InputEventScreenTouch:
		var touch := event as InputEventScreenTouch
		if touch.pressed:
			for action in combat_touch_buttons:
				var combat_button := combat_touch_buttons[action] as Button
				if is_instance_valid(combat_button) and combat_button.visible and combat_button.get_global_rect().has_point(touch.position):
					if str(action) == "attack":
						_try_punch()
					else:
						_try_fire_slingshot()
					return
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
		if _slot_exists(cfg, i):
			return true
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
	var saved_progress := str(cfg.get_value(section, "progress_label", ""))
	if not saved_progress.is_empty():
		return saved_progress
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
	exit_game.name = "ExitGameHitbox"
	exit_game.pressed.connect(func() -> void: _run_title_button_action(exit_game, _exit_game))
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
	intro_progress_fill.offset_left = 0
	intro_progress_fill.offset_right = 0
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
 COLOR = vec4(vec3(0.68, 0.012, 0.055), alpha);
}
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
	var stage_pulse := create_tween().bind_node(stage_button).set_loops()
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
		var stage_two_pulse := create_tween().bind_node(stage_two_button).set_loops()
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
	button.offset_right = 0
	button.offset_bottom = 0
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
	active_slot_unlocked_stage2_mission_two = false
	active_slot_unlocked_stage2_mission_three = false
	active_slot_progress_label = "Stage 1 — Newleaf Crescent"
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
	cfg.set_value(section, "unlocked_stage2_mission_two", false)
	cfg.set_value(section, "unlocked_stage2_mission_three", false)
	cfg.set_value(section, "progress_label", active_slot_progress_label)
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
		slot_button.pressed.connect(_run_title_button_action.bind(slot_button, Callable(self, "_on_save_slot_selected").bind(i, for_new_game)))
	if not for_new_game:
		var edit := _make_menu_button("EDIT")
		edit.custom_minimum_size = Vector2(280, 46)
		content.add_child(edit)
		edit.pressed.connect(_show_save_slot_editor)
	var cancel := _make_menu_button("CANCEL")
	cancel.custom_minimum_size = Vector2(280, 46)
	content.add_child(cancel)
	cancel.pressed.connect(_cancel_save_slot_picker)

func _show_save_slot_editor() -> void:
	if is_instance_valid(save_slot_layer):
		save_slot_layer.queue_free()
	save_slot_layer = CanvasLayer.new()
	save_slot_layer.layer = 32
	add_child(save_slot_layer)
	var backdrop := ColorRect.new()
	backdrop.color = Color(0.015, 0.025, 0.04, 0.96)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	save_slot_layer.add_child(backdrop)
	var panel := PanelContainer.new()
	panel.anchor_left = 0.14
	panel.anchor_right = 0.86
	panel.anchor_top = 0.22
	panel.anchor_bottom = 0.78
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#08070c")
	style.border_color = Color("#b10e2d")
	style.set_border_width_all(3)
	style.set_corner_radius_all(8)
	panel.add_theme_stylebox_override("panel", style)
	save_slot_layer.add_child(panel)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 12)
	margin.add_theme_constant_override("margin_right", 12)
	margin.add_theme_constant_override("margin_top", 10)
	margin.add_theme_constant_override("margin_bottom", 10)
	panel.add_child(margin)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 7)
	margin.add_child(content)
	var heading := Label.new()
	heading.text = "EDIT SAVE SLOTS"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	heading.custom_minimum_size.y = 34
	heading.add_theme_font_size_override("font_size", 24)
	heading.add_theme_color_override("font_color", Color.WHITE)
	content.add_child(heading)
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		cfg = ConfigFile.new()
	_migrate_legacy_save(cfg)
	for i in range(3):
		var line := HBoxContainer.new()
		line.add_theme_constant_override("separation", 8)
		line.custom_minimum_size.y = 62
		content.add_child(line)
		var slot := _make_menu_button("SAVE SLOT %d\n%s" % [i + 1, _slot_summary(cfg, i)])
		slot.custom_minimum_size = Vector2(280, 62)
		slot.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		slot.disabled = not _slot_exists(cfg, i)
		line.add_child(slot)
		var delete := _make_menu_button("DELETE")
		delete.name = "DeleteSaveSlotButton%d" % (i + 1)
		delete.custom_minimum_size = Vector2(142, 62)
		delete.disabled = not _slot_exists(cfg, i)
		line.add_child(delete)
		var trash_icon := TrashCanIcon.new()
		trash_icon.name = "DeleteTrashCanIcon"
		trash_icon.position = Vector2(10.0, 21.0)
		trash_icon.size = Vector2(20.0, 20.0)
		trash_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		delete.add_child(trash_icon)
		delete.pressed.connect(_show_delete_save_confirmation.bind(i))
	var back := _make_menu_button("BACK")
	back.custom_minimum_size = Vector2(280, 46)
	content.add_child(back)
	back.pressed.connect(_show_save_slot_picker.bind(false))


func _show_delete_save_confirmation(slot_index: int) -> void:
	if not _slot_exists_from_disk(slot_index):
		return
	if is_instance_valid(save_slot_layer):
		save_slot_layer.queue_free()
	save_slot_layer = CanvasLayer.new()
	save_slot_layer.layer = 33
	add_child(save_slot_layer)
	var backdrop := ColorRect.new()
	backdrop.color = Color(0.015, 0.025, 0.04, 0.97)
	backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	save_slot_layer.add_child(backdrop)
	var panel := PanelContainer.new()
	panel.anchor_left = 0.14
	panel.anchor_right = 0.86
	panel.anchor_top = 0.32
	panel.anchor_bottom = 0.70
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#08070c")
	style.border_color = Color("#b10e2d")
	style.set_border_width_all(3)
	style.set_corner_radius_all(8)
	panel.add_theme_stylebox_override("panel", style)
	save_slot_layer.add_child(panel)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 14)
	panel.add_child(content)
	var prompt := Label.new()
	prompt.text = "DELETE SAVE STATE?\\nAre you sure you want to delete Save Slot %d?" % (slot_index + 1)
	prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	prompt.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	prompt.add_theme_color_override("font_color", Color.WHITE)
	content.add_child(prompt)
	var actions := HBoxContainer.new()
	content.add_child(actions)
	var yes := _make_menu_button("YES — DELETE")
	yes.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	actions.add_child(yes)
	yes.pressed.connect(_delete_save_slot.bind(slot_index))
	var no := _make_menu_button("NO — CANCEL")
	no.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	actions.add_child(no)
	no.pressed.connect(_show_save_slot_editor)

func _slot_exists_from_disk(slot_index: int) -> bool:
	if slot_index < 0 or slot_index > 2:
		return false
	var cfg := ConfigFile.new()
	return cfg.load(SAVE_PATH) == OK and _slot_exists(cfg, slot_index)

func _delete_save_slot(slot_index: int) -> void:
	if slot_index < 0 or slot_index > 2:
		return
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	var section := _slot_section(slot_index)
	if cfg.has_section(section):
		cfg.erase_section(section)
	if cfg.save(SAVE_PATH) != OK:
		push_error("Could not delete the selected save slot.")
		return
	if active_save_slot == slot_index:
		active_save_slot = -1
	_show_save_slot_editor()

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
	active_stage_id = "stage_two" if bool(cfg.get_value(_slot_section(slot_index), "unlocked_stage2", false)) else "woodlawn_suburbs"
	var section := _slot_section(slot_index)
	active_slot_unlocked_leaside = bool(cfg.get_value(section, "unlocked_leaside", false))
	active_slot_unlocked_mcrae = bool(cfg.get_value(section, "unlocked_mcrae", false))
	active_slot_unlocked_newleaf_checkpoint = bool(cfg.get_value(section, "unlocked_newleaf_checkpoint", false))
	active_slot_unlocked_woodlawn_checkpoint = bool(cfg.get_value(section, "unlocked_woodlawn_checkpoint", false))
	active_slot_unlocked_woodlawn_park_checkpoint = bool(cfg.get_value(section, "unlocked_woodlawn_park_checkpoint", false))
	active_slot_unlocked_stage2 = bool(cfg.get_value(section, "unlocked_stage2", false))
	active_slot_unlocked_stage2_mission_two = bool(cfg.get_value(section, "unlocked_stage2_mission_two", false))
	active_slot_unlocked_stage2_mission_three = bool(cfg.get_value(section, "unlocked_stage2_mission_three", false))
	active_slot_progress_label = str(cfg.get_value(section, "progress_label", _slot_summary(cfg, slot_index)))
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
	map_layer = CanvasLayer.new()
	map_layer.layer = 10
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
		if active_slot_unlocked_stage2_mission_two:
			_add_stage_two_mission_two_marker()
		if active_slot_unlocked_stage2_mission_three:
			_add_stage_two_mission_three_marker()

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
	stage_return.pressed.connect(_run_title_button_action.bind(stage_return, _return_to_stage_select))
	map_layer.add_child(stage_return)
	var stage_return_pulse := stage_return.create_tween().bind_node(stage_return).set_loops()
	stage_return_pulse.tween_property(stage_return, "modulate:a", 0.70, 1.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	stage_return_pulse.tween_property(stage_return, "modulate:a", 1.0, 1.15).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)



func _add_stage_two_mission_one_marker() -> void:
	# Restored from commit 1c923e8: the annotated 1079x458 reference places
	# Mission One on Woodlawn Road immediately above the Woodlawn Park label.
	# Keep the compact marker footprint from the later approved refinement.
	var marker := _make_checkpoint_marker(0.873, 0.1625, 0.943, 0.3025, false)
	marker.name = "StageTwoMissionOneMarker"
	map_layer.add_child(marker)
	# Mission One is the active marker only until Mission Two is unlocked.
	if not active_slot_unlocked_stage2_mission_two:
		var pulse := create_tween().bind_node(marker).set_loops()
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
	hitbox.pressed.connect(_play_map_click)
	hitbox.pressed.connect(_show_stage_two_mission_one_briefing)
	map_layer.add_child(hitbox)



func _add_stage_two_mission_two_marker() -> void:
	# Mission Two is the Woodlawn Road–Clare checkpoint. Keep the X the same
	# footprint as Mission One; it appears only after the Mission Two briefing
	# has actually appeared and its unlock has been saved.
	var marker := _make_checkpoint_marker(0.455, 0.14, 0.525, 0.28, false)
	marker.name = "StageTwoMissionTwoMarker"
	map_layer.add_child(marker)
	if not active_slot_unlocked_stage2_mission_three:
		var pulse := create_tween().bind_node(marker).set_loops()
		pulse.tween_property(marker, "modulate:a", 0.58, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
		pulse.tween_property(marker, "modulate:a", 1.0, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	var hitbox := Button.new()
	hitbox.name = "StageTwoMissionTwoHitbox"
	hitbox.anchor_left = 0.42
	hitbox.anchor_right = 0.56
	hitbox.anchor_top = 0.09
	hitbox.anchor_bottom = 0.29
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
	hitbox.pressed.connect(_play_map_click)
	hitbox.pressed.connect(_show_stage_two_mission_two_briefing)
	map_layer.add_child(hitbox)


func _add_stage_two_mission_three_marker() -> void:
	# Supplied map is 1079x458. The Woodlawn/South Pelham road-junction
	# centre is measured at (50, 109) px, normalized to the full map viewport.
	var marker := _make_checkpoint_marker(0.0113, 0.1680, 0.0813, 0.3080, false)
	marker.name = "StageTwoMissionThreeMarker"
	map_layer.add_child(marker)
	var pulse := create_tween().bind_node(marker).set_loops()
	pulse.tween_property(marker, "modulate:a", 0.58, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	pulse.tween_property(marker, "modulate:a", 1.0, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	var hitbox := Button.new()
	hitbox.name = "StageTwoMissionThreeHitbox"
	hitbox.anchor_left = 0.0
	hitbox.anchor_right = 0.10
	hitbox.anchor_top = 0.145
	hitbox.anchor_bottom = 0.33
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
	hitbox.pressed.connect(_play_map_click)
	hitbox.pressed.connect(_show_stage_two_mission_three_briefing)
	map_layer.add_child(hitbox)


func _show_stage_two_mission_three_briefing() -> void:
	if not active_slot_unlocked_stage2_mission_three:
		return
	_show_stage_two_south_pelham_briefing()


func _start_stage2_driving(mission_two: bool = false) -> void:
	# Enter Stage 2 driving from the Mission One cinematic or Mission Two briefing.
	if is_instance_valid(stage2_enemy_sprite_warmup_layer):
		stage2_enemy_sprite_warmup_layer.queue_free()
	stage2_enemy_sprite_warmup_layer = null
	# Clear the previous scene while preserving the active save slot.
	_clear_gameplay_for_menu()
	if is_instance_valid(map_layer):
		map_layer.queue_free()
		map_layer = null
	# Preserve the atmosphere controller prepared by the active loading pipeline.
	# Rebuilding it here would create avoidable work during the handoff.
	# Reuse the panorama and atmosphere prepared behind the opening cinematic.
	stage2_current_mission = 2 if mission_two else 1
	if not is_instance_valid(horror_atmosphere):
		_setup_stage2_driving_atmosphere()
	else:
		horror_atmosphere.visible = true
	stage2_driving_active = true
	# Match Mission One's left-to-right travel exactly: begin at panorama x=0,
	# keep the truck on the left side of the screen, and advance the positive
	# scroll offset so the road moves left beneath Johnny as he drives right.
	stage2_drive_scroll = 0.0
	stage2_drive_lane = 0.0
	stage2_drive_lane_target = 0.0
	stage2_drive_lane_shift_start = 0.0
	stage2_drive_lane_shift_elapsed = 0.0
	stage2_drive_lane_shift_active = false
	stage2_drive_up_was_held = false
	stage2_drive_down_was_held = false
	stage2_drive_speed = 260.0
	stage2_drive_exit_started = false
	game_started = true
	player = null
	street_panorama = null
	_clear_touch_directions()
	queue_redraw()

	# Reveal the already-built driving scene in the same handoff frame.
	if is_instance_valid(stage2_drive_hud): stage2_drive_hud.visible = true
	if is_instance_valid(stage2_truck_layer): stage2_truck_layer.visible = true
	if is_instance_valid(stage2_drive_clown_layer): stage2_drive_clown_layer.visible = true
	if mission_two:
		if not is_instance_valid(stage2_police_layer):
			_create_stage2_police_encounter()
		if is_instance_valid(stage2_police_layer):
			stage2_police_layer.visible = true
	else:
		_clear_stage2_police_encounter(true)
	if is_instance_valid(stage2_menu_layer): stage2_menu_layer.visible = true
	if not mission_two:
		_start_stage2_driving_music()
		stage2_driving_start_cue_player = _play_stage2_one_shot(STAGE2_DRIVING_START_CUE, "Stage2DrivingStartCue")
	# Mission Two's Dragula player is deliberately left running from the
	# briefing; do not create, restart, or replace it at this handoff.

	# The complete truck, HUD, menu and clown wave were prebuilt during the cinematic.




func _setup_stage2_driving_atmosphere() -> void:
	# Rebuild both the panorama atmosphere and reusable driving effects during
	# the relevant briefing pipeline, never on the first visible gameplay frame.
	if is_instance_valid(stage2_visual_effects):
		stage2_visual_effects.queue_free()
	stage2_visual_effects = null
	if is_instance_valid(horror_atmosphere):
		remove_child(horror_atmosphere)
		horror_atmosphere.free()
	horror_atmosphere = null
	if stage2_blended_panorama == null:
		material = null
		light_mask = 1
		return
	var viewport := get_viewport_rect().size
	var panorama_width := viewport.y * float(stage2_blended_panorama.get_width()) / float(stage2_blended_panorama.get_height())
	var atmosphere_street := "NEWLEAF CRESCENT" if stage2_current_mission == 1 else ("SOUTH PELHAM ROAD" if stage2_current_mission == 3 else "WOODLAWN PARK")
	light_mask = 2
	material = ENVIRONMENTAL_ATMOSPHERE.create_background_grade_material(0.72)
	horror_atmosphere = ENVIRONMENTAL_ATMOSPHERE.new()
	horror_atmosphere.name = "Stage2PanoramaAtmosphere"
	horror_atmosphere.call("configure", panorama_width, atmosphere_street, true, viewport.x, viewport.y)
	horror_atmosphere.position = Vector2(-stage2_drive_scroll, 0.0)
	add_child(horror_atmosphere)
	stage2_visual_effects = STAGE2_VISUAL_EFFECTS.new()
	stage2_visual_effects.name = "Stage2CinematicVisualEffects"
	stage2_visual_effects.call("configure", panorama_width, viewport.y, viewport.x)
	var effects_parent: Node = stage2_truck_layer if is_instance_valid(stage2_truck_layer) else self
	effects_parent.add_child(stage2_visual_effects)

func _prepare_stage2_driving_scene(prepare_clowns: bool = true, prepare_truck: bool = true) -> void:
	# Controls/menu and truck are separate preparation stages. The cinematic
	# can render between them; the large panorama/enemy wave remain for briefing.
	if not is_instance_valid(stage2_drive_hud) or not is_instance_valid(stage2_menu_layer):
		stage2_drive_hud = CanvasLayer.new()
		stage2_drive_hud.name = "Stage2DrivingControls"
		stage2_drive_hud.layer = 60
		add_child(stage2_drive_hud)
		_create_stage2_driving_menu()
		_add_stage2_drive_touch_button("RAM ▲", Vector2(-166, -150), "ram_up", Vector2(82, 58), 17)
		_add_stage2_drive_touch_button("RAM ▼", Vector2(-166, -76), "ram_down", Vector2(82, 58), 17)
		if not InputMap.has_action("ram_up"):
			InputMap.add_action("ram_up")
		if not InputMap.has_action("ram_down"):
			InputMap.add_action("ram_down")
	if prepare_truck and not is_instance_valid(stage2_truck_root):
		_prepare_stage2_driving_truck()
	if prepare_clowns and stage2_blended_panorama != null and is_instance_valid(stage2_truck_root) and not is_instance_valid(stage2_drive_clown_layer):
		_create_stage2_drive_clowns()
	if is_instance_valid(stage2_drive_hud): stage2_drive_hud.visible = false
	if is_instance_valid(stage2_truck_layer): stage2_truck_layer.visible = false
	if is_instance_valid(stage2_drive_clown_layer): stage2_drive_clown_layer.visible = false
	if is_instance_valid(stage2_menu_layer): stage2_menu_layer.visible = false


func _await_stage2_resource_paths(resource_paths: Array[String], pipeline_name: String) -> bool:
	for resource_path in resource_paths:
		if not ResourceLoader.exists(resource_path):
			push_error("%s is missing required resource: %s" % [pipeline_name, resource_path])
			return false
		if ResourceLoader.has_cached(resource_path):
			if resource_path.begins_with("res://images/Golden Variety Cut Scene "):
				stage2_pipeline_one_golden_textures[resource_path] = ResourceLoader.load(resource_path)
			continue
		var request_error := ResourceLoader.load_threaded_request(resource_path, "", true)
		if request_error != OK and request_error != ERR_BUSY:
			push_error("%s could not queue resource %s (error %d)." % [pipeline_name, resource_path, request_error])
			return false
	for resource_path in resource_paths:
		if ResourceLoader.has_cached(resource_path):
			if resource_path.begins_with("res://images/Golden Variety Cut Scene "):
				stage2_pipeline_one_golden_textures[resource_path] = ResourceLoader.load(resource_path)
			continue
		var wait_frames := 0
		var load_status := ResourceLoader.load_threaded_get_status(resource_path)
		while load_status == ResourceLoader.THREAD_LOAD_IN_PROGRESS and wait_frames < 1800:
			await get_tree().process_frame
			wait_frames += 1
			load_status = ResourceLoader.load_threaded_get_status(resource_path)
		if load_status != ResourceLoader.THREAD_LOAD_LOADED:
			push_error("%s resource did not finish loading: %s (status %d)." % [pipeline_name, resource_path, load_status])
			return false
		var loaded_resource := ResourceLoader.load_threaded_get(resource_path)
		if loaded_resource == null:
			push_error("%s returned a null resource: %s" % [pipeline_name, resource_path])
			return false
		if resource_path.begins_with("res://images/Golden Variety Cut Scene "):
			stage2_pipeline_one_golden_textures[resource_path] = loaded_resource
	return true


func _stage2_mission_one_scene_is_prepared() -> bool:
	return stage2_blended_panorama != null and is_instance_valid(stage2_drive_hud) and is_instance_valid(stage2_menu_layer) and is_instance_valid(stage2_truck_layer) and is_instance_valid(stage2_truck_root) and is_instance_valid(stage2_truck_art) and is_instance_valid(stage2_drive_clown_layer) and is_instance_valid(horror_atmosphere) and not is_instance_valid(stage2_police_layer) and stage2_drive_clowns.size() >= 12 and stage2_pipeline_one_golden_textures.size() == STAGE2_GOLDEN_VARIETY_SCENE_PATHS.size()


func _run_stage2_pipeline_one_preload() -> void:
	if stage2_pipeline_one_started:
		return
	stage2_pipeline_one_started = true
	stage_two_kill_count = 0
	stage_two_clown_kill_count = 0
	stage_two_pig_kill_count = 0
	stage2_pipeline_one_ready = false
	stage2_pipeline_one_failed = false
	stage2_pipeline_one_golden_textures.clear()
	stage2_current_mission = 1
	var resource_paths: Array[String] = [
		"res://images/Street 1.jpg", "res://images/Street 2.jpg", "res://images/Street 3.jpg",
		"res://videos/stage2_street3_cinematic.ogv",
		"res://images/stage2_mission1_assets/Stage 2 cinematic cutscene.jpg",
		"res://images/stage2_mission1_assets/stage 2 cutscene cinematic.mp3",
		"res://images/Golden Variety Cut Scene 1.jpg", "res://images/Golden Variety Cut Scene 2.jpg",
		"res://images/Golden Variety Cut Scene 3.jpg", "res://images/Golden Variety Cut Scene 4.jpg",
		"res://scripts/golden_variety_effects.gd",
		"res://images/Golden Variety bell.mp3", "res://images/Cash Register.mp3",
		"res://images/car door open and close.mp3", "res://images/Golden Variety Cut Scene.mp3",
		"res://images/Truck Start.mp3", "res://images/lets roll.mp3", "res://images/pull out screech.mp3",
		"res://images/mission 2 brief.jpg",
		"res://images/The Offspring - Smash - The Offspring - Bad Habit.mp3",
		"res://images/Truck chassis.png", "res://images/Chassis up.png", "res://images/Chassis down.png",
		"res://images/wheel.png", "res://images/Wheel up.png", "res://images/Wheel down.png",
		"res://images/Yippee.mp3", "res://images/Tire Screech.mp3",
		"res://images/universfield-character-fall-impact-352287.mp3",
		"res://images/universfield-slime-impact-352473.mp3",
		"res://images/universfield-wet-squelch-impact-352302.mp3",
		"res://images/clown_1_new.png", "res://images/sprites/clown_enemy/clown_walk_14.png",
		"res://scripts/environmental_atmosphere.gd",
		"res://scripts/stage2_visual_effects.gd"
	]
	print("[STAGE 2 PIPELINE 1] RESOURCE_BATCH_BEGIN count=", resource_paths.size())
	var resources_ready := await _await_stage2_resource_paths(resource_paths, "Stage 2 Pipeline 1")
	if not resources_ready:
		stage2_pipeline_one_failed = true
		return
	STAGE2_STREET_1 = load("res://images/Street 1.jpg") as Texture2D
	STAGE2_STREET_2 = load("res://images/Street 2.jpg") as Texture2D
	STAGE2_STREET_3 = load("res://images/Street 3.jpg") as Texture2D
	STAGE2_STREET3_CINEMATIC = load("res://videos/stage2_street3_cinematic.ogv") as VideoStream
	STAGE2_GOLDEN_VARIETY_BELL = load("res://images/Golden Variety bell.mp3") as AudioStream
	STAGE2_CASH_REGISTER_SOUND = load("res://images/Cash Register.mp3") as AudioStream
	STAGE2_GOLDEN_VARIETY_EFFECTS_SCRIPT = load("res://scripts/golden_variety_effects.gd") as Script
	STAGE2_GOLDEN_VARIETY_DOOR_AUDIO = load("res://images/car door open and close.mp3") as AudioStream
	STAGE2_GOLDEN_VARIETY_DIALOGUE_AUDIO = load("res://images/Golden Variety Cut Scene.mp3") as AudioStream
	STAGE2_GOLDEN_VARIETY_TRUCK_START_AUDIO = load("res://images/Truck Start.mp3") as AudioStream
	STAGE2_GOLDEN_VARIETY_LETS_ROLL_AUDIO = load("res://images/lets roll.mp3") as AudioStream
	STAGE2_GOLDEN_VARIETY_PULL_OUT_AUDIO = load("res://images/pull out screech.mp3") as AudioStream
	STAGE2_MISSION_TWO_BRIEFING_IMAGE = load("res://images/mission 2 brief.jpg") as Texture2D
	STAGE2_DRIVING_MUSIC = load("res://images/The Offspring - Smash - The Offspring - Bad Habit.mp3") as AudioStream
	STAGE2_TRUCK_CHASSIS_TEXTURE = load("res://images/Truck chassis.png") as Texture2D
	STAGE2_TRUCK_CHASSIS_UP_TEXTURE = load("res://images/Chassis up.png") as Texture2D
	STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE = load("res://images/Chassis down.png") as Texture2D
	STAGE2_TRUCK_WHEEL_TEXTURE = load("res://images/wheel.png") as Texture2D
	STAGE2_TRUCK_WHEEL_UP_TEXTURE = load("res://images/Wheel up.png") as Texture2D
	STAGE2_TRUCK_WHEEL_DOWN_TEXTURE = load("res://images/Wheel down.png") as Texture2D
	STAGE2_DRIVING_START_CUE = load("res://images/Yippee.mp3") as AudioStream
	STAGE2_TIRE_SCREECH_SOUND = load("res://images/Tire Screech.mp3") as AudioStream
	STAGE2_CLOWN_IMPACT_SOUNDS = [
		load("res://images/universfield-character-fall-impact-352287.mp3") as AudioStream,
		load("res://images/universfield-slime-impact-352473.mp3") as AudioStream,
		load("res://images/universfield-wet-squelch-impact-352302.mp3") as AudioStream
	]
	if STAGE2_STREET_1 == null or STAGE2_STREET_2 == null or STAGE2_STREET_3 == null or STAGE2_STREET3_CINEMATIC == null or STAGE2_GOLDEN_VARIETY_BELL == null or STAGE2_CASH_REGISTER_SOUND == null or STAGE2_GOLDEN_VARIETY_EFFECTS_SCRIPT == null or STAGE2_GOLDEN_VARIETY_DOOR_AUDIO == null or STAGE2_GOLDEN_VARIETY_DIALOGUE_AUDIO == null or STAGE2_GOLDEN_VARIETY_TRUCK_START_AUDIO == null or STAGE2_GOLDEN_VARIETY_LETS_ROLL_AUDIO == null or STAGE2_GOLDEN_VARIETY_PULL_OUT_AUDIO == null or STAGE2_MISSION_TWO_BRIEFING_IMAGE == null or STAGE2_DRIVING_MUSIC == null or STAGE2_TRUCK_CHASSIS_TEXTURE == null or STAGE2_TRUCK_CHASSIS_UP_TEXTURE == null or STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE == null or STAGE2_TRUCK_WHEEL_TEXTURE == null or STAGE2_TRUCK_WHEEL_UP_TEXTURE == null or STAGE2_TRUCK_WHEEL_DOWN_TEXTURE == null or STAGE2_DRIVING_START_CUE == null or STAGE2_TIRE_SCREECH_SOUND == null or STAGE2_CLOWN_IMPACT_SOUNDS.size() != 3:
		stage2_pipeline_one_failed = true
		push_error("Stage 2 Pipeline 1 could not bind every Mission One and Golden Variety resource.")
		return
	stage2_mission_two_panorama = null
	stage2_blended_panorama = null
	await _build_stage2_blended_panorama()
	_clear_stage2_police_encounter(true)
	for golden_path in STAGE2_GOLDEN_VARIETY_SCENE_PATHS:
		var golden_texture := ResourceLoader.load(golden_path) as Texture2D
		if golden_texture != null:
			stage2_pipeline_one_golden_textures[golden_path] = golden_texture
	stage2_drive_scroll = 0.0
	stage2_drive_scroll_delta = 0.0
	stage2_drive_lane = 0.0
	stage2_drive_lane_target = 0.0
	stage2_truck_lane_index = 1
	_prepare_stage2_driving_scene()
	_setup_stage2_driving_atmosphere()
	if is_instance_valid(stage2_visual_effects):
		await stage2_visual_effects.call("prewarm_rendering")
	if is_instance_valid(horror_atmosphere):
		horror_atmosphere.visible = false
	stage2_pipeline_one_ready = _stage2_mission_one_scene_is_prepared()
	stage2_pipeline_one_failed = not stage2_pipeline_one_ready
	print("[STAGE 2 PIPELINE 1] ", "READY" if stage2_pipeline_one_ready else "FAILED", " clowns=", stage2_drive_clowns.size(), " golden_textures=", stage2_pipeline_one_golden_textures.size(), " police_layer=", is_instance_valid(stage2_police_layer))


func _prepare_stage2_driving_truck() -> void:
	if is_instance_valid(stage2_truck_root):
		return
	# Truck sprite-sheet extraction is isolated from controls/menu creation.
	stage2_truck_layer = CanvasLayer.new()
	stage2_truck_layer.name = "Stage2TemporaryTruckLayer"
	stage2_truck_layer.layer = 24
	add_child(stage2_truck_layer)
	# This layer is created after the controls/menu preparation pass, so hide it
	# here as well. The cinematic covers the scene visually, but the prebuilt
	# truck must remain explicitly hidden until the briefing handoff.
	stage2_truck_layer.visible = false
	var viewport := get_viewport_rect().size
	stage2_truck_root = Control.new()
	stage2_truck_root.name = "TemporaryPickupTruck"
	stage2_truck_root.size = Vector2(330, 150)
	stage2_truck_root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage2_truck_layer.add_child(stage2_truck_root)
	var road_top_y := viewport.y * STAGE2_ROAD_TOP_RATIO
	var road_bottom_y := viewport.y * STAGE2_ROAD_BOTTOM_RATIO
	stage2_drive_base_y = (road_top_y + road_bottom_y) * 0.5 - STAGE2_TRUCK_WHEEL_CONTACT_Y
	stage2_truck_root.position = Vector2(viewport.x * 0.24, stage2_drive_base_y)
	stage2_truck_root.z_as_relative = false
	stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)
	if _stage2_prepare_truck_frames():
		var truck_art := Sprite2D.new()
		truck_art.name = "Stage2TruckChassis"
		truck_art.centered = true
		truck_art.scale = Vector2(stage2_truck_drive_scale, stage2_truck_drive_scale)
		truck_art.hframes = 1
		truck_art.vframes = 1
		truck_art.frame = 0
		truck_art.position = Vector2(165.0, 69.5 + 18.5 * stage2_truck_drive_scale)
		stage2_truck_art_home_y = truck_art.position.y
		truck_art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
		# Keep the complete truck above same-depth enemies. Wheels remain one
		# relative draw step above this chassis, so enemies cannot show between them.
		truck_art.z_index = 1
		truck_art.z_as_relative = true
		stage2_truck_art = truck_art
		stage2_truck_root.add_child(truck_art)
		stage2_truck_rear_axle = Marker2D.new()
		stage2_truck_rear_axle.name = "RearAxlePivot"
		truck_art.add_child(stage2_truck_rear_axle)
		stage2_truck_front_axle = Marker2D.new()
		stage2_truck_front_axle.name = "FrontAxlePivot"
		truck_art.add_child(stage2_truck_front_axle)
		stage2_truck_rear_wheel = Sprite2D.new()
		stage2_truck_rear_wheel.name = "RearWheel"
		stage2_truck_rear_wheel.texture = STAGE2_TRUCK_WHEEL_TEXTURE
		stage2_truck_rear_wheel.centered = true
		stage2_truck_rear_wheel.scale = Vector2.ONE * stage2_truck_wheel_scale
		stage2_truck_rear_wheel.z_index = 1
		stage2_truck_rear_wheel.z_as_relative = true
		stage2_truck_rear_wheel.modulate = Color.WHITE
		stage2_truck_rear_axle.add_child(stage2_truck_rear_wheel)
		stage2_truck_front_wheel = Sprite2D.new()
		stage2_truck_front_wheel.name = "FrontWheel"
		stage2_truck_front_wheel.texture = STAGE2_TRUCK_WHEEL_TEXTURE
		stage2_truck_front_wheel.centered = true
		stage2_truck_front_wheel.scale = Vector2.ONE * stage2_truck_wheel_scale
		stage2_truck_front_wheel.z_index = 1
		stage2_truck_front_wheel.z_as_relative = true
		stage2_truck_front_wheel.modulate = Color.WHITE
		stage2_truck_front_axle.add_child(stage2_truck_front_wheel)
		if STAGE2_TRUCK_CALIBRATION_DEBUG:
			_stage2_create_truck_axle_debug_marker(stage2_truck_rear_axle, "RearAxleDebugMarker", Color("#ff4b4b"))
			_stage2_create_truck_axle_debug_marker(stage2_truck_front_axle, "FrontAxleDebugMarker", Color("#55e6ff"))
			# Keep the readout fixed to the screen, clear of the truck artwork.
			stage2_truck_calibration_layer = CanvasLayer.new()
			stage2_truck_calibration_layer.name = "Stage2TruckCalibrationLayer"
			stage2_truck_calibration_layer.layer = 29
			add_child(stage2_truck_calibration_layer)
			var calibration_label := Label.new()
			calibration_label.name = "Stage2TruckCalibrationReadout"
			calibration_label.position = Vector2(92.0, 10.0)
			calibration_label.size = Vector2(760.0, 34.0)
			calibration_label.z_index = 100
			calibration_label.add_theme_font_size_override("font_size", 13)
			calibration_label.add_theme_color_override("font_color", Color("#ffffff"))
			calibration_label.add_theme_color_override("font_shadow_color", Color("#05030a"))
			calibration_label.add_theme_constant_override("shadow_offset_x", 2)
			calibration_label.add_theme_constant_override("shadow_offset_y", 2)
			calibration_label.add_theme_constant_override("outline_size", 3)
			calibration_label.add_theme_color_override("font_outline_color", Color("#08060d"))
			stage2_truck_calibration_layer.add_child(calibration_label)
		_stage2_set_truck_animation("drive")
		_stage2_lock_truck_wheel_visuals()


func _create_stage2_driving_menu() -> void:
	# Keep the Stage One dropdown's exact visual treatment and three navigation
	# actions. A dedicated higher CanvasLayer keeps it above the truck artwork.
	stage2_menu_layer = CanvasLayer.new()
	stage2_menu_layer.name = "Stage2DrivingMenu"
	stage2_menu_layer.layer = 30
	add_child(stage2_menu_layer)
	var menu_button := Button.new()
	menu_button.name = "Stage2DrivingHamburgerButton"
	menu_button.text = "—"
	menu_button.position = Vector2(32, 24)
	menu_button.size = Vector2(48, 40)
	menu_button.focus_mode = Control.FOCUS_NONE
	menu_button.add_theme_font_size_override("font_size", 23)
	menu_button.add_theme_color_override("font_color", Color(0.72, 0.76, 0.79, 0.72))
	menu_button.add_theme_color_override("font_hover_color", Color(0.9, 0.93, 0.95, 0.9))
	var invisible_menu_style := StyleBoxEmpty.new()
	menu_button.add_theme_stylebox_override("normal", invisible_menu_style)
	menu_button.add_theme_stylebox_override("hover", invisible_menu_style)
	menu_button.add_theme_stylebox_override("pressed", invisible_menu_style)
	menu_button.add_theme_stylebox_override("focus", invisible_menu_style)
	stage2_menu_layer.add_child(menu_button)
	var menu_panel := PanelContainer.new()
	menu_panel.name = "Stage2DrivingDropdownPanel"
	menu_panel.position = Vector2(32, 74)
	menu_panel.custom_minimum_size = Vector2(250, 170)
	menu_panel.visible = false
	var menu_panel_style := StyleBoxFlat.new()
	menu_panel_style.bg_color = Color("#08070c")
	menu_panel_style.border_color = Color("#a90f2b")
	menu_panel_style.set_border_width_all(2)
	menu_panel_style.set_corner_radius_all(4)
	menu_panel_style.shadow_color = Color(0.72, 0.0, 0.10, 0.62)
	menu_panel_style.shadow_size = 14
	menu_panel_style.content_margin_left = 5.0
	menu_panel_style.content_margin_right = 5.0
	menu_panel_style.content_margin_top = 5.0
	menu_panel_style.content_margin_bottom = 5.0
	menu_panel.add_theme_stylebox_override("panel", menu_panel_style)
	stage2_menu_layer.add_child(menu_panel)
	var menu_contents := VBoxContainer.new()
	menu_panel.add_child(menu_contents)
	var title_button := _make_menu_button("RETURN TO TITLE SCREEN")
	title_button.name = "ReturnToTitleScreenButton"
	title_button.custom_minimum_size = Vector2(240, 48)
	title_button.pressed.connect(_return_to_title_screen)
	menu_contents.add_child(title_button)
	var stage_select_button := _make_menu_button("RETURN TO STAGE SELECT")
	stage_select_button.name = "ReturnToStageSelectButton"
	stage_select_button.custom_minimum_size = Vector2(240, 48)
	stage_select_button.pressed.connect(_return_to_stage_select)
	menu_contents.add_child(stage_select_button)
	var mission_select_button := _make_menu_button("RETURN TO MISSION SELECT")
	mission_select_button.name = "ReturnToMissionSelectButton"
	mission_select_button.custom_minimum_size = Vector2(240, 48)
	mission_select_button.pressed.connect(_return_to_mission_select)
	menu_contents.add_child(mission_select_button)
	menu_button.pressed.connect(func(): menu_panel.visible = not menu_panel.visible)


func _clear_stage2_driving_layers() -> void:
	_reset_stage2_encounter_transients()
	stage2_driving_active = false
	_stop_stage2_driving_start_cue()
	if is_instance_valid(stage2_driving_music_player):
		stage2_driving_music_player.stop()
		stage2_driving_music_player.queue_free()
	stage2_driving_music_player = null
	if is_instance_valid(stage2_mission_two_music_player):
		stage2_mission_two_music_player.stop()
		stage2_mission_two_music_player.queue_free()
	stage2_mission_two_music_player = null
	if is_instance_valid(stage2_mission_two_sequence_audio_player):
		stage2_mission_two_sequence_audio_player.stop()
		stage2_mission_two_sequence_audio_player.queue_free()
	stage2_mission_two_sequence_audio_player = null
	if is_instance_valid(stage2_golden_variety_exit_layer):
		stage2_golden_variety_exit_layer.queue_free()
	stage2_golden_variety_exit_layer = null
	if is_instance_valid(stage2_menu_layer):
		stage2_menu_layer.queue_free()
	stage2_menu_layer = null
	if is_instance_valid(stage2_drive_hud):
		stage2_drive_hud.queue_free()
	stage2_drive_hud = null
	direction_touch_buttons.erase("move_up")
	direction_touch_buttons.erase("move_down")
	direction_touch_buttons.erase("ram_up")
	direction_touch_buttons.erase("ram_down")
	if is_instance_valid(stage2_truck_calibration_layer):
		stage2_truck_calibration_layer.queue_free()
	stage2_truck_calibration_layer = null
	if is_instance_valid(stage2_truck_layer):
		stage2_truck_layer.queue_free()
	stage2_truck_layer = null
	if is_instance_valid(stage2_drive_clown_layer):
		stage2_drive_clown_layer.queue_free()
	stage2_drive_clown_layer = null
	_clear_stage2_police_encounter()
	if is_instance_valid(stage2_street3_cinematic_layer):
		stage2_street3_cinematic_layer.queue_free()
	stage2_street3_cinematic_layer = null
	stage2_truck_root = null
	stage2_truck_art = null
	stage2_drive_clowns.clear()
	# A teardown invalidates the prebuilt scene even when the panorama texture
	# remains cached. The next Mission Two X press must rebuild all live nodes.
	stage2_mission_two_preload_started = false
	stage2_mission_two_lightweight_ready = false
	stage2_mission_two_preload_ready = false
	stage2_mission_two_preload_failed = false
	stage2_mission_two_briefing_transition_started = false
	stage2_south_pelham_segment_active = false
	stage2_pipeline_one_started = false
	stage2_pipeline_one_ready = false
	stage2_pipeline_one_failed = false
	stage2_pipeline_one_golden_textures.clear()
	stage2_south_pelham_preload_started = false
	stage2_south_pelham_preload_ready = false
	stage2_south_pelham_preload_failed = false



func _create_stage2_drive_clowns() -> void:
	_clear_stage2_drive_clowns()
	if stage2_blended_panorama == null or not is_instance_valid(stage2_truck_root):
		return
	stage2_drive_clown_layer = Node2D.new()
	stage2_drive_clown_layer.name = "Stage2DrivingClownEnemies"
	# Keep all road actors in the truck's shared CanvasLayer so their
	# ground-contact z_index values sort them consistently by road depth.
	stage2_truck_layer.add_child(stage2_drive_clown_layer)

	var viewport := get_viewport_rect().size
	var panorama_width := viewport.y * float(stage2_blended_panorama.get_width()) / float(stage2_blended_panorama.get_height())
	var road_scroll_limit := maxf(0.0, panorama_width - viewport.x)
	var encounter_count := clampi(int(ceil(road_scroll_limit / 105.0)) + 4, 12, 24)
	if stage2_current_mission == 2:
		# The previous four late-road encounters are now included in this
		# preloaded full-road wave, preserving the total encounter density.
		encounter_count = clampi(int(ceil(road_scroll_limit / 78.0)) + 8, 20, 34)
	# Keep a dense stream of encounters across the full drive instead of only
	# three to six isolated enemies. The first group is visible immediately.
	var first_hit_scroll := 112.0
	# Living clowns also advance independently at 34px/s, as they did before.
	# Place the final encounter so that this pursuit plus panorama travel brings
	# it to the truck shortly before the panorama reaches its final scroll edge.
	var final_encounter_road_progress := maxf(0.0, road_scroll_limit - 120.0)
	var last_hit_scroll := maxf(first_hit_scroll + 180.0, final_encounter_road_progress + STAGE2_CLOWN_FORWARD_SPEED * final_encounter_road_progress / maxf(stage2_drive_speed, 1.0))
	var truck_front_x := stage2_truck_root.position.x + 304.0
	var road_top_y := viewport.y * STAGE2_ROAD_TOP_RATIO
	var road_bottom_y := viewport.y * STAGE2_ROAD_BOTTOM_RATIO
	# Keep feet close to the true road edges; the sprite body extends upward
	# from this ground point, so it does not need a large inset from the bottom.
	var clown_foot_margin := 2.0
	# Spread initial foot positions across the full usable road depth instead
	# of keeping every clown clustered around the truck's centre line.
	var drive_lane_bounds := _get_stage2_truck_lane_bounds(viewport.y)
	var lane_offsets := [drive_lane_bounds.x, drive_lane_bounds.y, _stage2_lane_offset_for_index(1), drive_lane_bounds.x, _stage2_lane_offset_for_index(1), drive_lane_bounds.y]

	for i in range(encounter_count):
		var progress := float(i) / float(maxi(encounter_count - 1, 1))
		var hit_scroll := lerpf(first_hit_scroll, last_hit_scroll, progress)
		var clown_visual := CHARACTER_VISUAL.new() as Sprite2D
		clown_visual.name = "Stage2DrivingClown_%02d" % (i + 1)
		clown_visual.set("is_rival", true)
		clown_visual.z_index = 1
		stage2_drive_clown_layer.add_child(clown_visual)
		# Explicitly initialize the rival pose after the node enters the tree.
		# This guarantees the first visible texture is a clown idle cell, not
		# the default John/player locomotion pose.
		clown_visual.set("is_rival", true)
		clown_visual.set("facing", -1.0)
		clown_visual.set("rival_display_scale", 0.5)
		clown_visual.set("walking", true)
		clown_visual.call("_update_pose")
		var initial_screen_x := truck_front_x + hit_scroll
		var initial_ground_y: float = clampf(stage2_drive_base_y + STAGE2_TRUCK_WHEEL_CONTACT_Y + float(lane_offsets[i % lane_offsets.size()]), road_top_y + clown_foot_margin, road_bottom_y - clown_foot_margin)
		# Sprite2D is centered: position is the image centre, not the feet.
		# Use the actual rendered texture height and scale so the complete
		# clown frame stays above the road's lower edge.
		var clown_foot_offset := float(clown_visual.call("get_ground_contact_offset"))
		var initial_anchor_y := initial_ground_y - clown_foot_offset
		clown_visual.z_index = clampi(roundi(initial_ground_y), -4096, 4096)
		clown_visual.set("base_position", Vector2(initial_screen_x, initial_anchor_y))
		clown_visual.position = Vector2(initial_screen_x, initial_anchor_y)
		stage2_drive_clowns.append({
			"visual": clown_visual,
			"world_x": truck_front_x + hit_scroll,
			"lane_offset": lane_offsets[i % lane_offsets.size()],
			"lane_phase": float(i) * 0.83,
			"current_lane_offset": lane_offsets[i % lane_offsets.size()],
			"hit": false,
			"elapsed": 0.0
		})


func _stage2_clown_forward_world_x(world_x: float, delta: float) -> float:
	# Match Stage One's 34 px/s pursuit speed in the road's world coordinates.
	# The panorama scroll remains the truck's movement; this is independent
	# clown locomotion toward the truck, not a second change to truck speed.
	return world_x - STAGE2_CLOWN_FORWARD_SPEED * maxf(delta, 0.0)


func _stage2_clown_depth_index(ground_y: float) -> int:
	# Compare the clown's feet with the truck's live wheel-contact line.
	# The truck chassis/wheels retain their existing +1 child z-index: a clown
	# at the same depth stays behind it, while any clown genuinely nearer the
	# camera is promoted past that child layer even when rounded pixel depths tie.
	var truck_ground_y := stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y
	var clown_depth := roundi(ground_y)
	var truck_depth := roundi(truck_ground_y)
	if ground_y > truck_ground_y and clown_depth <= truck_depth + 1:
		clown_depth = truck_depth + 2
	return clampi(clown_depth, -4096, 4096)


func _update_stage2_drive_clowns(delta: float, horizontal_travel: float = -1.0) -> void:
	if not is_instance_valid(stage2_drive_clown_layer) or not is_instance_valid(stage2_truck_root):
		return
	# Stage Two's visible gait is driven by the actual road-scroll distance,
	# because the scrolling panorama carries the clown across the screen. Keep
	# the independent 34px/s forward pursuit only as a fallback for callers
	# that do not supply a road-travel measurement.
	var clown_forward_distance := STAGE2_CLOWN_FORWARD_SPEED * delta
	var clown_gait_distance := absf(horizontal_travel) if horizontal_travel >= 0.0 else clown_forward_distance * STAGE1_CLOWN_WALK_DISTANCE_SCALE
	var viewport := get_viewport_rect().size
	var road_top_y := viewport.y * STAGE2_ROAD_TOP_RATIO
	var road_bottom_y := viewport.y * STAGE2_ROAD_BOTTOM_RATIO
	var lane_bounds := _get_stage2_truck_lane_bounds(viewport.y)
	# Use nearly the full road depth. The clown anchor is calculated from its
	# feet, so keeping the foot point inside this margin keeps the full sprite
	# visible without forcing the character into the road's centre.
	var clown_foot_margin := 2.0
	var wheel_y := stage2_drive_base_y + STAGE2_TRUCK_WHEEL_CONTACT_Y
	var truck_front_x := stage2_truck_root.position.x + 304.0
	var truck_rear_x := stage2_truck_root.position.x + 26.0
	var truck_wheel_y := stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y

	for i in range(stage2_drive_clowns.size() - 1, -1, -1):
		var encounter: Dictionary = stage2_drive_clowns[i]
		var clown_visual := encounter.get("visual") as Sprite2D
		if not is_instance_valid(clown_visual):
			stage2_drive_clowns.remove_at(i)
			continue

		var already_hit := bool(encounter.get("hit", false))
		# Living clowns walk toward the approaching truck relative to the road.
		# Pause their locomotion during the shared Stage One headbutt action and
		# freeze world position entirely once the bumper collision starts.
		if not already_hit and str(clown_visual.get("action_kind")) == "":
			encounter["world_x"] = _stage2_clown_forward_world_x(float(encounter["world_x"]), delta)
			clown_visual.set("walking", true)
			clown_visual.call("advance_clown_walk_distance", clown_gait_distance)
		var screen_x := float(encounter["world_x"]) - stage2_drive_scroll
		if already_hit:
			# A struck clown stays attached to the moving road until its complete
			# Stage One fall and grounded-pose hold emit the completion signal.
			var death_ground_y := float(encounter.get("current_ground_y", wheel_y))
			clown_visual.z_index = _stage2_clown_depth_index(death_ground_y)
			var death_anchor_y := death_ground_y - float(clown_visual.call("get_ground_contact_offset"))
			clown_visual.base_position = Vector2(screen_x, death_anchor_y)
			clown_visual.position = clown_visual.base_position
			continue

		# Preserve each enemy's assigned road depth. No idle sine-wave bobbing:
		# lane positions stay distinct and the truck's own steering remains the
		# only player-controlled lane movement.
		# Use the same measured three-lane bounds for enemy assignment and
		# player steering. The former +/-42px clamp truncated the expanded upper
		# and lower lanes, so clowns in those lanes could never match the truck.
		var requested_lane_offset := clampf(float(encounter["lane_offset"]), lane_bounds.x, lane_bounds.y)
		var clown_ground_y := clampf(wheel_y + requested_lane_offset, road_top_y + clown_foot_margin, road_bottom_y - clown_foot_margin)
		var current_lane_offset := clown_ground_y - wheel_y
		encounter["current_lane_offset"] = current_lane_offset
		var clown_foot_offset := float(clown_visual.call("get_ground_contact_offset"))
		var clown_anchor_y := clown_ground_y - clown_foot_offset
		# Compare the unclipped assigned lane centres, not independently clamped
		# sprite screen positions, so edge safety cannot change lane identity.
		var lane_match_tolerance := maxf(4.0, (lane_bounds.y - lane_bounds.x) * 0.10)
		var same_lane := absf(requested_lane_offset - stage2_drive_lane) <= lane_match_tolerance

		# Enemies use the same Stage One headbutt attack when they reach the
		# truck's front on the same lane. The short visual lunge is toward the
		# truck; it does not alter world_x or add movement to the road scroll.
		var attack_cooldown := maxf(0.0, float(encounter.get("attack_cooldown", 0.0)) - delta)
		var attacking := bool(encounter.get("attacking", false))
		var attack_elapsed := float(encounter.get("attack_elapsed", 0.0))
		if not attacking and same_lane and absf(screen_x - truck_front_x) <= 62.0 and attack_cooldown <= 0.0:
			attacking = true
			attack_elapsed = 0.0
			attack_cooldown = 1.55
			clown_visual.call("play_headbutt")
		var attack_lunge_offset := 0.0
		if attacking:
			attack_elapsed += delta
			if attack_elapsed >= 0.35:
				attacking = false
				attack_elapsed = 0.0
			else:
				var lunge_progress := clampf(attack_elapsed / 0.35, 0.0, 1.0)
				attack_lunge_offset = -14.0 * sin(lunge_progress * PI)
		encounter["attacking"] = attacking
		encounter["attack_elapsed"] = attack_elapsed
		encounter["attack_cooldown"] = attack_cooldown

		# CharacterVisual restores base_position every frame; keep the attack
		# lunge in that base transform so the pose cannot snap back between ticks.
		clown_visual.base_position = Vector2(screen_x + attack_lunge_offset, clown_anchor_y)
		clown_visual.position = clown_visual.base_position
		clown_visual.z_index = _stage2_clown_depth_index(clown_ground_y)
		encounter["current_ground_y"] = clown_ground_y

		# A missed enemy remains alive after the truck passes. It is removed only
		# after the complete rendered sprite has crossed the left screen edge.
		var rendered_half_width := float(clown_visual.texture.get_width()) * absf(clown_visual.scale.x) * 0.5 if clown_visual.texture != null else 0.0
		if screen_x + rendered_half_width < -8.0:
			clown_visual.queue_free()
			stage2_drive_clowns.remove_at(i)
			continue

		# The pickup bumper and clown art both have transparent margins. Keep
		# the established collision window and impact sounds unchanged.
		var inside_bumper_span := screen_x <= truck_front_x + 34.0 and screen_x >= truck_rear_x - 58.0
		if same_lane and inside_bumper_span:
			encounter["hit"] = true
			stage_two_kill_count += 1
			stage_two_clown_kill_count += 1
			encounter["elapsed"] = 0.0
			encounter["attacking"] = false
			clown_visual.set("walking", false)
			clown_visual.connect(
				"death_animation_finished",
				Callable(self, "_on_stage2_drive_clown_death_animation_finished").bind(clown_visual),
				CONNECT_ONE_SHOT
			)
			clown_visual.call("play_death")
			_spawn_stage2_clown_impact_effect(Vector2(screen_x, clown_ground_y), clown_ground_y)
			_play_stage2_clown_impact_sound()
		stage2_drive_clowns[i] = encounter


func _make_stage2_clown_splatter_particle_texture() -> Texture2D:
	var image := Image.create(16, 16, false, Image.FORMAT_RGBA8)
	image.fill(Color.TRANSPARENT)
	for y in range(16):
		for x in range(16):
			var distance := Vector2(float(x) - 7.5, float(y) - 7.5).length() / 7.5
			if distance <= 1.0:
				var alpha := pow(1.0 - distance, 1.6)
				image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
	return ImageTexture.create_from_image(image)


func _spawn_stage2_clown_impact_effect(impact_position: Vector2, ground_y: float) -> void:
	if not is_instance_valid(stage2_drive_clown_layer):
		return
	# Keep the entire effect inside the existing Stage 2 road-actor layer so
	# its ground depth sorts against the clown and truck exactly like gameplay.
	var effect_root := Node2D.new()
	effect_root.name = "Stage2ClownImpactEffect"
	effect_root.position = impact_position
	effect_root.z_index = _stage2_clown_depth_index(ground_y)
	stage2_drive_clown_layer.add_child(effect_root)

	# Irregular road-level splat: it appears immediately, then dries/fades out
	# rather than leaving a permanent mark on the scrolling road.
	var road_splat := Polygon2D.new()
	road_splat.name = "RoadBloodSplat"
	road_splat.polygon = PackedVector2Array([
		Vector2(-18.0, -2.0), Vector2(-13.0, -8.0), Vector2(-6.0, -6.0),
		Vector2(-2.0, -14.0), Vector2(4.0, -8.0), Vector2(12.0, -11.0),
		Vector2(10.0, -3.0), Vector2(19.0, 1.0), Vector2(10.0, 5.0),
		Vector2(7.0, 12.0), Vector2(0.0, 7.0), Vector2(-8.0, 11.0),
		Vector2(-9.0, 4.0), Vector2(-19.0, 5.0)
	])
	road_splat.color = Color(0.30, 0.006, 0.022, 0.82)
	effect_root.add_child(road_splat)
	var splat_tween := effect_root.create_tween()
	splat_tween.tween_property(road_splat, "modulate:a", 0.0, 1.05)
	splat_tween.finished.connect(effect_root.queue_free)

	# A compact one-shot particle burst carries the impact away from the
	# truck's nose. The generated dot texture is tiny and cached by the engine.
	var spray := CPUParticles2D.new()
	spray.name = "BloodSpray"
	spray.texture = _make_stage2_clown_splatter_particle_texture()
	spray.amount = 16
	spray.lifetime = 0.42
	spray.one_shot = true
	spray.explosiveness = 0.96
	spray.direction = Vector2(-1.0, -0.12)
	spray.spread = 78.0
	spray.gravity = Vector2(0.0, 115.0)
	spray.initial_velocity_min = 72.0
	spray.initial_velocity_max = 168.0
	spray.damping_min = 24.0
	spray.damping_max = 62.0
	spray.scale_amount_min = 0.24
	spray.scale_amount_max = 0.58
	spray.color = Color(0.48, 0.008, 0.028, 0.92)
	spray.z_index = 1
	effect_root.add_child(spray)
	spray.finished.connect(spray.queue_free)
	spray.emitting = true

	# Two restrained foreground flecks sell the camera hit without covering
	# the driving lanes. They remain in the same fixed-screen gameplay layer.
	for fleck_index in range(2):
		var fleck := Polygon2D.new()
		fleck.name = "ForegroundBloodFleck_%d" % (fleck_index + 1)
		var radius := 2.4 if fleck_index == 0 else 1.7
		fleck.polygon = PackedVector2Array([
			Vector2(-radius, -radius * 0.6), Vector2(radius * 0.7, -radius),
			Vector2(radius, radius * 0.4), Vector2(-radius * 0.2, radius)
		])
		fleck.color = Color(0.42, 0.004, 0.022, 0.78)
		fleck.position = Vector2(-22.0 - float(fleck_index) * 15.0, -18.0 + float(fleck_index) * 13.0)
		effect_root.add_child(fleck)
		var fleck_tween := effect_root.create_tween()
		fleck_tween.tween_property(fleck, "modulate:a", 0.0, 0.34 + float(fleck_index) * 0.08)


func _on_stage2_drive_clown_death_animation_finished(clown_visual: Sprite2D) -> void:
	# Match Stage One cleanup: the sprite stays on the road for all six death
	# frames plus the complete 0.85-second grounded-pose hold.
	for i in range(stage2_drive_clowns.size() - 1, -1, -1):
		var encounter: Dictionary = stage2_drive_clowns[i]
		if encounter.get("visual") == clown_visual:
			stage2_drive_clowns.remove_at(i)
			break
	if is_instance_valid(clown_visual):
		clown_visual.queue_free()


func _clear_stage2_drive_clowns() -> void:
	stage2_drive_clowns.clear()
	if is_instance_valid(stage2_drive_clown_layer):
		stage2_drive_clown_layer.queue_free()
	stage2_drive_clown_layer = null



func _prepare_stage2_police_sprite_assets() -> void:
	if stage2_police_sprite_frames_cache.is_empty():
		stage2_police_sprite_frames_cache = _make_stage2_police_sprite_frames()
		if stage2_police_sprite_frames_cache.is_empty():
			push_error("Police car animation assets could not be prepared; Mission Two will continue without the encounter.")
			return
		print("[MISSION 2 PRELOAD] POLICE_CAR_FRAMES_READY drive=25")
	stage2_police_collision_textures.clear()
	var police_frames: SpriteFrames = stage2_police_sprite_frames_cache.get("frames") as SpriteFrames
	if police_frames == null:
		return
	for animation_name in ["drive", "swerve_up", "swerve_down"]:
		if not police_frames.has_animation(animation_name):
			continue
		for frame_index in range(police_frames.get_frame_count(animation_name)):
			var frame_texture := police_frames.get_frame_texture(animation_name, frame_index)
			if frame_texture != null:
				stage2_police_collision_textures.append(frame_texture)



func _make_stage2_police_sprite_frames() -> Dictionary:
	# This factory is also exercised by the off-scene gameplay smoke test, before
	# Mission Two's asynchronous preload has necessarily assigned the globals.
	# Resolve the authored chassis resources here as a safe fallback so both the
	# test and an early encounter initialization use the same three source files.
	if STAGE2_POLICE_CHASSIS_TEXTURE == null:
		STAGE2_POLICE_CHASSIS_TEXTURE = load("res://images/Clown chassis.png") as Texture2D
	if STAGE2_POLICE_CHASSIS_UP_TEXTURE == null:
		STAGE2_POLICE_CHASSIS_UP_TEXTURE = load("res://images/Clown chassis up.png") as Texture2D
	if STAGE2_POLICE_CHASSIS_DOWN_TEXTURE == null:
		STAGE2_POLICE_CHASSIS_DOWN_TEXTURE = load("res://images/Clown chassis down.png") as Texture2D
	if STAGE2_POLICE_CHASSIS_TEXTURE == null or STAGE2_POLICE_CHASSIS_UP_TEXTURE == null or STAGE2_POLICE_CHASSIS_DOWN_TEXTURE == null:
		push_error("Police car chassis rig requires straight, upward, and downward chassis artwork.")
		return {}
	var frames := SpriteFrames.new()
	frames.add_animation("drive")
	frames.set_animation_speed("drive", 9.0)
	frames.set_animation_loop("drive", true)
	var light_positions: Array[Vector2] = []
	var light_colors: Array[Color] = []
	for i in range(STAGE2_POLICE_LIGHT_POSITIONS.size()):
		frames.add_frame("drive", STAGE2_POLICE_CHASSIS_TEXTURE)
		light_positions.append(STAGE2_POLICE_LIGHT_POSITIONS[i])
		light_colors.append(STAGE2_POLICE_LIGHT_COLORS[i])
	frames.add_animation("swerve_up")
	frames.set_animation_speed("swerve_up", 1.0 / STAGE2_POLICE_LANE_SWERVE_SECONDS)
	frames.set_animation_loop("swerve_up", false)
	frames.add_frame("swerve_up", STAGE2_POLICE_CHASSIS_UP_TEXTURE)
	frames.add_animation("swerve_down")
	frames.set_animation_speed("swerve_down", 1.0 / STAGE2_POLICE_LANE_SWERVE_SECONDS)
	frames.set_animation_loop("swerve_down", false)
	frames.add_frame("swerve_down", STAGE2_POLICE_CHASSIS_DOWN_TEXTURE)
	stage2_police_rear_axle_offsets = {
		"drive": Vector2(-357.0, 291.571984704),
		"swerve_up": Vector2(-291.2, 312.8),
		"swerve_down": Vector2(-396.312, 283.30848)
	}
	stage2_police_front_axle_offsets = {
		"drive": Vector2(416.16, 291.571984704),
		"swerve_up": Vector2(475.3686, 261.12),
		"swerve_down": Vector2(312.032, 308.085)
	}
	var chassis_width := float(STAGE2_POLICE_CHASSIS_TEXTURE.get_width())
	var chassis_height := float(STAGE2_POLICE_CHASSIS_TEXTURE.get_height())
	if chassis_width <= 0.0 or chassis_height <= 0.0:
		return {}
	# Double the complete police car assembly. Wheels and axle pivots are children
	# of the chassis sprite, so this scales their rendered size together exactly once.
	stage2_police_chassis_scale = (224.0 / chassis_width) * 1.34
	stage2_police_wheel_scale = _stage2_wheel_scale_for_texture(STAGE2_TRUCK_WHEEL_TEXTURE) * 0.96
	return {"frames": frames, "light_positions": light_positions, "light_colors": light_colors}


func _make_stage2_police_light_glow_texture() -> Texture2D:
	var image := Image.create(64, 64, false, Image.FORMAT_RGBA8)
	image.fill(Color.TRANSPARENT)
	for y in range(64):
		for x in range(64):
			var radius := Vector2(float(x) - 31.5, float(y) - 31.5).length() / 31.5
			if radius <= 1.0:
				var alpha := pow(1.0 - radius, 2.2) * 0.92
				image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
	return ImageTexture.create_from_image(image)





func _make_stage2_police_explosion_frames() -> SpriteFrames:
	var source_image := STAGE2_POLICE_EXPLOSION_SPRITE_SHEET.get_image()
	if source_image == null:
		return null
	if source_image.is_compressed() and source_image.decompress() != OK:
		return null
	source_image.convert(Image.FORMAT_RGBA8)

	# Pig 2.png is a flush 4-column x 3-row sheet (1152 x 864).
	# Each artwork cell is exactly 288 x 288; the former 4 x 4 split
	# incorrectly sliced each 288 px artwork row into 216 px bands.
	const SHEET_WIDTH := 1152
	const SHEET_HEIGHT := 864
	const FRAME_COLUMNS := 4
	const FRAME_ROWS := 3
	const FRAME_WIDTH := 288
	const FRAME_HEIGHT := 288
	if source_image.get_width() != SHEET_WIDTH or source_image.get_height() != SHEET_HEIGHT:
		push_error("Police explosion sprite sheet dimensions changed; expected 1152x864.")
		return null

	var frames := SpriteFrames.new()
	frames.add_animation("explosion")
	frames.set_animation_speed("explosion", 14.0)
	frames.set_animation_loop("explosion", false)
	for row in range(FRAME_ROWS):
		for column in range(FRAME_COLUMNS):
			var source_rect := Rect2i(
				column * FRAME_WIDTH,
				row * FRAME_HEIGHT,
				FRAME_WIDTH,
				FRAME_HEIGHT
			)
			var frame_image := source_image.get_region(source_rect)
			frames.add_frame("explosion", ImageTexture.create_from_image(frame_image))
	if frames.get_frame_count("explosion") != FRAME_COLUMNS * FRAME_ROWS:
		push_error("Police explosion sprite extraction did not produce all 12 artwork frames.")
		return null
	return frames


func _create_stage2_police_encounter(preserve_wreck: bool = false) -> void:
	if preserve_wreck:
		_reset_stage2_encounter_transients()
		stage2_police_phase = Stage2PolicePhase.APPROACH_PASS
		stage2_police_phase_timer = 0.0
		stage2_police_wrecked = false
		stage2_police_hp = 1
		stage2_police_explosion_finished = false
		stage2_police_rubble_hold_remaining = 0.0
		stage2_police_explosion_sprite = null
		stage2_police_wreck_shadow = null
		stage2_police_destroy_elapsed = 0.0
		stage2_police_destroy_start_x = 0.0
		if is_instance_valid(stage2_police_layer):
			stage2_police_layer.queue_free()
		stage2_police_layer = null
		stage2_police_root = null
		stage2_police_sprite = null
		stage2_police_front_axle = null
		stage2_police_rear_axle = null
		stage2_police_front_wheel = null
		stage2_police_rear_wheel = null
		stage2_police_light_glow = null
	else:
		_clear_stage2_police_encounter()
	stage2_police_hp = 1
	stage2_police_explosion_finished = false
	stage2_police_rubble_hold_remaining = 0.0
	stage2_police_wreck_y = 0.0
	stage2_police_wreck_lane_index = 1
	stage2_police_wreck_impact_active = false
	stage2_police_wreck_impact_elapsed = 0.0
	stage2_police_wreck_impact_start_y = 0.0
	stage2_police_wreck_impact_target_y = 0.0
	stage2_police_wreck_impact_target_lane = 1
	stage2_police_contact_bump_elapsed = 0.22
	stage2_police_lane_swerve_active = false
	stage2_police_lane_swerve_elapsed = 0.0
	stage2_police_destroy_elapsed = 0.0
	stage2_police_destroy_start_x = 0.0
	stage2_police_light_elapsed = 0.0
	if stage2_current_mission != 2 or not is_instance_valid(stage2_truck_root):
		return
	if stage2_police_sprite_frames_cache.is_empty():
		_prepare_stage2_police_sprite_assets()
	if stage2_police_sprite_frames_cache.is_empty():
		return
	if not is_instance_valid(stage2_police_wreck_layer):
		stage2_police_wreck_layer = Node2D.new()
		stage2_police_wreck_layer.name = "Stage2PersistentPoliceWrecks"
		stage2_truck_layer.add_child(stage2_police_wreck_layer)
	stage2_police_layer = Node2D.new()
	stage2_police_layer.name = "Stage2MissionTwoPoliceCar"
	# Police, truck, wreck, and clowns share one canvas for Y-based depth sorting.
	stage2_truck_layer.add_child(stage2_police_layer)
	stage2_police_root = Node2D.new()
	stage2_police_root.name = "PoliceCarEncounterRoot"
	stage2_police_root.z_as_relative = false
	stage2_police_layer.add_child(stage2_police_root)
	stage2_police_sprite = AnimatedSprite2D.new()
	stage2_police_sprite.name = "PoliceCarAnimatedSprite"
	stage2_police_sprite.sprite_frames = stage2_police_sprite_frames_cache["frames"]
	stage2_police_sprite.animation = "drive"
	stage2_police_sprite.centered = true
	stage2_police_sprite.scale = Vector2.ONE * stage2_police_chassis_scale
	stage2_police_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	stage2_police_sprite.z_index = 1
	stage2_police_sprite.z_as_relative = true
	stage2_police_sprite.frame_changed.connect(_update_stage2_police_frame_effects)
	stage2_police_sprite.animation_finished.connect(_on_stage2_police_animation_finished)
	stage2_police_root.add_child(stage2_police_sprite)
	stage2_police_rear_axle = Marker2D.new()
	stage2_police_rear_axle.name = "RearAxlePivot"
	stage2_police_sprite.add_child(stage2_police_rear_axle)
	stage2_police_front_axle = Marker2D.new()
	stage2_police_front_axle.name = "FrontAxlePivot"
	stage2_police_sprite.add_child(stage2_police_front_axle)
	var police_wheel_bounds := _stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)
	var police_wheel_alpha_offset := -police_wheel_bounds.get_center()
	stage2_police_rear_wheel = Sprite2D.new()
	stage2_police_rear_wheel.name = "RearWheel"
	stage2_police_rear_wheel.texture = STAGE2_TRUCK_WHEEL_TEXTURE
	stage2_police_rear_wheel.centered = true
	stage2_police_rear_wheel.offset = police_wheel_alpha_offset
	stage2_police_rear_wheel.scale = Vector2.ONE * stage2_police_wheel_scale
	stage2_police_rear_wheel.z_index = 1
	stage2_police_rear_wheel.z_as_relative = true
	stage2_police_rear_axle.add_child(stage2_police_rear_wheel)
	stage2_police_front_wheel = Sprite2D.new()
	stage2_police_front_wheel.name = "FrontWheel"
	stage2_police_front_wheel.texture = STAGE2_TRUCK_WHEEL_TEXTURE
	stage2_police_front_wheel.centered = true
	stage2_police_front_wheel.offset = police_wheel_alpha_offset
	stage2_police_front_wheel.scale = Vector2.ONE * stage2_police_wheel_scale
	stage2_police_front_wheel.z_index = 1
	stage2_police_front_wheel.z_as_relative = true
	stage2_police_front_axle.add_child(stage2_police_front_wheel)
	_stage2_apply_police_chassis_pose()
	stage2_police_light_glow = Sprite2D.new()
	stage2_police_light_glow.name = "PoliceEmergencyBeaconGlow"
	stage2_police_light_glow.texture = stage2_police_light_glow_texture if stage2_police_light_glow_texture != null else _make_stage2_police_light_glow_texture()
	stage2_police_light_glow.centered = true
	stage2_police_light_glow.scale = Vector2(1.45, 1.1) / maxf(stage2_police_chassis_scale, 0.001)
	stage2_police_light_glow.z_index = 1
	var glow_material := CanvasItemMaterial.new()
	glow_material.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	stage2_police_light_glow.material = glow_material
	stage2_police_sprite.add_child(stage2_police_light_glow)
	stage2_police_phase = Stage2PolicePhase.APPROACH_PASS
	stage2_police_phase_timer = 0.0
	stage2_police_screen_x = -145.0
	stage2_police_sprite.play("drive")
	stage2_police_front_wheel_spin = 0.0
	stage2_police_rear_wheel_spin = 0.0
	_update_stage2_police_frame_effects()
	var truck_lane := clampi(_stage2_lane_index_for_offset(stage2_drive_lane), 0, 2)
	_stage2_spawn_police_lane(truck_lane)
	_stage2_enforce_police_lane_invariant()



func _stage2_random_police_lane_for_player(player_lane: int) -> int:
	var valid_lanes: Array[int]
	match clampi(player_lane, 0, 2):
		0:
			valid_lanes = [1, 2]
		1:
			valid_lanes = [0, 2]
		_:
			valid_lanes = [0, 1]
	return valid_lanes[randi_range(0, valid_lanes.size() - 1)]


func _stage2_lane_index_for_offset(lane_offset: float) -> int:
	var bounds := _get_stage2_truck_lane_bounds(get_viewport_rect().size.y)
	var lane_step := (bounds.y - bounds.x) * 0.5
	return clampi(roundi((lane_offset - bounds.x) / maxf(lane_step, 0.1)), 0, 2)


func _stage2_rendered_lane_index_for_y(center_y: float) -> int:
	var lane_positions: Array[float] = _stage2_lane_y_positions()
	var closest_lane := 0
	var closest_gap := INF
	for lane_index in range(lane_positions.size()):
		var lane_gap := absf(center_y - lane_positions[lane_index])
		if lane_gap < closest_gap:
			closest_gap = lane_gap
			closest_lane = lane_index
	return closest_lane


func _stage2_truck_and_wreck_share_rendered_lane() -> bool:
	if not is_instance_valid(stage2_truck_art) or not is_instance_valid(stage2_police_wreck_root):
		return false
	var truck_center_y := stage2_truck_art.global_position.y
	var wreck_center_y := stage2_police_wreck_root.global_position.y
	var truck_lane := _stage2_rendered_lane_index_for_y(truck_center_y)
	var wreck_lane := _stage2_rendered_lane_index_for_y(wreck_center_y)
	if truck_lane != wreck_lane:
		return false
	var lane_positions: Array[float] = _stage2_lane_y_positions()
	if lane_positions.size() != 3:
		return false
	var upper_spacing := absf(lane_positions[1] - lane_positions[0])
	var lower_spacing := absf(lane_positions[2] - lane_positions[1])
	var lane_spacing := minf(upper_spacing, lower_spacing)
	return absf(truck_center_y - wreck_center_y) <= lane_spacing * 0.45


func _stage2_vehicle_depth_z_for_center_y(center_y: float) -> int:
	var truck_visual_center_offset := 69.5 + 18.5 * stage2_truck_drive_scale
	if is_instance_valid(stage2_truck_art):
		truck_visual_center_offset = stage2_truck_art.position.y
	return clampi(roundi(center_y - truck_visual_center_offset + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)


func _stage2_update_persistent_wreck_depths() -> void:
	if is_instance_valid(stage2_police_wreck_root):
		stage2_police_wreck_root.z_as_relative = false
		stage2_police_wreck_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_wreck_root.global_position.y)
	for older_root in stage2_police_older_wreck_roots:
		if is_instance_valid(older_root):
			older_root.z_as_relative = false
			older_root.z_index = _stage2_vehicle_depth_z_for_center_y(older_root.global_position.y)


func _stage2_lane_offset_for_index(lane_index: int) -> float:
	var bounds := _get_stage2_truck_lane_bounds(get_viewport_rect().size.y)
	var lane_step := (bounds.y - bounds.x) * 0.5
	return bounds.x + lane_step * float(clampi(lane_index, 0, 2))


func _stage2_ground_contact_y(lane_index: int, lane_offset_override: float = -1.0e20) -> float:
	# Shared road-depth anchor for both vehicles; preserve smooth lane interpolation.
	var lane_offset := _stage2_lane_offset_for_index(lane_index) if lane_offset_override < -1.0e19 else lane_offset_override
	return stage2_drive_base_y + STAGE2_TRUCK_WHEEL_CONTACT_Y + lane_offset


func _stage2_lane_y_positions() -> Array[float]:
	# Lane Y is the truck sprite's visual center, not the truck root's top anchor.
	# The truck root is offset upward by its wheel-contact geometry; using that
	# root Y for the centered police sprite placed police one lane-height too high.
	var truck_visual_center_offset := 69.5 + 18.5 * stage2_truck_drive_scale
	if is_instance_valid(stage2_truck_art):
		truck_visual_center_offset = stage2_truck_art.position.y
	var lane_y: Array[float] = []
	for lane in [0, 1, 2]:
		lane_y.append(stage2_drive_base_y + _stage2_lane_offset_for_index(lane) + truck_visual_center_offset)
	return lane_y


func _stage2_get_police_current_frame_texture() -> Texture2D:
	if not is_instance_valid(stage2_police_sprite) or stage2_police_sprite.sprite_frames == null:
		return null
	var animation_name := String(stage2_police_sprite.animation)
	if not stage2_police_sprite.sprite_frames.has_animation(animation_name):
		return null
	var frame_count := stage2_police_sprite.sprite_frames.get_frame_count(animation_name)
	if frame_count <= 0:
		return null
	return stage2_police_sprite.sprite_frames.get_frame_texture(animation_name, clampi(stage2_police_sprite.frame, 0, frame_count - 1))


func _stage2_sprite_animation_canvas_bounds(sprite: Node2D, textures: Array[Texture2D]) -> Rect2:
	# Cache the union of every animation pose in texture-local coordinates.
	# The sprite transform is applied once per physics frame, not once per frame
	# in the animation sheet.
	if textures.is_empty():
		return Rect2()
	var first_texture: Texture2D = textures[0]
	if first_texture == null:
		return Rect2()
	var cache_key := Vector2i(int(first_texture.get_instance_id()), textures.size())
	var combined_visible: Rect2 = stage2_animation_visible_bounds_cache.get(cache_key, Rect2())
	if not stage2_animation_visible_bounds_cache.has(cache_key):
		var has_bounds := false
		for texture in textures:
			if texture == null:
				continue
			var pose_bounds := _stage2_texture_visible_bounds(texture)
			if pose_bounds.size == Vector2.ZERO:
				continue
			if not has_bounds:
				combined_visible = pose_bounds
				has_bounds = true
			else:
				combined_visible = combined_visible.merge(pose_bounds)
		stage2_animation_visible_bounds_cache[cache_key] = combined_visible
	return _stage2_sprite_visible_canvas_bounds(sprite, combined_visible)



func _stage2_merge_wheel_collision_bounds(vehicle_bounds: Rect2, wheel: Sprite2D) -> Rect2:
	# Wheels are separate sprites under calibrated axle pivots. Transform all four
	# corners of their visible alpha bounds so position, scale, and rolling rotation
	# contribute to the same world-space footprint as the chassis.
	if not is_instance_valid(wheel) or not wheel.visible or wheel.texture == null:
		return vehicle_bounds
	var visible_wheel_bounds := _stage2_texture_visible_bounds(wheel.texture)
	var wheel_canvas_bounds := _stage2_sprite_visible_canvas_bounds(wheel, visible_wheel_bounds)
	if wheel_canvas_bounds.size == Vector2.ZERO:
		return vehicle_bounds
	return wheel_canvas_bounds if vehicle_bounds.size == Vector2.ZERO else vehicle_bounds.merge(wheel_canvas_bounds)


func _stage2_sprite_alpha_masks_overlap(sprite_a: Node2D, texture_a: Texture2D, sprite_b: Node2D, texture_b: Texture2D) -> bool:
	return _stage2_sprite_alpha_masks_overlap_impl(sprite_a, texture_a, sprite_b, texture_b)

func _stage2_prewarm_vehicle_alpha_masks() -> bool:
	# Run during the Mission Two briefing pipeline. Build every CPU-side
	# texture analysis cache now, not on the first visible collision.
	if stage2_police_light_glow_texture == null:
		stage2_police_light_glow_texture = _make_stage2_police_light_glow_texture()
	if stage2_police_explosion_frames_cache == null:
		stage2_police_explosion_frames_cache = _make_stage2_police_explosion_frames()
	if stage2_police_explosion_frames_cache == null:
		return false
	var collision_textures: Array[Texture2D] = []
	for animation_name in ["drive", "swerve_up", "swerve_down"]:
		for frame_texture in stage2_truck_animation_frames.get(animation_name, []):
			if frame_texture is Texture2D:
				collision_textures.append(frame_texture as Texture2D)
	var police_frames: SpriteFrames = stage2_police_sprite_frames_cache.get("frames") as SpriteFrames
	if police_frames == null:
		return false
	for animation_name in police_frames.get_animation_names():
		for frame_index in range(police_frames.get_frame_count(animation_name)):
			var frame_texture := police_frames.get_frame_texture(animation_name, frame_index)
			if frame_texture != null:
				collision_textures.append(frame_texture)
	if STAGE2_TRUCK_WHEEL_TEXTURE != null:
		collision_textures.append(STAGE2_TRUCK_WHEEL_TEXTURE)
	var explosion_frame_count := stage2_police_explosion_frames_cache.get_frame_count("explosion")
	if explosion_frame_count <= 0:
		return false
	stage2_police_explosion_bottom_offsets.clear()
	for frame_index in range(explosion_frame_count):
		var explosion_texture := stage2_police_explosion_frames_cache.get_frame_texture("explosion", frame_index)
		if explosion_texture == null:
			return false
		collision_textures.append(explosion_texture)
		stage2_police_explosion_bottom_offsets.append(_stage2_texture_bottom_offset(explosion_texture))
	var unique_texture_ids: Dictionary = {}
	for texture in collision_textures:
		if texture == null:
			continue
		var texture_id := texture.get_instance_id()
		if unique_texture_ids.has(texture_id):
			continue
		unique_texture_ids[texture_id] = true
		if _stage2_get_texture_alpha_mask(texture).is_empty():
			push_error("Mission Two texture analysis preload failed for texture instance %d." % texture_id)
			return false
	print("[MISSION 2 PRELOAD] TEXTURE_ANALYSIS_READY textures=", unique_texture_ids.size(),
		" bounds_cached=", stage2_texture_visible_bounds_cache.size(),
		" contact_edges_cached=", stage2_texture_contact_edge_cache.size(),
		" explosion_offsets=", stage2_police_explosion_bottom_offsets.size(),
		" glow_cached=", stage2_police_light_glow_texture != null)
	return true



func _stage2_prewarm_vehicle_render_textures() -> void:
	# Force the renderer to upload each Stage Two vehicle/wreck texture during
	# the briefing, rather than on the first gameplay frame that displays it.
	var textures: Array[Texture2D] = []
	for animation_name in ["drive", "swerve_up", "swerve_down"]:
		for frame_texture in stage2_truck_animation_frames.get(animation_name, []):
			if frame_texture is Texture2D:
				textures.append(frame_texture as Texture2D)
	var police_frames: SpriteFrames = stage2_police_sprite_frames_cache.get("frames") as SpriteFrames
	if police_frames != null:
		for animation_name in police_frames.get_animation_names():
			for frame_index in range(police_frames.get_frame_count(animation_name)):
				var frame_texture := police_frames.get_frame_texture(animation_name, frame_index)
				if frame_texture != null:
					textures.append(frame_texture)
	if STAGE2_TRUCK_WHEEL_TEXTURE != null:
		textures.append(STAGE2_TRUCK_WHEEL_TEXTURE)
	if stage2_police_explosion_frames_cache != null:
		for frame_index in range(stage2_police_explosion_frames_cache.get_frame_count("explosion")):
			var explosion_texture := stage2_police_explosion_frames_cache.get_frame_texture("explosion", frame_index)
			if explosion_texture != null:
				textures.append(explosion_texture)
	if stage2_police_light_glow_texture != null:
		textures.append(stage2_police_light_glow_texture)
	if stage2_mission_two_panorama != null:
		textures.append(stage2_mission_two_panorama)
	var unique_texture_ids: Dictionary = {}
	var warm_layer := CanvasLayer.new()
	warm_layer.name = "Stage2VehicleTextureWarmup"
	warm_layer.layer = 39
	add_child(warm_layer)
	var warm_sprite := Sprite2D.new()
	warm_sprite.name = "Stage2VehicleTextureWarmupSprite"
	warm_sprite.position = Vector2(2.0, 2.0)
	warm_sprite.scale = Vector2.ONE * 0.001
	warm_sprite.modulate = Color(1.0, 1.0, 1.0, 0.01)
	warm_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	warm_layer.add_child(warm_sprite)
	var warmed_count := 0
	for texture in textures:
		if texture == null:
			continue
		var texture_id := texture.get_instance_id()
		if unique_texture_ids.has(texture_id):
			continue
		unique_texture_ids[texture_id] = true
		warm_sprite.texture = texture
		warm_sprite.queue_redraw()
		await RenderingServer.frame_post_draw
		warmed_count += 1
	warm_layer.queue_free()
	await get_tree().process_frame
	print("[MISSION 2 PRELOAD] GPU_TEXTURES_WARMED count=", warmed_count)


func _stage2_get_texture_alpha_mask(texture: Texture2D) -> Dictionary:
	if texture == null:
		return {}
	var texture_id := texture.get_instance_id()
	if stage2_texture_alpha_mask_cache.has(texture_id):
		return stage2_texture_alpha_mask_cache[texture_id]
	var image := texture.get_image()
	if image == null or image.is_empty():
		return {}
	if image.is_compressed() and image.decompress() != OK:
		return {}
	var width := image.get_width()
	var height := image.get_height()
	# One bit per pixel keeps cached masks compact while preserving exact alpha
	# collision checks for both sprites.
	var opaque_mask := PackedByteArray()
	opaque_mask.resize(int((width * height + 7) / 8))
	var opaque_pixel_count := 0
	var min_x := width
	var min_y := height
	var max_x := -1
	var max_y := -1
	var left_edge_x := width
	var left_edge_top := height
	var left_edge_bottom := -1
	var right_edge_x := -1
	var right_edge_top := height
	var right_edge_bottom := -1
	for y in range(height):
		for x in range(width):
			var alpha := image.get_pixel(x, y).a
			if alpha > 0.05:
				var pixel_index := y * width + x
				var byte_index := pixel_index >> 3
				opaque_mask[byte_index] = opaque_mask[byte_index] | (1 << (pixel_index & 7))
				opaque_pixel_count += 1
				min_x = mini(min_x, x)
				min_y = mini(min_y, y)
				max_x = maxi(max_x, x)
				max_y = maxi(max_y, y)
			if alpha >= 0.5:
				if x < left_edge_x:
					left_edge_x = x
					left_edge_top = y
					left_edge_bottom = y
				elif x == left_edge_x:
					left_edge_top = mini(left_edge_top, y)
					left_edge_bottom = maxi(left_edge_bottom, y)
				if x > right_edge_x:
					right_edge_x = x
					right_edge_top = y
					right_edge_bottom = y
				elif x == right_edge_x:
					right_edge_top = mini(right_edge_top, y)
					right_edge_bottom = maxi(right_edge_bottom, y)
	var visible_bounds := Rect2()
	if max_x >= min_x and max_y >= min_y:
		visible_bounds = Rect2(
			Vector2(min_x, min_y) - Vector2(width, height) * 0.5,
			Vector2(max_x - min_x + 1, max_y - min_y + 1)
		)
	stage2_texture_visible_bounds_cache[texture_id] = visible_bounds
	var left_edge := Rect2()
	if left_edge_bottom >= left_edge_top:
		left_edge = Rect2(
			Vector2(float(left_edge_x) - float(width) * 0.5, float(left_edge_top) - float(height) * 0.5),
			Vector2(1.0, float(left_edge_bottom - left_edge_top + 1))
		)
	var right_edge := Rect2()
	if right_edge_bottom >= right_edge_top:
		right_edge = Rect2(
			Vector2(float(right_edge_x) - float(width) * 0.5, float(right_edge_top) - float(height) * 0.5),
			Vector2(1.0, float(right_edge_bottom - right_edge_top + 1))
		)
	stage2_texture_contact_edge_cache[Vector2i(texture_id, 0)] = left_edge
	stage2_texture_contact_edge_cache[Vector2i(texture_id, 1)] = right_edge
	var alpha_mask := {
		"width": width,
		"height": height,
		"opaque_pixel_count": opaque_pixel_count,
		"mask": opaque_mask
	}
	stage2_texture_alpha_mask_cache[texture_id] = alpha_mask
	return alpha_mask



func _stage2_sprite_alpha_masks_overlap_impl(sprite_a: Node2D, texture_a: Texture2D, sprite_b: Node2D, texture_b: Texture2D) -> bool:
	if not is_instance_valid(sprite_a) or not is_instance_valid(sprite_b) or texture_a == null or texture_b == null:
		return false
	var bounds_a := _stage2_sprite_visible_canvas_bounds(sprite_a, _stage2_texture_visible_bounds(texture_a))
	var bounds_b := _stage2_sprite_visible_canvas_bounds(sprite_b, _stage2_texture_visible_bounds(texture_b))
	if bounds_a.size == Vector2.ZERO or bounds_b.size == Vector2.ZERO or not bounds_a.intersects(bounds_b):
		return false
	var alpha_mask_a := _stage2_get_texture_alpha_mask(texture_a)
	if alpha_mask_a.is_empty():
		return false
	var alpha_mask_b := _stage2_get_texture_alpha_mask(texture_b)
	if alpha_mask_b.is_empty():
		return false
	var mask_a: PackedByteArray = alpha_mask_a.get("mask", PackedByteArray())
	var mask_b: PackedByteArray = alpha_mask_b.get("mask", PackedByteArray())
	var width_a := int(alpha_mask_a.get("width", 0))
	var height_a := int(alpha_mask_a.get("height", 0))
	var width_b := int(alpha_mask_b.get("width", 0))
	var height_b := int(alpha_mask_b.get("height", 0))
	if int(alpha_mask_a.get("opaque_pixel_count", 0)) <= 0 or mask_a.is_empty() or mask_b.is_empty() or width_a <= 0 or height_a <= 0 or width_b <= 0 or height_b <= 0:
		return false
	var offset_a := Vector2.ZERO
	var centered_a := true
	var flip_a := false
	if sprite_a is Sprite2D:
		offset_a = (sprite_a as Sprite2D).offset
		centered_a = (sprite_a as Sprite2D).centered
		flip_a = (sprite_a as Sprite2D).flip_h
	elif sprite_a is AnimatedSprite2D:
		offset_a = (sprite_a as AnimatedSprite2D).offset
		centered_a = (sprite_a as AnimatedSprite2D).centered
		flip_a = (sprite_a as AnimatedSprite2D).flip_h
	var offset_b := Vector2.ZERO
	var centered_b := true
	var flip_b := false
	var flip_b_v := false
	if sprite_b is Sprite2D:
		offset_b = (sprite_b as Sprite2D).offset
		centered_b = (sprite_b as Sprite2D).centered
		flip_b = (sprite_b as Sprite2D).flip_h
		flip_b_v = (sprite_b as Sprite2D).flip_v
	elif sprite_b is AnimatedSprite2D:
		offset_b = (sprite_b as AnimatedSprite2D).offset
		centered_b = (sprite_b as AnimatedSprite2D).centered
		flip_b = (sprite_b as AnimatedSprite2D).flip_h
		flip_b_v = (sprite_b as AnimatedSprite2D).flip_v
	var half_a := texture_a.get_size() * 0.5 if centered_a else Vector2.ZERO
	var half_b := texture_b.get_size() * 0.5 if centered_b else Vector2.ZERO
	# Restrict both mask reads to the actual canvas-space intersection. This
	# avoids scanning the complete opaque truck/wreck artwork at bumper contact.
	var overlap_bounds := bounds_a.intersection(bounds_b)
	var overlap_world_corners := [
		overlap_bounds.position,
		overlap_bounds.position + Vector2(overlap_bounds.size.x, 0.0),
		overlap_bounds.position + overlap_bounds.size,
		overlap_bounds.position + Vector2(0.0, overlap_bounds.size.y)
	]
	var min_source_x := width_a
	var max_source_x := -1
	var min_source_y := height_a
	var max_source_y := -1
	for world_corner in overlap_world_corners:
		var local_corner := sprite_a.to_local(world_corner) + half_a - offset_a
		if flip_a:
			local_corner.x = float(width_a) - local_corner.x
		min_source_x = mini(min_source_x, floori(local_corner.x) - 1)
		max_source_x = maxi(max_source_x, ceili(local_corner.x) + 1)
		min_source_y = mini(min_source_y, floori(local_corner.y) - 1)
		max_source_y = maxi(max_source_y, ceili(local_corner.y) + 1)
	min_source_x = clampi(min_source_x, 0, width_a - 1)
	max_source_x = clampi(max_source_x, 0, width_a - 1)
	min_source_y = clampi(min_source_y, 0, height_a - 1)
	max_source_y = clampi(max_source_y, 0, height_a - 1)
	if min_source_x > max_source_x or min_source_y > max_source_y:
		return false
	for source_y in range(min_source_y, max_source_y + 1):
		for source_x in range(min_source_x, max_source_x + 1):
			var source_index := source_y * width_a + source_x
			var source_byte := source_index >> 3
			if (mask_a[source_byte] & (1 << (source_index & 7))) == 0:
				continue
			var source_pixel := Vector2(source_x + 0.5, source_y + 0.5)
			if flip_a:
				source_pixel.x = float(width_a) - source_pixel.x
			var world_point := sprite_a.to_global(source_pixel - half_a + offset_a)
			var local_b := sprite_b.to_local(world_point) - offset_b + half_b
			var bx := floori(local_b.x)
			var by := floori(local_b.y)
			if flip_b:
				bx = width_b - 1 - bx
			if flip_b_v:
				by = height_b - 1 - by
			if bx < 0 or by < 0 or bx >= width_b or by >= height_b:
				continue
			var target_index := by * width_b + bx
			if (mask_b[target_index >> 3] & (1 << (target_index & 7))) != 0:
				return true
	return false



func _stage2_vehicle_alpha_masks_overlap() -> bool:
	var truck_texture := _stage2_get_truck_current_frame_texture()
	var police_texture := _stage2_get_police_current_frame_texture()
	if _stage2_sprite_alpha_masks_overlap(stage2_truck_art, truck_texture, stage2_police_sprite, police_texture):
		return true
	if is_instance_valid(stage2_truck_rear_wheel) and is_instance_valid(stage2_police_sprite) and _stage2_sprite_alpha_masks_overlap(stage2_truck_rear_wheel, stage2_truck_rear_wheel.texture, stage2_police_sprite, police_texture):
		return true
	if is_instance_valid(stage2_truck_front_wheel) and is_instance_valid(stage2_police_sprite) and _stage2_sprite_alpha_masks_overlap(stage2_truck_front_wheel, stage2_truck_front_wheel.texture, stage2_police_sprite, police_texture):
		return true
	if is_instance_valid(stage2_police_rear_wheel) and _stage2_sprite_alpha_masks_overlap(stage2_truck_art, truck_texture, stage2_police_rear_wheel, stage2_police_rear_wheel.texture):
		return true
	if is_instance_valid(stage2_police_front_wheel) and _stage2_sprite_alpha_masks_overlap(stage2_truck_art, truck_texture, stage2_police_front_wheel, stage2_police_front_wheel.texture):
		return true
	for truck_wheel in [stage2_truck_rear_wheel, stage2_truck_front_wheel]:
		if not is_instance_valid(truck_wheel):
			continue
		for police_wheel in [stage2_police_rear_wheel, stage2_police_front_wheel]:
			if is_instance_valid(police_wheel) and _stage2_sprite_alpha_masks_overlap(truck_wheel, truck_wheel.texture, police_wheel, police_wheel.texture):
				return true
	return false


func _stage2_get_truck_vehicle_footprint() -> Rect2:
	if not is_instance_valid(stage2_truck_art):
		return Rect2()
	var vehicle_bounds := _stage2_sprite_animation_canvas_bounds(stage2_truck_art, stage2_truck_collision_textures)
	vehicle_bounds = _stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_truck_rear_wheel)
	vehicle_bounds = _stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_truck_front_wheel)
	return vehicle_bounds



func _stage2_get_police_vehicle_footprint() -> Rect2:
	if not is_instance_valid(stage2_police_sprite) or stage2_police_sprite.sprite_frames == null:
		return Rect2()
	var vehicle_bounds := _stage2_sprite_animation_canvas_bounds(stage2_police_sprite, stage2_police_collision_textures)
	vehicle_bounds = _stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_police_rear_wheel)
	vehicle_bounds = _stage2_merge_wheel_collision_bounds(vehicle_bounds, stage2_police_front_wheel)
	return vehicle_bounds



func _stage2_update_passing_lock() -> void:
	# Once the opaque facing chassis edges establish that the police is fully
	# ahead, latch completion so later footprint jitter cannot re-lock RAM.
	if stage2_police_wrecked or not is_instance_valid(stage2_police_root):
		return
	if stage2_police_pass_completed:
		stage2_passing_lock = false
		print("[PHASE_B_LOCK] completed=", stage2_police_pass_completed, " locked=", stage2_passing_lock, " phase=", stage2_police_phase, " clear=", _stage2_police_has_fully_cleared_truck())
		return
	if _stage2_police_has_fully_cleared_truck():
		stage2_police_pass_completed = true
		stage2_passing_lock = false
	elif _stage2_police_is_behind_truck():
		stage2_passing_lock = true
	print("[PHASE_B_LOCK] completed=", stage2_police_pass_completed, " locked=", stage2_passing_lock, " phase=", stage2_police_phase, " clear=", _stage2_police_has_fully_cleared_truck())


func _stage2_police_is_behind_truck() -> bool:
	var truck_bounds := _stage2_get_truck_vehicle_footprint()
	var police_bounds := _stage2_get_police_vehicle_footprint()
	if truck_bounds.size == Vector2.ZERO or police_bounds.size == Vector2.ZERO:
		return false
	return police_bounds.end.x <= truck_bounds.position.x - STAGE2_VEHICLE_CLEARANCE_PIXELS


func _stage2_police_has_fully_cleared_truck() -> bool:
	# The encounter's final HOLD_ENGAGEMENT position is authored from opaque
	# bumper edges, not the larger wheel-inclusive vehicle footprints.
	if not is_instance_valid(stage2_truck_art) or not is_instance_valid(stage2_police_sprite):
		return false
	var truck_texture := _stage2_get_truck_current_frame_texture()
	var police_texture := _stage2_get_police_current_frame_texture()
	var truck_edge := _stage2_texture_horizontal_contact_edge(truck_texture, true)
	var police_edge := _stage2_texture_horizontal_contact_edge(police_texture, false)
	if truck_edge.size == Vector2.ZERO or police_edge.size == Vector2.ZERO:
		return false
	var truck_edge_canvas := _stage2_sprite_visible_canvas_bounds(stage2_truck_art, truck_edge)
	var police_edge_canvas := _stage2_sprite_visible_canvas_bounds(stage2_police_sprite, police_edge)
	var bumper_gap := police_edge_canvas.position.x - truck_edge_canvas.end.x
	var bumper_vertical_overlap := minf(truck_edge_canvas.end.y, police_edge_canvas.end.y) - maxf(truck_edge_canvas.position.y, police_edge_canvas.position.y)
	print("[PHASE_B_LOCK] bumper_gap=", bumper_gap, " vertical_overlap=", bumper_vertical_overlap, " clearance_required=", STAGE2_VEHICLE_CLEARANCE_PIXELS)
	return bumper_gap >= STAGE2_VEHICLE_CLEARANCE_PIXELS


func _stage2_begin_police_yield(truck_target_lane: int, truck_current_lane: int) -> bool:
	if stage2_police_lane_swerve_active or not is_instance_valid(stage2_police_root):
		return false
	var lane_y := _stage2_lane_y_positions()
	var target_lane := clampi(truck_target_lane, 0, 2)
	var current_lane := clampi(truck_current_lane, 0, 2)
	# A rear-approaching cruiser can safely fall into the truck's vacated
	# lane because it remains longitudinally behind the truck during the yield.
	# Prefer the nearest lane to the cruiser's current lane, excluding the lane
	# the truck is entering. Use the truck's current lane only as a tie-breaker:
	# this avoids unnecessary cross-road swerves while preserving separation.
	var safe_lane := -1
	var best_lane_score := INF
	for candidate_lane in range(3):
		if candidate_lane == target_lane or candidate_lane >= lane_y.size():
			continue
		var lane_distance := absi(candidate_lane - clampi(stage2_police_lane_index, 0, 2))
		var occupied_lane_penalty := 1 if candidate_lane == current_lane else 0
		var lane_score := float(lane_distance * 2 + occupied_lane_penalty)
		if lane_score < best_lane_score:
			best_lane_score = lane_score
			safe_lane = candidate_lane
	if safe_lane < 0:
		return false
	if safe_lane == stage2_police_lane_index:
		return false
	stage2_police_lane_swerve_start_lane = stage2_police_lane_index
	stage2_police_lane_swerve_start_y = stage2_police_root.position.y
	stage2_police_lane_swerve_target_y = lane_y[safe_lane]
	stage2_police_lane_swerve_visual_y = stage2_police_root.position.y
	stage2_police_lane_swerve_elapsed = 0.0
	stage2_police_lane_index = safe_lane
	stage2_police_lane_swerve_active = true
	_play_stage2_police_lane_change_animation()
	return true


func _stage2_police_is_passing_truck() -> bool:
	if stage2_current_mission != 2 or stage2_police_wrecked or not is_instance_valid(stage2_police_root) or not stage2_police_root.visible:
		return false
	# This visual-only check requires horizontal footprint overlap, after rear
	# detection and before opaque bumper-edge clearance. It grants no lane entry.
	if _stage2_police_is_behind_truck() or _stage2_police_has_fully_cleared_truck():
		return false
	var truck_bounds := _stage2_get_truck_vehicle_footprint()
	var police_bounds := _stage2_get_police_vehicle_footprint()
	return _stage2_vehicle_footprints_overlap_horizontally(truck_bounds, police_bounds)


func _stage2_can_truck_enter_lane(target_lane: int, current_lane: int) -> bool:
	if stage2_current_mission != 2 or stage2_police_wrecked or not is_instance_valid(stage2_police_root) or not stage2_police_root.visible:
		return true
	if stage2_police_lane_index != clampi(target_lane, 0, 2):
		return true
	if _stage2_police_is_behind_truck():
		return _stage2_begin_police_yield(target_lane, current_lane)
	# Do not let a lane transition enter an alongside police car. The prior
	# overlap/recoil response ran only after sprite overlap, allowing the truck
	# to visually clip through the police before the reverse transition began.
	# A fully cleared police car is safe to enter; otherwise reject the request.
	if _stage2_police_has_fully_cleared_truck():
		return true
	print("[STAGE2_PASS_BLOCK] truck_lane=", current_lane, " target_lane=", target_lane, " police_lane=", stage2_police_lane_index, " phase=", stage2_police_phase)
	return false


func _stage2_spawn_police_lane(truck_lane: int) -> void:
	_reset_stage2_encounter_transients()
	stage2_passing_lock = true
	stage2_police_pass_completed = false
	stage2_police_phase = Stage2PolicePhase.APPROACH_PASS
	stage2_police_phase_timer = 0.0
	stage2_police_wrecked = false
	stage2_truck_ram_intent_active = false
	stage2_police_ram_hit_applied = false
	stage2_police_hp = 1
	var safe_truck_lane := clampi(truck_lane, 0, 2)
	stage2_truck_lane_index = safe_truck_lane
	stage2_last_safe_truck_lane_index = safe_truck_lane
	stage2_police_lane_index = _stage2_random_police_lane_for_player(safe_truck_lane)


func _stage2_on_left_evade_shift(target_lane: int) -> void:
	stage2_truck_ram_intent_active = false
	stage2_police_ram_hit_applied = false
	stage2_truck_lane_index = clampi(target_lane, 0, 2)
	_stage2_enforce_police_lane_invariant()


func _stage2_on_right_ram_swerve(target_lane: int) -> void:
	# RAM buttons always perform the truck's directional swerve. Only arm
	# collision damage while a live police car is actually on screen.
	var police_on_screen := (
		not stage2_police_wrecked
		and is_instance_valid(stage2_police_root)
		and stage2_police_root.visible
		and stage2_police_screen_x >= 0.0
		and stage2_police_screen_x <= get_viewport_rect().size.x
	)
	print("[PHASE_B_RAM_INPUT] completed=", stage2_police_pass_completed, " locked=", stage2_passing_lock, " phase=", stage2_police_phase, " police_swerve=", stage2_police_lane_swerve_active, " police_lane=", stage2_police_lane_index, " target_lane=", target_lane)
	print("[STAGE2_RAM_ARM] armed=", stage2_police_pass_completed and not stage2_passing_lock and police_on_screen and not stage2_police_lane_swerve_active, " phase=", stage2_police_phase, " truck_lane=", target_lane, " police_lane=", stage2_police_lane_index)
	# Arm only after the opaque chassis bumpers establish a completed pass.
	# Actual destruction remains gated by opaque bumper-edge alignment.
	stage2_truck_ram_intent_active = (
		stage2_police_pass_completed
		and not stage2_passing_lock
		and police_on_screen
		and not stage2_police_lane_swerve_active
	)
	stage2_police_ram_hit_applied = false
	stage2_truck_ram_lunge_elapsed = 0.0
	stage2_truck_ram_lunge_offset = 0.0
	stage2_truck_ram_lunge_active = stage2_truck_ram_intent_active
	stage2_truck_lane_index = clampi(target_lane, 0, 2)
	_stage2_enforce_police_lane_invariant()


func _stage2_update_ram_lunge(delta: float) -> void:
	if not stage2_truck_ram_lunge_active or not is_instance_valid(stage2_truck_root):
		return
	stage2_truck_ram_lunge_elapsed = minf(stage2_truck_ram_lunge_elapsed + maxf(delta, 0.0), STAGE2_TRUCK_RAM_LUNGE_SECONDS)
	var progress := stage2_truck_ram_lunge_elapsed / STAGE2_TRUCK_RAM_LUNGE_SECONDS
	var next_offset := STAGE2_TRUCK_RAM_LUNGE_DISTANCE * sin(progress * PI)
	stage2_truck_root.position.x += next_offset - stage2_truck_ram_lunge_offset
	stage2_truck_ram_lunge_offset = next_offset
	if progress >= 1.0:
		stage2_truck_ram_lunge_active = false
		stage2_truck_ram_lunge_offset = 0.0


func _stage2_on_lane_shift_complete() -> void:
	# Give an armed RAM one final check after the lane transition and chassis
	# animation have both reached their completed state. Without this, the RAM
	# intent is cleared just before the final physics-frame collision check,
	# allowing the broad recoil guard to win over the intended police destruction.
	if stage2_truck_ram_intent_active and not stage2_police_wrecked:
		_stage2_apply_ram_damage_if_aligned()
	stage2_truck_ram_intent_active = false
	stage2_police_ram_hit_applied = false
	_stage2_enforce_police_lane_invariant()


func _stage2_on_police_exploded() -> void:
	stage2_police_wrecked = true
	stage_two_kill_count += 1
	stage_two_pig_kill_count += 1
	stage2_truck_ram_intent_active = false
	stage2_police_ram_hit_applied = false
	stage2_police_hp = 0


func _stage2_damage_police_car(amount: int = 1) -> void:
	if stage2_police_wrecked:
		return
	stage2_police_hp = maxi(0, stage2_police_hp - maxi(amount, 1))
	if stage2_police_hp <= 0:
		_stage2_trigger_police_explosion()


func _stage2_texture_bottom_offset(texture: Texture2D) -> float:
	if texture == null:
		return 0.0
	var image := texture.get_image()
	if image == null or image.is_empty():
		return 0.0
	if image.is_compressed() and image.decompress() != OK:
		return 0.0
	var bottom_y := -1
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			if image.get_pixel(x, y).a > 0.01:
				bottom_y = maxi(bottom_y, y)
	if bottom_y < 0:
		return 0.0
	return float(bottom_y) - float(image.get_height()) * 0.5


func _update_stage2_police_explosion_frame_alignment() -> void:
	if not is_instance_valid(stage2_police_explosion_sprite):
		return
	var frame_index := stage2_police_explosion_sprite.frame
	if frame_index < 0 or frame_index >= stage2_police_explosion_bottom_offsets.size():
		return
	# Match the visible bottom of each explosion frame to the driving car's
	# visible bottom. The root remains at the lane centre for every frame.
	stage2_police_explosion_sprite.offset = Vector2(
		0.0,
		(stage2_police_drive_bottom_offset - stage2_police_explosion_bottom_offsets[frame_index] * stage2_police_scale) / maxf(stage2_police_scale, 0.001)
	)


func _stage2_trigger_police_explosion() -> void:
	if stage2_police_wrecked:
		return
	# Capture the lane the police car is actually occupying when it is hit.
	# During a yield/swerve, stage2_police_lane_index already contains the
	# destination lane while the sprite is still travelling from its old lane.
	var lane_positions: Array[float] = _stage2_lane_y_positions()
	var logical_lane := clampi(stage2_police_lane_index, 0, 2)
	var impact_y := lane_positions[logical_lane]
	if is_instance_valid(stage2_police_root):
		impact_y = stage2_police_root.position.y
	var destruction_lane := logical_lane
	var nearest_lane_gap := INF
	for candidate_lane in range(lane_positions.size()):
		var lane_gap := absf(impact_y - lane_positions[candidate_lane])
		if lane_gap < nearest_lane_gap:
			nearest_lane_gap = lane_gap
			destruction_lane = candidate_lane
	# Latch the visible impact lane immediately. Cancel any unfinished
	# avoidance swerve so the explosion and the resulting wreck never travel
	# vertically across the road after the hit.
	stage2_police_lane_index = destruction_lane
	stage2_police_lane_swerve_active = false
	stage2_police_lane_swerve_start_y = lane_positions[destruction_lane]
	stage2_police_lane_swerve_target_y = lane_positions[destruction_lane]
	stage2_police_lane_swerve_visual_y = lane_positions[destruction_lane]
	stage2_police_lane_swerve_elapsed = STAGE2_POLICE_LANE_SWERVE_SECONDS
	stage2_police_wreck_lane_index = destruction_lane
	stage2_police_wreck_impact_active = false
	stage2_police_wreck_impact_elapsed = 0.0
	stage2_police_wreck_impact_start_y = 0.0
	stage2_police_wreck_impact_target_y = 0.0
	stage2_police_wreck_impact_target_lane = destruction_lane
	stage2_police_wreck_y = lane_positions[destruction_lane]
	stage2_police_destroy_elapsed = 0.0
	stage2_police_destroy_start_x = stage2_police_screen_x
	stage2_police_contact_bump_elapsed = 0.0
	_stage2_on_police_exploded()
	stage2_police_explosion_finished = false
	var explosion_frame_count := stage2_police_explosion_frames_cache.get_frame_count("explosion") if stage2_police_explosion_frames_cache != null else 0
	if stage2_police_explosion_bottom_offsets.size() != explosion_frame_count:
		stage2_police_explosion_bottom_offsets.clear()
		for frame_index in range(explosion_frame_count):
			var frame_texture := stage2_police_explosion_frames_cache.get_frame_texture("explosion", frame_index)
			stage2_police_explosion_bottom_offsets.append(_stage2_texture_bottom_offset(frame_texture))
	if is_instance_valid(stage2_police_sprite):
		_stage2_apply_police_chassis_pose()
		stage2_police_sprite.visible = false
	if is_instance_valid(stage2_police_light_glow):
		stage2_police_light_glow.visible = false
	if not is_instance_valid(stage2_police_root):
		return
	# A restrained ground shadow separates persistent wreck art from asphalt
	# without moving the shared root-Y contact anchor.
	stage2_police_wreck_shadow = Polygon2D.new()
	stage2_police_wreck_shadow.name = "PoliceWreckGroundShadow"
	var shadow_points := PackedVector2Array()
	for point_index in range(24):
		var angle := TAU * float(point_index) / 24.0
		shadow_points.append(Vector2(cos(angle) * 116.0, sin(angle) * 15.0 + 52.0))
	stage2_police_wreck_shadow.polygon = shadow_points
	stage2_police_wreck_shadow.color = Color(0.015, 0.01, 0.02, 0.38)
	stage2_police_wreck_shadow.z_index = -1
	stage2_police_wreck_shadow.visible = false
	stage2_police_root.add_child(stage2_police_wreck_shadow)
	if stage2_police_explosion_frames_cache == null:
		stage2_police_explosion_frames_cache = _make_stage2_police_explosion_frames()
	if stage2_police_explosion_frames_cache == null:
		push_error("Police explosion animation could not be created from Pig 2.png.")
		return
	if stage2_police_explosion_bottom_offsets.size() != stage2_police_explosion_frames_cache.get_frame_count("explosion"):
		stage2_police_explosion_bottom_offsets.clear()
		for frame_index in range(stage2_police_explosion_frames_cache.get_frame_count("explosion")):
			var frame_texture := stage2_police_explosion_frames_cache.get_frame_texture("explosion", frame_index)
			stage2_police_explosion_bottom_offsets.append(_stage2_texture_bottom_offset(frame_texture))
	stage2_police_explosion_sprite = AnimatedSprite2D.new()
	stage2_police_explosion_sprite.name = "PoliceExplosionAnimation"
	stage2_police_explosion_sprite.sprite_frames = stage2_police_explosion_frames_cache
	stage2_police_explosion_sprite.animation = "explosion"
	stage2_police_explosion_sprite.centered = true
	stage2_police_explosion_sprite.scale = Vector2.ONE * stage2_police_scale
	stage2_police_explosion_sprite.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	# Keep debris in the police car's road-depth band. A positive child z-index
	# let explosion fragments draw over the truck cab regardless of lane depth.
	stage2_police_explosion_sprite.z_index = 0
	stage2_police_explosion_sprite.z_as_relative = true
	stage2_police_explosion_sprite.frame_changed.connect(_update_stage2_police_explosion_frame_alignment)
	stage2_police_explosion_sprite.animation_finished.connect(_on_stage2_police_explosion_animation_finished)
	stage2_police_root.add_child(stage2_police_explosion_sprite)
	stage2_police_root.position = Vector2(stage2_police_screen_x, stage2_police_wreck_y)
	stage2_police_explosion_sprite.play("explosion")
	_update_stage2_police_explosion_frame_alignment()
	_play_stage2_one_shot(STAGE2_POLICE_EXPLOSION_SOUND, "Stage2PoliceExplosionSFX")


func _on_stage2_police_explosion_animation_finished() -> void:
	if not is_instance_valid(stage2_police_explosion_sprite):
		return
	var last_frame := stage2_police_explosion_sprite.sprite_frames.get_frame_count("explosion") - 1
	if last_frame >= 0:
		stage2_police_explosion_sprite.stop()
		stage2_police_explosion_sprite.frame = last_frame
	stage2_police_explosion_finished = true
	if is_instance_valid(stage2_police_wreck_shadow):
		stage2_police_wreck_shadow.visible = true
	stage2_police_rubble_hold_remaining = STAGE2_POLICE_RUBBLE_HOLD_SECONDS


func _stage2_texture_visible_bounds(texture: Texture2D) -> Rect2:
	if texture == null:
		return Rect2()
	var texture_id := texture.get_instance_id()
	if stage2_texture_visible_bounds_cache.has(texture_id):
		return stage2_texture_visible_bounds_cache[texture_id] as Rect2
	var image := texture.get_image()
	if image == null or image.is_empty():
		return Rect2()
	if image.is_compressed() and image.decompress() != OK:
		return Rect2()
	var min_x := image.get_width()
	var min_y := image.get_height()
	var max_x := -1
	var max_y := -1
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			if image.get_pixel(x, y).a <= 0.05:
				continue
			min_x = mini(min_x, x)
			min_y = mini(min_y, y)
			max_x = maxi(max_x, x)
			max_y = maxi(max_y, y)
	var visible := Rect2()
	if max_x >= min_x and max_y >= min_y:
		visible = Rect2(Vector2(min_x, min_y) - Vector2(image.get_width(), image.get_height()) * 0.5, Vector2(max_x - min_x + 1, max_y - min_y + 1))
	stage2_texture_visible_bounds_cache[texture_id] = visible
	return visible


func _stage2_texture_horizontal_contact_edge(texture: Texture2D, use_right_edge: bool) -> Rect2:
	if texture == null:
		return Rect2()
	var cache_key := Vector2i(int(texture.get_instance_id()), 1 if use_right_edge else 0)
	if stage2_texture_contact_edge_cache.has(cache_key):
		return stage2_texture_contact_edge_cache[cache_key] as Rect2
	var image := texture.get_image()
	if image == null or image.is_empty():
		return Rect2()
	if image.is_compressed() and image.decompress() != OK:
		return Rect2()
	var edge_x := -1 if use_right_edge else image.get_width()
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			if image.get_pixel(x, y).a < 0.5:
				continue
			edge_x = maxi(edge_x, x) if use_right_edge else mini(edge_x, x)
	var edge_top := image.get_height()
	var edge_bottom := -1
	if edge_x >= 0 and edge_x < image.get_width():
		for y in range(image.get_height()):
			if image.get_pixel(edge_x, y).a >= 0.5:
				edge_top = mini(edge_top, y)
				edge_bottom = maxi(edge_bottom, y)
	var edge := Rect2()
	if edge_bottom >= edge_top:
		edge = Rect2(Vector2(float(edge_x) - float(image.get_width()) * 0.5, float(edge_top) - float(image.get_height()) * 0.5), Vector2(1.0, float(edge_bottom - edge_top + 1)))
	stage2_texture_contact_edge_cache[cache_key] = edge
	return edge

func _stage2_sprite_visible_canvas_bounds(sprite: Node2D, visible: Rect2) -> Rect2:
	if visible.size == Vector2.ZERO:
		return Rect2()
	var sprite_offset := Vector2.ZERO
	if sprite is Sprite2D:
		sprite_offset = (sprite as Sprite2D).offset
	elif sprite is AnimatedSprite2D:
		sprite_offset = (sprite as AnimatedSprite2D).offset
	var local_top_left := sprite_offset + visible.position
	var local_top_right := local_top_left + Vector2(visible.size.x, 0.0)
	var local_bottom_left := local_top_left + Vector2(0.0, visible.size.y)
	var local_bottom_right := local_top_left + visible.size
	var p0: Vector2 = sprite.to_global(local_top_left)
	var p1: Vector2 = sprite.to_global(local_top_right)
	var p2: Vector2 = sprite.to_global(local_bottom_left)
	var p3: Vector2 = sprite.to_global(local_bottom_right)
	var left := minf(minf(p0.x, p1.x), minf(p2.x, p3.x))
	var right := maxf(maxf(p0.x, p1.x), maxf(p2.x, p3.x))
	var top := minf(minf(p0.y, p1.y), minf(p2.y, p3.y))
	var bottom := maxf(maxf(p0.y, p1.y), maxf(p2.y, p3.y))
	return Rect2(Vector2(left, top), Vector2(right - left, bottom - top))


func _stage2_get_truck_current_frame_texture() -> Texture2D:
	# Sprite2D.texture is the complete 4x2 sheet; collision and flash bounds
	# must be measured against the visible cell, not the other seven poses.
	if not is_instance_valid(stage2_truck_art):
		return null
	var frames: Array = stage2_truck_animation_frames.get(stage2_truck_animation_name, [])
	if frames.is_empty():
		return null
	var frame_index := clampi(stage2_truck_animation_frame, 0, frames.size() - 1)
	return frames[frame_index] as Texture2D


func _stage2_ram_contact_is_visually_aligned() -> bool:
	if not is_instance_valid(stage2_truck_root) or not is_instance_valid(stage2_truck_art):
		return false
	if not is_instance_valid(stage2_police_root) or not is_instance_valid(stage2_police_sprite):
		return false
	var truck_lane := clampi(stage2_truck_lane_index, 0, 2)
	var police_lane := clampi(stage2_police_lane_index, 0, 2)
	if truck_lane != police_lane:
		return false
	var truck_texture := _stage2_get_truck_current_frame_texture()
	var police_texture := stage2_police_sprite.sprite_frames.get_frame_texture(stage2_police_sprite.animation, stage2_police_sprite.frame)
	var truck_visible := _stage2_texture_visible_bounds(truck_texture)
	var police_visible := _stage2_texture_visible_bounds(police_texture)
	if truck_visible.size == Vector2.ZERO or police_visible.size == Vector2.ZERO:
		return false
	# Build a one-pixel contact strip from solid-alpha pixels on each facing edge.
	# Broad translucent shadows and body overlap cannot register a RAM hit.
	var truck_edge := _stage2_texture_horizontal_contact_edge(truck_texture, true)
	var police_edge := _stage2_texture_horizontal_contact_edge(police_texture, false)
	if truck_edge.size == Vector2.ZERO or police_edge.size == Vector2.ZERO:
		return false
	var truck_edge_canvas := _stage2_sprite_visible_canvas_bounds(stage2_truck_art, truck_edge)
	var police_edge_canvas := _stage2_sprite_visible_canvas_bounds(stage2_police_sprite, police_edge)
	var truck_front_x := truck_edge_canvas.end.x
	var police_rear_x := police_edge_canvas.position.x
	var bumper_gap := police_rear_x - truck_front_x
	var truck_visible_canvas := _stage2_sprite_visible_canvas_bounds(stage2_truck_art, truck_visible)
	var police_visible_canvas := _stage2_sprite_visible_canvas_bounds(stage2_police_sprite, police_visible)
	# Horizontal contact is measured from the opaque facing bumper edges.
	# Vertical eligibility uses the full visible-alpha chassis bounds: the
	# extreme one-pixel bumper columns can have different contours/heights even
	# while the two actual vehicle bodies visibly overlap.
	var bumper_vertical_overlap := minf(truck_visible_canvas.end.y, police_visible_canvas.end.y) - maxf(truck_visible_canvas.position.y, police_visible_canvas.position.y)
	print("[PHASE_B_RAM_CHECK] bumper_gap=", bumper_gap, " vertical_overlap=", bumper_vertical_overlap, " lanes=", truck_lane, "/", police_lane, " truck_frame=", stage2_truck_animation_name, "/", stage2_truck_animation_frame, " police_frame=", stage2_police_sprite.animation, "/", stage2_police_sprite.frame, " truck_edge=", truck_edge_canvas, " police_edge=", police_edge_canvas, " truck_visible=", truck_visible_canvas, " police_visible=", police_visible_canvas, " truck_xy=", stage2_truck_art.global_position, " police_xy=", stage2_police_sprite.global_position)
	return bumper_gap >= STAGE2_RAM_BUMPER_MIN_GAP and bumper_gap <= STAGE2_RAM_BUMPER_MAX_GAP and bumper_vertical_overlap >= 3.0

func _stage2_apply_ram_damage_if_aligned() -> void:
	print("[PHASE_B_RAM_CHECK] completed=", stage2_police_pass_completed, " locked=", stage2_passing_lock, " intent=", stage2_truck_ram_intent_active, " truck_lane=", stage2_truck_lane_index, " police_lane=", stage2_police_lane_index, " visual_lane=", _stage2_lane_index_for_offset(stage2_drive_lane), " shift_active=", stage2_drive_lane_shift_active, " phase=", stage2_police_phase)
	if not stage2_police_pass_completed:
		print("[PHASE_B_RAM_CHECK] reject=pass_not_completed")
		return
	if stage2_passing_lock:
		print("[PHASE_B_RAM_CHECK] reject=passing_lock")
		return
	if not stage2_truck_ram_intent_active:
		print("[PHASE_B_RAM_CHECK] reject=ram_intent_inactive")
		return
	if stage2_police_wrecked:
		print("[PHASE_B_RAM_CHECK] reject=already_wrecked")
		return
	if stage2_police_ram_hit_applied:
		print("[PHASE_B_RAM_CHECK] reject=one_shot_already_applied")
		return
	var truck_lane := clampi(stage2_truck_lane_index, 0, 2)
	var police_lane := clampi(stage2_police_lane_index, 0, 2)
	if truck_lane != police_lane:
		print("[PHASE_B_RAM_CHECK] reject=logical_lane_mismatch truck_lane=", truck_lane, " police_lane=", police_lane)
		return
	if not _stage2_ram_contact_is_visually_aligned():
		print("[PHASE_B_RAM_CHECK] reject=visual_contact_window")
		return
	var return_lane_offset := stage2_drive_lane_shift_start
	stage2_police_ram_hit_applied = true
	stage2_police_contact_bump_elapsed = 0.0
	# A RAM impact is a collision, never a tire-screech lane-change sound.
	_play_stage2_one_shot(STAGE2_CAR_COLLISION_SOUND, "Stage2CarCollisionSFX")
	_stage2_damage_police_car(1)
	# The truck has made contact. Reverse the active lane transition so it
	# recoils back to the lane it attacked from instead of driving over the wreck.
	if stage2_police_wrecked and stage2_drive_lane_shift_active:
		stage2_drive_lane_shift_start = stage2_drive_lane
		stage2_drive_lane_target = return_lane_offset
		stage2_drive_lane_shift_elapsed = 0.0
		stage2_truck_lane_index = clampi(_stage2_lane_index_for_offset(return_lane_offset), 0, 2)


func _stage2_smootherstep(progress: float) -> float:
	var t := clampf(progress, 0.0, 1.0)
	return t * t * t * (t * (t * 6.0 - 15.0) + 10.0)


func _stage2_update_police_lane_swerve(delta: float) -> void:
	if not stage2_police_lane_swerve_active:
		return
	stage2_police_lane_swerve_elapsed = minf(stage2_police_lane_swerve_elapsed + maxf(delta, 0.0), STAGE2_POLICE_LANE_SWERVE_SECONDS)
	var progress := stage2_police_lane_swerve_elapsed / STAGE2_POLICE_LANE_SWERVE_SECONDS
	stage2_police_lane_swerve_visual_y = lerpf(stage2_police_lane_swerve_start_y, stage2_police_lane_swerve_target_y, _stage2_smootherstep(progress))
	if progress >= 1.0:
		stage2_police_lane_swerve_active = false
		stage2_police_lane_swerve_visual_y = stage2_police_lane_swerve_target_y


func _stage2_enforce_police_lane_invariant() -> void:
	if stage2_police_wrecked:
		return
	var lane_y: Array[float] = _stage2_lane_y_positions()
	if lane_y.size() != 3:
		push_error("Stage 2 road geometry must provide exactly three lane Y coordinates.")
		return

	var logical_lane_offset := stage2_drive_lane_target if stage2_drive_lane_shift_active else stage2_drive_lane
	var player_lane := clampi(_stage2_lane_index_for_offset(logical_lane_offset), 0, 2)
	stage2_truck_lane_index = player_lane
	stage2_police_lane_index = clampi(stage2_police_lane_index, 0, 2)

	if stage2_truck_ram_intent_active and not stage2_passing_lock:
		var ram_police_y: float = lane_y[stage2_police_lane_index]
		# A RAM request is only armed after the police is fully ahead. Keep the
		# existing one-hit contact path, but never pull a still-passing car through
		# the truck's lane; that case is handled by the yield arbiter.
		stage2_police_lane_swerve_active = false
		stage2_police_lane_swerve_start_y = ram_police_y
		stage2_police_lane_swerve_target_y = ram_police_y
		stage2_police_lane_swerve_visual_y = ram_police_y
		stage2_police_lane_swerve_elapsed = STAGE2_POLICE_LANE_SWERVE_SECONDS
		if is_instance_valid(stage2_police_root):
			_update_stage2_police_root_position(ram_police_y)
		_stage2_apply_ram_damage_if_aligned()
		return

	if is_instance_valid(stage2_police_root):
		if stage2_police_lane_swerve_active:
			_update_stage2_police_root_position(stage2_police_lane_swerve_visual_y)
		else:
			_update_stage2_police_root_position(lane_y[stage2_police_lane_index])


func _update_stage2_police_root_position(lane_y: float = -1.0e20) -> void:
	if not is_instance_valid(stage2_police_root):
		return
	var bump_progress := clampf(stage2_police_contact_bump_elapsed / 0.22, 0.0, 1.0)
	var bump_envelope := sin(bump_progress * PI) if bump_progress < 1.0 else 0.0
	if stage2_police_wrecked:
		# Destruction and rubble remain locked to the lane captured on impact.
		# No lane interpolation or vertical recoil is applied after the hit.
		stage2_police_root.position = Vector2(stage2_police_screen_x, stage2_police_wreck_y)
		stage2_police_root.z_as_relative = false
		stage2_police_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_root.global_position.y)
		return
	var resolved_lane_y := lane_y
	if stage2_police_lane_swerve_active:
		resolved_lane_y = stage2_police_lane_swerve_visual_y
	elif resolved_lane_y < -1.0e19:
		var lane_positions: Array[float] = _stage2_lane_y_positions()
		resolved_lane_y = lane_positions[clampi(stage2_police_lane_index, 0, lane_positions.size() - 1)]
	stage2_police_root.position = Vector2(stage2_police_screen_x + 4.0 * bump_envelope, resolved_lane_y)
	stage2_police_root.z_as_relative = false
	stage2_police_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_root.global_position.y)


func _stage2_apply_police_chassis_pose() -> void:
	if not is_instance_valid(stage2_police_sprite):
		return
	var pose_name := String(stage2_police_sprite.animation)
	var rear_offset: Vector2 = stage2_police_rear_axle_offsets.get(pose_name, stage2_police_rear_axle_offsets.get("drive", Vector2.ZERO))
	var front_offset: Vector2 = stage2_police_front_axle_offsets.get(pose_name, stage2_police_front_axle_offsets.get("drive", Vector2.ZERO))
	# Police-car wheel-pivot calibration. All percentages use the visible tire diameter
	# in chassis-local units; the straight-driving baseline and wheel scale stay unchanged.
	var visible_wheel_bounds := _stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)
	var wheel_diameter_local := maxf(maxf(visible_wheel_bounds.size.x, visible_wheel_bounds.size.y) * stage2_police_wheel_scale, 1.0)
	rear_offset += Vector2(wheel_diameter_local * 0.20, -wheel_diameter_local * 0.40)
	front_offset += Vector2(-wheel_diameter_local * 0.13, -wheel_diameter_local * 0.40)
	if pose_name == "swerve_down":
		rear_offset.x += wheel_diameter_local * 0.02
		front_offset.x += wheel_diameter_local * 0.40
		# Additional requested swerve-down calibration, relative to the current pivots.
		rear_offset.x += wheel_diameter_local * 0.02
		front_offset += Vector2(-wheel_diameter_local * 0.05, -wheel_diameter_local * 0.02)
	elif pose_name == "swerve_up":
		rear_offset += Vector2(wheel_diameter_local * 0.05, -wheel_diameter_local * 0.10)
		front_offset.x -= wheel_diameter_local * 0.02
		# Additional requested swerve-up calibration, relative to the current pivots.
		rear_offset.x -= wheel_diameter_local * 0.20
		front_offset += Vector2(-wheel_diameter_local * 0.20, wheel_diameter_local * 0.10)
	if is_instance_valid(stage2_police_rear_axle):
		stage2_police_rear_axle.position = rear_offset
	if is_instance_valid(stage2_police_front_axle):
		stage2_police_front_axle.position = front_offset
	if is_instance_valid(stage2_police_rear_wheel):
		stage2_police_rear_wheel.rotation = stage2_police_rear_wheel_spin
	if is_instance_valid(stage2_police_front_wheel):
		stage2_police_front_wheel.rotation = stage2_police_front_wheel_spin
	var wheel_bounds := _stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)
	var wheel_radius := maxf(maxf(wheel_bounds.size.x, wheel_bounds.size.y) * stage2_police_wheel_scale * 0.5, 1.0)
	stage2_police_drive_bottom_offset = rear_offset.y * stage2_police_chassis_scale + wheel_radius * stage2_police_chassis_scale


func _stage2_update_police_wheel_spin(delta: float) -> void:
	if stage2_police_wrecked or not is_instance_valid(stage2_police_sprite) or not is_instance_valid(stage2_police_front_wheel) or not is_instance_valid(stage2_police_rear_wheel):
		return
	var wheel_bounds := _stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)
	var front_radius := maxf(maxf(wheel_bounds.size.x, wheel_bounds.size.y) * stage2_police_front_wheel.scale.x * 0.5, 1.0)
	var rear_radius := maxf(maxf(wheel_bounds.size.x, wheel_bounds.size.y) * stage2_police_rear_wheel.scale.x * 0.5, 1.0)
	var local_road_speed := absf(_get_stage2_drive_speed_for_frame(delta)) / maxf(stage2_police_chassis_scale, 0.001)
	stage2_police_front_wheel_spin = fposmod(stage2_police_front_wheel_spin + (local_road_speed * delta) / front_radius, TAU)
	stage2_police_rear_wheel_spin = fposmod(stage2_police_rear_wheel_spin + (local_road_speed * delta) / rear_radius, TAU)
	stage2_police_front_wheel.rotation = stage2_police_front_wheel_spin
	stage2_police_rear_wheel.rotation = stage2_police_rear_wheel_spin


func _update_stage2_police_frame_effects() -> void:
	if not is_instance_valid(stage2_police_sprite):
		return
	_stage2_apply_police_chassis_pose()
	if is_instance_valid(stage2_police_light_glow):
		# Keep the beacon active through the lane-change artwork instead of hiding it.
		stage2_police_light_glow.visible = not stage2_police_wrecked and stage2_police_sprite.visible
		var light_frame_index := posmod(stage2_police_sprite.frame, STAGE2_POLICE_LIGHT_POSITIONS.size())
		stage2_police_light_glow.position = (STAGE2_POLICE_LIGHT_POSITIONS[light_frame_index] - Vector2(112.0, 70.0)) / maxf(stage2_police_chassis_scale, 0.001)
		var light_color: Color = STAGE2_POLICE_LIGHT_COLORS[light_frame_index]
		stage2_police_light_glow.modulate = Color(light_color.r, light_color.g, light_color.b, 0.78)


func _play_stage2_police_lane_change_animation() -> void:
	if not is_instance_valid(stage2_police_sprite) or stage2_police_wrecked:
		return
	if stage2_police_sprite.sprite_frames == null:
		return
	# Screen-space Y decreases toward the upper lane. Select the matching
	# authored half of Pig 3.png instead of playing both directions in sequence.
	var animation_name := "swerve_up" if stage2_police_lane_swerve_target_y < stage2_police_lane_swerve_start_y else "swerve_down"
	if not stage2_police_sprite.sprite_frames.has_animation(animation_name):
		return
	stage2_police_sprite.play(animation_name)
	_update_stage2_police_frame_effects()


func _on_stage2_police_animation_finished() -> void:
	if not is_instance_valid(stage2_police_sprite) or stage2_police_wrecked:
		return
	if String(stage2_police_sprite.animation) in ["swerve_up", "swerve_down"]:
		stage2_police_sprite.play("drive")
		_update_stage2_police_frame_effects()


func _stage2_advance_police_screen_x(delta: float, truck_x: float) -> void:
	if stage2_police_wrecked or stage2_police_lane_swerve_active:
		return

	var target_pass_x := truck_x + 220.0
	var target_ahead_x := truck_x + 360.0
	# Align the two facing opaque sprite edges, not their full-car rectangles.
	# Eight pixels of solid-alpha bumper overlap brings the truck visibly closer;
	# the hit window is only four pixels wide around that measured contact edge.
	var engage_x := stage2_police_screen_x
	if is_instance_valid(stage2_truck_art) and is_instance_valid(stage2_police_sprite):
		var truck_texture := _stage2_get_truck_current_frame_texture()
		var police_texture := stage2_police_sprite.sprite_frames.get_frame_texture(stage2_police_sprite.animation, stage2_police_sprite.frame)
		var truck_alpha_bounds := _stage2_texture_visible_bounds(truck_texture)
		var police_alpha_bounds := _stage2_texture_visible_bounds(police_texture)
		if truck_alpha_bounds.size != Vector2.ZERO and police_alpha_bounds.size != Vector2.ZERO:
			var truck_edge := _stage2_texture_horizontal_contact_edge(truck_texture, true)
			var police_edge := _stage2_texture_horizontal_contact_edge(police_texture, false)
			if truck_edge.size != Vector2.ZERO and police_edge.size != Vector2.ZERO:
				var truck_front_from_root := stage2_truck_art.to_global(Vector2(truck_edge.end.x, 0.0)).x - stage2_truck_root.global_position.x
				var police_rear_from_root := stage2_police_sprite.to_global(Vector2(police_edge.position.x, 0.0)).x - stage2_police_root.global_position.x
				engage_x = stage2_truck_root.global_position.x + truck_front_from_root - police_rear_from_root + STAGE2_RAM_BUMPER_TARGET_GAP

	match stage2_police_phase:
		Stage2PolicePhase.APPROACH_PASS:
			# Pull up quickly beside and past the truck while remaining in a safe lane.
			stage2_police_screen_x = move_toward(stage2_police_screen_x, target_pass_x, 380.0 * delta)
			if stage2_police_screen_x >= target_pass_x - 2.0:
				stage2_police_phase = Stage2PolicePhase.ADVANCE_AHEAD
				stage2_police_phase_timer = 0.0
		Stage2PolicePhase.ADVANCE_AHEAD:
			# Continue ahead before easing off for the player's RAM opportunity.
			stage2_police_screen_x = move_toward(stage2_police_screen_x, target_ahead_x, 260.0 * delta)
			if stage2_police_screen_x >= target_ahead_x - 2.0:
				stage2_police_phase = Stage2PolicePhase.HOLD_ENGAGEMENT
				stage2_police_phase_timer = 0.0
		Stage2PolicePhase.HOLD_ENGAGEMENT:
			# Ease to the measured positive bumper gap. This keeps the police fully
			# ahead without sprite overlap and leaves the one-hit RAM contact window ready.
			stage2_police_screen_x = move_toward(stage2_police_screen_x, engage_x, 300.0 * delta)


func _stage2_begin_wreck_impact_if_contact() -> bool:
	if stage2_police_wreck_impact_active:
		return false
	if not is_instance_valid(stage2_police_wreck_sprite) or not is_instance_valid(stage2_police_wreck_root):
		return false
	if not is_instance_valid(stage2_truck_root) or not is_instance_valid(stage2_truck_art):
		return false
	if not _stage2_truck_and_wreck_share_rendered_lane():
		return false
	var frame_count := stage2_police_wreck_sprite.sprite_frames.get_frame_count("explosion")
	if frame_count <= 0:
		return false
	var rubble_texture := stage2_police_wreck_sprite.sprite_frames.get_frame_texture("explosion", frame_count - 1)
	if rubble_texture == null:
		return false
	var truck_texture := _stage2_get_truck_current_frame_texture()
	var contact := _stage2_sprite_alpha_masks_overlap(stage2_truck_art, truck_texture, stage2_police_wreck_sprite, rubble_texture)
	if not contact and is_instance_valid(stage2_truck_rear_wheel):
		contact = _stage2_sprite_alpha_masks_overlap(stage2_truck_rear_wheel, stage2_truck_rear_wheel.texture, stage2_police_wreck_sprite, rubble_texture)
	if not contact and is_instance_valid(stage2_truck_front_wheel):
		contact = _stage2_sprite_alpha_masks_overlap(stage2_truck_front_wheel, stage2_truck_front_wheel.texture, stage2_police_wreck_sprite, rubble_texture)
	if not contact:
		return false
	# Contact with the truck may jolt/rotate the rubble, but it must never
	# displace a destroyed cruiser into another lane.
	stage2_police_wreck_impact_active = true
	stage2_police_wreck_impact_elapsed = 0.0
	stage2_police_wreck_impact_start_y = stage2_police_wreck_y
	stage2_police_wreck_impact_target_y = stage2_police_wreck_y
	stage2_police_wreck_impact_target_lane = stage2_police_wreck_lane_index
	if not stage2_police_wreck_contact_sound_played:
		stage2_police_wreck_contact_sound_played = true
		_play_stage2_one_shot(STAGE2_CAR_COLLISION_SOUND, "Stage2WreckImpactSFX")
	return true


func _stage2_update_police_wreck_impact(delta: float) -> bool:
	if not stage2_police_wreck_impact_active:
		return false
	const WRECK_IMPACT_SECONDS := 0.42
	stage2_police_wreck_impact_elapsed = minf(stage2_police_wreck_impact_elapsed + maxf(delta, 0.0), WRECK_IMPACT_SECONDS)
	var progress := clampf(stage2_police_wreck_impact_elapsed / WRECK_IMPACT_SECONDS, 0.0, 1.0)
	# Preserve the captured lane for the entire impact response. Only a
	# restrained rotational jolt is allowed; vertical translation is forbidden.
	stage2_police_wreck_y = stage2_police_wreck_impact_start_y
	if is_instance_valid(stage2_police_wreck_sprite):
		stage2_police_wreck_sprite.rotation = sin(progress * PI) * 0.10
	if progress >= 1.0:
		stage2_police_wreck_lane_index = stage2_police_wreck_impact_target_lane
		stage2_police_wreck_impact_active = false
		stage2_police_wreck_y = stage2_police_wreck_impact_target_y
		if is_instance_valid(stage2_police_wreck_sprite):
			stage2_police_wreck_sprite.rotation = 0.0
	stage2_police_wreck_root.position = Vector2(stage2_police_wreck_root.position.x, stage2_police_wreck_y)
	stage2_police_wreck_root.z_as_relative = false
	stage2_police_wreck_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_wreck_root.global_position.y)
	return true


func _stage2_detach_completed_police_wreck() -> void:
	if not is_instance_valid(stage2_police_root) or not is_instance_valid(stage2_police_explosion_sprite):
		return
	if is_instance_valid(stage2_police_wreck_root) and is_instance_valid(stage2_police_wreck_sprite):
		stage2_police_older_wreck_roots.append(stage2_police_wreck_root)
		stage2_police_older_wreck_sprites.append(stage2_police_wreck_sprite)
	if not is_instance_valid(stage2_police_wreck_layer):
		stage2_police_wreck_layer = Node2D.new()
		stage2_police_wreck_layer.name = "Stage2PersistentPoliceWrecks"
		stage2_truck_layer.add_child(stage2_police_wreck_layer)
	var old_root := stage2_police_root
	old_root.reparent(stage2_police_wreck_layer, true)
	old_root.z_as_relative = false
	stage2_police_wreck_root = old_root
	stage2_police_wreck_sprite = stage2_police_explosion_sprite
	stage2_police_wreck_contact_sound_played = false
	stage2_police_explosion_sprite = null
	stage2_police_wreck_root.z_as_relative = false
	stage2_police_wreck_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_wreck_root.global_position.y)


func _stage2_update_persistent_police_wreck(delta: float) -> void:
	for wreck_index in range(stage2_police_older_wreck_roots.size() - 1, -1, -1):
		var older_root := stage2_police_older_wreck_roots[wreck_index]
		var older_sprite := stage2_police_older_wreck_sprites[wreck_index]
		if not is_instance_valid(older_root) or not is_instance_valid(older_sprite):
			stage2_police_older_wreck_roots.remove_at(wreck_index)
			stage2_police_older_wreck_sprites.remove_at(wreck_index)
			continue
		older_root.position.x -= stage2_drive_speed * maxf(delta, 0.0)
		older_root.z_as_relative = false
		older_root.z_index = _stage2_vehicle_depth_z_for_center_y(older_root.global_position.y)
		var older_count := older_sprite.sprite_frames.get_frame_count("explosion")
		var older_half_width := 150.0
		if older_count > 0:
			var older_texture := older_sprite.sprite_frames.get_frame_texture("explosion", older_count - 1)
			if older_texture != null:
				older_half_width = older_texture.get_width() * 0.5 * absf(older_sprite.scale.x)
		if older_root.position.x + older_half_width < 0.0:
			older_root.queue_free()
			stage2_police_older_wreck_roots.remove_at(wreck_index)
			stage2_police_older_wreck_sprites.remove_at(wreck_index)
	if not is_instance_valid(stage2_police_wreck_root) or not is_instance_valid(stage2_police_wreck_sprite):
		return
	if _stage2_update_police_wreck_impact(delta):
		stage2_police_wreck_root.position = Vector2(stage2_police_wreck_root.position.x - stage2_drive_speed * maxf(delta, 0.0), stage2_police_wreck_y)
	else:
		var wreck_x := stage2_police_wreck_root.position.x - stage2_drive_speed * maxf(delta, 0.0)
		stage2_police_wreck_y = stage2_police_wreck_root.position.y
		stage2_police_wreck_root.position = Vector2(wreck_x, stage2_police_wreck_y)
		stage2_police_wreck_root.z_as_relative = false
		stage2_police_wreck_root.z_index = _stage2_vehicle_depth_z_for_center_y(stage2_police_wreck_root.global_position.y)
		if _stage2_begin_wreck_impact_if_contact():
			_stage2_update_police_wreck_impact(delta)
	var rubble_half_width := 150.0
	var frame_count := stage2_police_wreck_sprite.sprite_frames.get_frame_count("explosion")
	if frame_count > 0:
		var texture := stage2_police_wreck_sprite.sprite_frames.get_frame_texture("explosion", frame_count - 1)
		if texture != null:
			rubble_half_width = texture.get_width() * 0.5 * absf(stage2_police_wreck_sprite.scale.x)
	_stage2_update_persistent_wreck_depths()
	if stage2_police_wreck_root.position.x + rubble_half_width < 0.0:
		stage2_police_wreck_root.queue_free()
		stage2_police_wreck_root = null
		stage2_police_wreck_sprite = null
		stage2_police_wreck_impact_active = false
		stage2_police_wreck_impact_elapsed = 0.0


func _update_stage2_police_encounter(delta: float) -> void:
	if not stage2_driving_active or stage2_current_mission != 2:
		return
	_stage2_update_persistent_police_wreck(delta)
	if stage2_police_wrecked:
		if not is_instance_valid(stage2_police_root):
			return
		stage2_police_contact_bump_elapsed = minf(stage2_police_contact_bump_elapsed + maxf(delta, 0.0), 0.22)
		var destruction_duration := 12.0 / 7.5
		if not stage2_police_explosion_finished or stage2_police_destroy_elapsed < destruction_duration:
			stage2_police_destroy_elapsed += maxf(delta, 0.0)
			var progress := clampf(stage2_police_destroy_elapsed / destruction_duration, 0.0, 1.0)
			var accelerating_progress := (progress + 0.1 * progress * progress) / 1.1
			stage2_police_screen_x = lerpf(stage2_police_destroy_start_x, get_viewport_rect().size.x - 120.0, accelerating_progress)
			_update_stage2_police_root_position()
			return
		if stage2_police_rubble_hold_remaining > 0.0:
			stage2_police_rubble_hold_remaining = maxf(0.0, stage2_police_rubble_hold_remaining - maxf(delta, 0.0))
			_update_stage2_police_root_position()
			return
		_stage2_detach_completed_police_wreck()
		_create_stage2_police_encounter(true)
		return
	stage2_police_contact_bump_elapsed = minf(stage2_police_contact_bump_elapsed + maxf(delta, 0.0), 0.22)
	if not is_instance_valid(stage2_police_root) or not is_instance_valid(stage2_police_sprite) or not is_instance_valid(stage2_truck_root):
		return
	_stage2_update_police_lane_swerve(delta)
	_stage2_update_police_wheel_spin(delta)
	var truck_x := stage2_truck_root.position.x
	if is_instance_valid(stage2_truck_art):
		truck_x += stage2_truck_art.position.x
	_stage2_advance_police_screen_x(maxf(delta, 0.0), truck_x)
	_update_stage2_police_root_position()
	_stage2_update_passing_lock()

func _reset_stage2_encounter_transients() -> void:
	# Remove any temporary horizontal offsets before clearing their owners so
	# encounter restart/teardown cannot strand the truck at a bumped X position.
	var transient_x_offset := stage2_truck_lane_bump_x_offset + stage2_truck_ram_lunge_offset
	var was_recoiling := stage2_truck_collision_recoil_active
	if is_instance_valid(stage2_truck_root):
		stage2_truck_root.position.x -= transient_x_offset
	if was_recoiling:
		# Recoil is the reversed lane transition itself; do not leave that
		# transition running after its encounter state has been reset.
		var safe_lane_offset := _stage2_lane_offset_for_index(clampi(stage2_truck_lane_index, 0, 2))
		stage2_drive_lane = safe_lane_offset
		stage2_drive_lane_target = safe_lane_offset
		stage2_drive_lane_shift_start = safe_lane_offset
		stage2_drive_lane_shift_elapsed = 0.0
		stage2_drive_lane_shift_active = false
	stage2_passing_lock = false
	stage2_police_pass_completed = false
	stage2_truck_collision_recoil_active = false
	stage2_truck_lane_bump_active = false
	stage2_truck_lane_bump_elapsed = 0.0
	stage2_truck_lane_bump_x_offset = 0.0
	stage2_truck_ram_lunge_active = false
	stage2_truck_ram_lunge_elapsed = 0.0
	stage2_truck_ram_lunge_offset = 0.0
	stage2_truck_ram_intent_active = false
	stage2_police_ram_hit_applied = false
	stage2_police_wreck_impact_active = false
	stage2_police_wreck_impact_elapsed = 0.0
	stage2_police_wreck_impact_start_y = 0.0
	stage2_police_wreck_impact_target_y = 0.0
	stage2_police_wreck_impact_target_lane = stage2_police_wreck_lane_index
	# The pass/recoil depth override is derived, not persistent. Restore ordinary
	# wheel-contact Y sorting; the normal depth arbiter may reapply it if needed.
	if is_instance_valid(stage2_truck_root):
		stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)


func _clear_stage2_police_encounter(release_assets: bool = false) -> void:
	_reset_stage2_encounter_transients()
	if is_instance_valid(stage2_police_wreck_root):
		stage2_police_wreck_root.queue_free()
	stage2_police_wreck_root = null
	stage2_police_wreck_sprite = null
	stage2_police_wreck_contact_sound_played = false
	for older_root in stage2_police_older_wreck_roots:
		if is_instance_valid(older_root):
			older_root.queue_free()
	stage2_police_older_wreck_roots.clear()
	stage2_police_older_wreck_sprites.clear()
	if is_instance_valid(stage2_police_wreck_layer):
		stage2_police_wreck_layer.queue_free()
	stage2_police_wreck_layer = null
	stage2_police_phase = Stage2PolicePhase.APPROACH_PASS
	stage2_police_phase_timer = 0.0
	stage2_police_wrecked = false
	stage2_truck_ram_intent_active = false
	stage2_police_ram_hit_applied = false
	stage2_police_hp = 1
	stage2_police_explosion_finished = false
	stage2_police_rubble_hold_remaining = 0.0
	stage2_police_wreck_y = 0.0
	stage2_police_wreck_impact_active = false
	stage2_police_wreck_impact_elapsed = 0.0
	stage2_police_wreck_impact_start_y = 0.0
	stage2_police_wreck_impact_target_y = 0.0
	stage2_police_wreck_impact_target_lane = 1
	stage2_police_wreck_shadow = null
	stage2_police_contact_bump_elapsed = 0.22
	stage2_police_destroy_elapsed = 0.0
	stage2_police_destroy_start_x = 0.0
	stage2_police_explosion_sprite = null
	if is_instance_valid(stage2_police_layer):
		stage2_police_layer.queue_free()
	stage2_police_layer = null
	stage2_police_root = null
	stage2_police_sprite = null
	stage2_police_front_axle = null
	stage2_police_rear_axle = null
	stage2_police_front_wheel = null
	stage2_police_rear_wheel = null
	stage2_police_light_glow = null
	if release_assets:
		stage2_police_sprite_frames_cache.clear()
		stage2_police_explosion_frames_cache = null



func _sample_bilinear_rgba(img: Image, fx: float, fy: float) -> Color:
	var w := img.get_width()
	var h := img.get_height()
	if w <= 0 or h <= 0:
		return Color.TRANSPARENT
	var cx := clampf(fx, 0.0, float(w - 1))
	var cy := clampf(fy, 0.0, float(h - 1))
	var x0 := floori(cx)
	var y0 := floori(cy)
	var x1 := mini(x0 + 1, w - 1)
	var y1 := mini(y0 + 1, h - 1)
	var tx := cx - float(x0)
	var ty := cy - float(y0)
	var top := img.get_pixel(x0, y0).lerp(img.get_pixel(x1, y0), tx)
	var bottom := img.get_pixel(x0, y1).lerp(img.get_pixel(x1, y1), tx)
	return top.lerp(bottom, ty)


func _rotate_stage2_truck_wheel_in_frame(frame_image: Image, wheel_center: Vector2, angle: float, radius: float) -> void:
	# The truck's authored wheel artwork is rotated in-place within its own frame.
	# This shared sampler is used by the truck animation only.
	var source_image := frame_image.duplicate()
	var radius_squared := radius * radius
	var min_x := maxi(0, floori(wheel_center.x - radius))
	var max_x := mini(frame_image.get_width() - 1, ceili(wheel_center.x + radius))
	var min_y := maxi(0, floori(wheel_center.y - radius))
	var max_y := mini(frame_image.get_height() - 1, ceili(wheel_center.y + radius))
	for y in range(min_y, max_y + 1):
		for x in range(min_x, max_x + 1):
			var destination_offset := Vector2(float(x), float(y)) - wheel_center
			if destination_offset.length_squared() > radius_squared:
				continue
			var source_offset := destination_offset.rotated(-angle)
			if source_offset.length_squared() > radius_squared:
				continue
			var sx := wheel_center.x + source_offset.x
			var sy := wheel_center.y + source_offset.y
			frame_image.set_pixel(x, y, _sample_bilinear_rgba(source_image, sx, sy))


func _stage2_prepare_truck_frames() -> bool:
	stage2_truck_animation_frames = {"drive": [STAGE2_TRUCK_CHASSIS_TEXTURE], "swerve_up": [STAGE2_TRUCK_CHASSIS_UP_TEXTURE], "swerve_down": [STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE]}
	stage2_truck_animation_sheets = {"drive": STAGE2_TRUCK_CHASSIS_TEXTURE, "swerve_up": STAGE2_TRUCK_CHASSIS_UP_TEXTURE, "swerve_down": STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE}
	stage2_truck_frame_vertical_offsets = {"drive": [0.0], "swerve_up": [0.0], "swerve_down": [0.0]}
	stage2_truck_collision_textures.clear()
	for animation_name in ["drive", "swerve_up", "swerve_down"]:
		for frame_texture in stage2_truck_animation_frames.get(animation_name, []):
			if frame_texture is Texture2D:
				stage2_truck_collision_textures.append(frame_texture as Texture2D)
	if STAGE2_TRUCK_CHASSIS_TEXTURE == null or STAGE2_TRUCK_CHASSIS_UP_TEXTURE == null or STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE == null or STAGE2_TRUCK_WHEEL_TEXTURE == null or STAGE2_TRUCK_WHEEL_UP_TEXTURE == null or STAGE2_TRUCK_WHEEL_DOWN_TEXTURE == null:
		push_error("Stage 2 directional truck rig requires all three chassis and all three wheel textures.")
		return false
	var image := STAGE2_TRUCK_CHASSIS_TEXTURE.get_image()
	if image == null or image.is_empty():
		return false
	var opaque := Rect2i()
	var found := false
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			if image.get_pixel(x, y).a > 0.01:
				if not found:
					opaque = Rect2i(x, y, 1, 1)
					found = true
				else:
					var right := maxi(opaque.position.x + opaque.size.x, x + 1)
					var bottom := maxi(opaque.position.y + opaque.size.y, y + 1)
					opaque.position.x = mini(opaque.position.x, x)
					opaque.position.y = mini(opaque.position.y, y)
					opaque.size = Vector2i(right - opaque.position.x, bottom - opaque.position.y)
	if not found:
		return false
	stage2_truck_drive_scale = minf(278.0 / float(opaque.size.x), 139.0 / float(opaque.size.y))
	var wheel_bounds := _stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)
	if wheel_bounds.size.x <= 0.0:
		return false
	# Use the midpoint between the previously oversized 286px target and
	# undersized 158px target: 222px for BOTH wheels. This keeps them identical.
	stage2_truck_wheel_radius = 111.0
	stage2_truck_wheel_scale = (222.0 * 0.97 * 0.95 * 1.02 * 0.97) / float(wheel_bounds.size.x)
	stage2_truck_front_wheel_scale = stage2_truck_wheel_scale
	stage2_truck_swerve_scales = {"swerve_up": stage2_truck_drive_scale, "swerve_down": stage2_truck_drive_scale}
	stage2_truck_chassis_baseline_bottom = float(opaque.position.y + opaque.size.y)
	# Calibrated chassis-local wheel-arch centers for each art pose.
	# Manual chassis-local hub calibration. Keep both wheel centers on the
	# same longitudinal axle lines in every pose; only the authored arch height
	# changes during a swerve. Drive values remain the straight-driving baseline.
	stage2_truck_rear_axle_offsets = {
		"drive": Vector2(-357.0, 291.571984704),
		# Up: move right by 20% of the current horizontal offset and down by 15% of the current vertical offset.
		"swerve_up": Vector2(-291.2, 312.8),
		# Down: move left by 20% of the current horizontal offset and down by 15% vertically.
		"swerve_down": Vector2(-396.312, 283.30848)
	}
	stage2_truck_front_axle_offsets = {
		"drive": Vector2(416.16, 291.571984704),
		# Up: move right by 20% of the current horizontal offset; vertical position unchanged.
		"swerve_up": Vector2(475.3686, 261.12),
		# Down: move left by 20% of the current horizontal offset and down by 15% vertically.
		"swerve_down": Vector2(312.032, 308.085)
	}
	return true


func _stage2_set_truck_animation(animation_name: String, reset_frame: bool = true) -> void:
	if not stage2_truck_animation_frames.has(animation_name) or not is_instance_valid(stage2_truck_art):
		return
	if stage2_truck_animation_name != animation_name or reset_frame:
		stage2_truck_animation_name = animation_name
		stage2_truck_animation_frame = 0
		stage2_truck_animation_elapsed = 0.0
	_stage2_apply_truck_animation_frame()
	


func _stage2_create_truck_axle_debug_marker(parent: Node2D, marker_name: String, marker_color: Color) -> void:
	var marker := Node2D.new()
	marker.name = marker_name
	marker.z_index = 50
	marker.z_as_relative = true
	parent.add_child(marker)
	var crosshair_backing := Line2D.new()
	crosshair_backing.name = "CrosshairBacking"
	crosshair_backing.width = 7.0
	crosshair_backing.default_color = Color("#08060d")
	crosshair_backing.points = PackedVector2Array([Vector2(-14.0, 0.0), Vector2(14.0, 0.0), Vector2.ZERO, Vector2(0.0, -14.0), Vector2(0.0, 14.0)])
	marker.add_child(crosshair_backing)
	var crosshair := Line2D.new()
	crosshair.name = "Crosshair"
	crosshair.width = 3.5
	crosshair.default_color = marker_color
	crosshair.points = crosshair_backing.points
	marker.add_child(crosshair)
	var circle_backing := Line2D.new()
	circle_backing.name = "WheelCenterCircleBacking"
	circle_backing.width = 6.0
	circle_backing.default_color = Color("#08060d")
	var circle := Line2D.new()
	circle.name = "WheelCenterCircle"
	circle.width = 2.5
	circle.default_color = marker_color
	var circle_points := PackedVector2Array()
	for index in range(25):
		var angle := TAU * float(index) / 24.0
		circle_points.append(Vector2(cos(angle), sin(angle)) * 12.0)
	circle.points = circle_points
	circle_backing.points = circle_points
	marker.add_child(circle_backing)
	marker.add_child(circle)


func _stage2_apply_truck_animation_frame() -> void:
	if not is_instance_valid(stage2_truck_art) or not stage2_truck_animation_sheets.has(stage2_truck_animation_name):
		return
	# Use the source 4x2 sheet directly and reset slicing/clipping on every swap.
	stage2_truck_art.texture = stage2_truck_animation_sheets[stage2_truck_animation_name]
	stage2_truck_art.hframes = 1
	stage2_truck_art.vframes = 1
	stage2_truck_art.frame = 0
	stage2_truck_art.region_enabled = false
	stage2_truck_art.region_rect = Rect2()
	stage2_truck_art.clip_children = CanvasItem.CLIP_CHILDREN_DISABLED
	stage2_truck_art.modulate = Color.WHITE
	stage2_truck_art.self_modulate = Color.WHITE
	# Capture the pose name and both calibrated axle coordinates once. The
	# chassis, pivots, wheel artwork, and HUD all consume this same frame snapshot.
	var pose_snapshot: Dictionary = {
		"name": stage2_truck_animation_name,
		"rear": stage2_truck_rear_axle_offsets.get(stage2_truck_animation_name, stage2_truck_rear_axle_offsets["drive"]),
		"front": stage2_truck_front_axle_offsets.get(stage2_truck_animation_name, stage2_truck_front_axle_offsets["drive"])
	}
	var snapshot_pose: String = str(pose_snapshot["name"])
	var rear_target: Vector2 = pose_snapshot["rear"]
	var front_target: Vector2 = pose_snapshot["front"]
	var frame_offsets: Array = stage2_truck_frame_vertical_offsets.get(snapshot_pose, [])
	var frame_offset_y := 0.0
	if not frame_offsets.is_empty():
		frame_offset_y = float(frame_offsets[clampi(stage2_truck_animation_frame, 0, frame_offsets.size() - 1)])
	stage2_truck_art.offset = Vector2(0.0, frame_offset_y)
	# Apply both axle coordinates before publishing the calibration readout.
	if is_instance_valid(stage2_truck_rear_axle):
		stage2_truck_rear_axle.position = rear_target
	if is_instance_valid(stage2_truck_front_axle):
		stage2_truck_front_axle.position = front_target
	if STAGE2_TRUCK_CALIBRATION_DEBUG:
		var calibration_label := get_node_or_null("Stage2TruckCalibrationLayer/Stage2TruckCalibrationReadout") as Label
		if is_instance_valid(calibration_label):
			calibration_label.text = "TRUCK CALIBRATION: " + snapshot_pose + "  |  rear " + str(rear_target) + "  front " + str(front_target)
	# The chassis node itself never idles/bobs vertically. Lane transitions
	# move the truck root and both axle pivots together; this offset only
	# compensates transparent-padding/pivot drift inside the active sheet cell.
	stage2_truck_art.position.y = stage2_truck_art_home_y


func _stage2_wheel_scale_for_texture(texture: Texture2D) -> float:
	var visible_bounds := _stage2_texture_visible_bounds(texture)
	var visible_diameter := maxf(visible_bounds.size.x, visible_bounds.size.y)
	if visible_diameter <= 0.0:
		return stage2_truck_wheel_scale
	return (222.0 * 0.97 * 0.95 * 1.02 * 0.97) / visible_diameter


func _stage2_lock_truck_wheel_visuals() -> void:
	# Build 2085 keeps the circular wheel.png visible in every chassis pose.
	# Directional wheel images are static perspective references; the calibrated
	# axle pivots provide swerve-specific positioning without swapping wheel art.
	var wheel_texture: Texture2D = STAGE2_TRUCK_WHEEL_TEXTURE
	var visible_bounds := _stage2_texture_visible_bounds(wheel_texture)
	var wheel_scale := _stage2_wheel_scale_for_texture(wheel_texture)
	# The authored angled wheels have asymmetric transparent padding. Center
	# their visible alpha bounds on each axle pivot before applying the scale.
	var alpha_center_offset := -visible_bounds.get_center()
	for wheel in [stage2_truck_front_wheel, stage2_truck_rear_wheel]:
		if not is_instance_valid(wheel):
			continue
		wheel.texture = wheel_texture
		wheel.visible = true
		wheel.position = Vector2.ZERO
		wheel.offset = alpha_center_offset
		wheel.scale = Vector2.ONE * wheel_scale
		# Rotation is independent of chassis pose, so both tires keep rolling
		# through drive, swerve-up, and swerve-down without a second transform.
		wheel.rotation = stage2_truck_front_wheel_spin if wheel == stage2_truck_front_wheel else stage2_truck_rear_wheel_spin
		wheel.z_index = 1
		wheel.z_as_relative = true
		wheel.modulate = Color.WHITE
		wheel.self_modulate = Color.WHITE

func _stage2_update_truck_visual(delta: float) -> void:
	if not is_instance_valid(stage2_truck_art):
		return
	# Depth sorting follows the truck's live wheel-contact line as it changes lanes.
	# Keep chassis/wheel child z_index values and relative layering untouched.
	stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)
	var frame_count := 1
	var frame_duration := 999999.0
	stage2_truck_animation_elapsed += maxf(delta, 0.0)
	while stage2_truck_animation_elapsed >= frame_duration:
		stage2_truck_animation_elapsed -= frame_duration
		if stage2_truck_animation_name == "drive":
			stage2_truck_animation_frame = (stage2_truck_animation_frame + 1) % frame_count
		else:
			stage2_truck_animation_frame = mini(stage2_truck_animation_frame + 1, frame_count - 1)
			if stage2_truck_animation_frame == frame_count - 1 and not stage2_drive_lane_shift_active and not stage2_truck_lane_bump_active:
				_stage2_set_truck_animation("drive")
				break
	_stage2_apply_truck_animation_frame()
	# Directional chassis and wheel artwork supplies the lane-change perspective.
	# Keep the straight-driving pose free of added lean or suspension.
	stage2_truck_art.rotation = 0.0
	var frame_offsets: Array = stage2_truck_frame_vertical_offsets.get(stage2_truck_animation_name, [])
	var frame_offset_y := float(frame_offsets[clampi(stage2_truck_animation_frame, 0, frame_offsets.size() - 1)]) if not frame_offsets.is_empty() else 0.0
	stage2_truck_art.offset = Vector2(0.0, frame_offset_y)
	# Advance the active wheel artwork in every pose. Each directional image
	# has its own normalized scale, so calculate rolling radius from that wheel's
	# current texture rather than from the straight-driving wheel asset.
	var road_speed := absf(_get_stage2_drive_speed_for_frame(delta))
	var local_road_speed := road_speed / maxf(stage2_truck_drive_scale, 0.001)
	var wheel_bounds := _stage2_texture_visible_bounds(STAGE2_TRUCK_WHEEL_TEXTURE)
	if is_instance_valid(stage2_truck_front_wheel):
		var front_radius := maxf(maxf(wheel_bounds.size.x, wheel_bounds.size.y) * stage2_truck_front_wheel.scale.x * 0.5, 1.0)
		stage2_truck_front_wheel_spin = fposmod(stage2_truck_front_wheel_spin + (local_road_speed * delta) / front_radius, TAU)
		stage2_truck_front_wheel.rotation = stage2_truck_front_wheel_spin
	if is_instance_valid(stage2_truck_rear_wheel):
		var rear_radius := maxf(maxf(wheel_bounds.size.x, wheel_bounds.size.y) * stage2_truck_rear_wheel.scale.x * 0.5, 1.0)
		stage2_truck_rear_wheel_spin = fposmod(stage2_truck_rear_wheel_spin + (local_road_speed * delta) / rear_radius, TAU)
		stage2_truck_rear_wheel.rotation = stage2_truck_rear_wheel_spin
	stage2_truck_wheel_spin = stage2_truck_rear_wheel_spin


func _set_stage2_truck_steering_animation(up: float, down: float) -> void:
	if up > 0.01 and down <= 0.01:
		_stage2_set_truck_animation("swerve_up")
	elif down > 0.01 and up <= 0.01:
		_stage2_set_truck_animation("swerve_down")


func _on_stage2_truck_animation_finished() -> void:
	if not stage2_drive_lane_shift_active:
		_stage2_set_truck_animation("drive")


func _complete_stage2_truck_lane_shift() -> void:
	stage2_drive_lane = stage2_drive_lane_target
	stage2_drive_lane_shift_active = false
	stage2_drive_lane_shift_elapsed = 0.0
	if stage2_truck_collision_recoil_active:
		stage2_truck_collision_recoil_active = false
		stage2_truck_lane_index = _stage2_lane_index_for_offset(stage2_drive_lane)
		stage2_last_safe_truck_lane_index = stage2_truck_lane_index
	# Restore the straight-driving chassis pose before the final RAM contact
	# check. The police car eases into its measured bumper gap while the truck
	# is swerving, so the valid hit can occur on the lane-shift completion frame.
	_on_stage2_truck_animation_finished()
	_stage2_on_lane_shift_complete()


func _add_stage2_drive_touch_button(caption: String, at: Vector2, action: String, dimensions: Vector2 = Vector2(58, 58), font_size: int = 22) -> void:
	# Reuse Stage One's rounded slate button, pale border, warm pressed state,
	# font colours and shadow. Only the Stage 2 button positions/actions differ.
	var button := Button.new()
	button.text = caption
	if action == "ram_up" or action == "ram_down":
		button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	else:
		button.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
	# Apply the explicit hitbox after the anchor preset. The preset can
	# recalculate a Button's size from its font minimum (70px for the 22px
	# lane-arrow labels), overriding the requested 58px touch height.
	button.size = dimensions
	button.position = at
	button.focus_mode = Control.FOCUS_NONE
	button.mouse_filter = Control.MOUSE_FILTER_STOP
	button.keep_pressed_outside = true
	button.add_theme_font_size_override("font_size", font_size)
	button.add_theme_color_override("font_color", Color("#fff8e9"))
	button.add_theme_color_override("font_hover_color", Color.WHITE)
	button.add_theme_color_override("font_pressed_color", Color("#f5d28a"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.12, 0.18, 0.23, 0.78)
	normal.border_color = Color(0.78, 0.82, 0.84, 0.72)
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(34)
	normal.shadow_color = Color(0, 0, 0, 0.3)
	normal.shadow_size = 4
	normal.content_margin_left = 4
	normal.content_margin_right = 4
	button.add_theme_stylebox_override("normal", normal)
	var hover: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color(0.2, 0.29, 0.35, 0.88)
	button.add_theme_stylebox_override("hover", hover)
	var pressed: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color(0.42, 0.29, 0.16, 0.94)
	pressed.border_color = Color("#f0c879")
	button.add_theme_stylebox_override("pressed", pressed)
	button.button_down.connect(_on_stage2_drive_button_down.bind(action))
	direction_touch_buttons[action] = button
	stage2_drive_hud.add_child(button)


func _on_stage2_drive_button_down(action: String) -> void:
	_request_stage2_truck_lane_shift(action)


func _get_stage2_drive_speed_for_frame(_delta: float) -> float:
	return stage2_drive_speed


func _finish_stage2_driving_sequence() -> void:
	if not stage2_driving_active:
		return
	if stage2_current_mission == 2 and not stage2_south_pelham_segment_active:
		# End the Woodlawn portion without destroying the shared truck, HUD,
		# menu, or driving layers; the South Pelham segment reuses them.
		_clear_stage2_drive_clowns()
		_clear_stage2_police_encounter(true)
		stage2_driving_active = false
		game_started = false
		_clear_touch_directions()
		direction_touch_buttons.clear()
		if is_instance_valid(stage2_drive_hud):
			stage2_drive_hud.visible = false
		if is_instance_valid(stage2_truck_layer):
			stage2_truck_layer.visible = false
		if is_instance_valid(stage2_menu_layer):
			stage2_menu_layer.visible = false
		if is_instance_valid(stage2_drive_clown_layer):
			stage2_drive_clown_layer.visible = false
		_show_stage_two_south_pelham_briefing()
		return
	_clear_stage2_drive_clowns()
	_clear_stage2_police_encounter(true)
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
	stage2_truck_art = null
	if is_instance_valid(stage2_menu_layer):
		stage2_menu_layer.queue_free()
	stage2_menu_layer = null
	if is_instance_valid(stage2_drive_clown_layer):
		stage2_drive_clown_layer.queue_free()
	stage2_drive_clown_layer = null
	# Mission completion frees the live scene just like a menu exit. Invalidate
	# readiness so replaying the map checkpoint cannot reuse stale state.
	stage2_mission_two_preload_started = false
	stage2_mission_two_lightweight_ready = false
	stage2_mission_two_preload_ready = false
	stage2_mission_two_preload_failed = false
	stage2_mission_two_briefing_transition_started = false
	# Mission Three owns a separate final cinematic and completion callback.
	# Do not enter or alter Mission One's existing Street 3 video path below.
	if stage2_current_mission == 3 and stage2_south_pelham_segment_active:
		_clear_stage2_drive_clowns()
		_clear_stage2_police_encounter(true)
		stage2_driving_active = false
		game_started = false
		_clear_touch_directions()
		direction_touch_buttons.clear()
		if is_instance_valid(stage2_drive_hud):
			stage2_drive_hud.visible = false
		if is_instance_valid(stage2_truck_layer):
			stage2_truck_layer.visible = false
		if is_instance_valid(stage2_menu_layer):
			stage2_menu_layer.visible = false
		if is_instance_valid(stage2_drive_clown_layer):
			stage2_drive_clown_layer.visible = false
		if is_instance_valid(stage2_mission_two_music_player):
			stage2_mission_two_music_player.stop()
			stage2_mission_two_music_player.queue_free()
			stage2_mission_two_music_player = null
		active_stage_id = "stage_two"
		await _play_stage2_mission3_final_cinematic()
		return
	# Mission One ends at Golden Variety. Preserve its measured final-bell/video
	# timing, then continue directly into the supplied parking-lot scene.
	await _play_stage2_street3_cinematic()


func _start_stage2_south_pelham_preload() -> void:
	if stage2_south_pelham_preload_started:
		return
	stage2_south_pelham_preload_started = true
	stage2_south_pelham_preload_ready = false
	stage2_south_pelham_preload_failed = false
	stage2_current_mission = 3
	var resource_paths: Array[String] = [
		"res://images/South Pelham brief.png", "res://images/South Pelham.png",
		"res://videos/stage2_mission3_final_cinematic.ogv",
		"res://images/03 - Rob Zombie - Dragula.mp3",
		"res://images/Truck chassis.png", "res://images/wheel.png",
		"res://images/Tire Screech.mp3",
		"res://images/universfield-character-fall-impact-352287.mp3",
		"res://images/universfield-slime-impact-352473.mp3",
		"res://images/universfield-wet-squelch-impact-352302.mp3",
		"res://images/clown_1_new.png", "res://images/sprites/clown_enemy/clown_walk_14.png",
		"res://scripts/environmental_atmosphere.gd",
		"res://scripts/stage2_visual_effects.gd"
	]
	print("[STAGE 2 PIPELINE 3] RESOURCE_BATCH_BEGIN count=", resource_paths.size())
	var resources_ready := await _await_stage2_resource_paths(resource_paths, "Stage 2 Pipeline 3")
	if not resources_ready:
		stage2_south_pelham_preload_failed = true
		return
	STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE = load("res://images/South Pelham brief.png") as Texture2D
	STAGE2_SOUTH_PELHAM_DRIVING_IMAGE = load("res://images/South Pelham.png") as Texture2D
	STAGE2_MISSION3_FINAL_CINEMATIC = load("res://videos/stage2_mission3_final_cinematic.ogv") as VideoStream
	STAGE2_MISSION_TWO_MUSIC = load("res://images/03 - Rob Zombie - Dragula.mp3") as AudioStream
	STAGE2_TRUCK_CHASSIS_TEXTURE = load("res://images/Truck chassis.png") as Texture2D
	STAGE2_TRUCK_WHEEL_TEXTURE = load("res://images/wheel.png") as Texture2D
	STAGE2_TIRE_SCREECH_SOUND = load("res://images/Tire Screech.mp3") as AudioStream
	STAGE2_CLOWN_IMPACT_SOUNDS = [
		load("res://images/universfield-character-fall-impact-352287.mp3") as AudioStream,
		load("res://images/universfield-slime-impact-352473.mp3") as AudioStream,
		load("res://images/universfield-wet-squelch-impact-352302.mp3") as AudioStream
	]
	if STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE == null or STAGE2_SOUTH_PELHAM_DRIVING_IMAGE == null or STAGE2_MISSION3_FINAL_CINEMATIC == null or STAGE2_MISSION_TWO_MUSIC == null or STAGE2_TRUCK_CHASSIS_TEXTURE == null or STAGE2_TRUCK_WHEEL_TEXTURE == null or STAGE2_TIRE_SCREECH_SOUND == null or STAGE2_CLOWN_IMPACT_SOUNDS.size() != 3:
		stage2_south_pelham_preload_failed = true
		push_error("Stage 2 Pipeline 3 could not bind every South Pelham driving resource.")
		return
	stage2_blended_panorama = STAGE2_SOUTH_PELHAM_DRIVING_IMAGE
	stage2_mission_two_panorama = STAGE2_SOUTH_PELHAM_DRIVING_IMAGE
	_clear_stage2_police_encounter(true)
	stage2_drive_scroll = 0.0
	stage2_drive_scroll_delta = 0.0
	stage2_drive_lane = 0.0
	stage2_drive_lane_target = 0.0
	stage2_truck_lane_index = 1
	if not is_instance_valid(stage2_drive_hud) or not is_instance_valid(stage2_menu_layer):
		_prepare_stage2_driving_scene(false, false)
	if not is_instance_valid(stage2_truck_root):
		_prepare_stage2_driving_truck()
	_clear_stage2_drive_clowns()
	_create_stage2_drive_clowns()
	_setup_stage2_driving_atmosphere()
	if is_instance_valid(stage2_visual_effects):
		await stage2_visual_effects.call("prewarm_rendering")
	if is_instance_valid(horror_atmosphere):
		horror_atmosphere.visible = false
	if is_instance_valid(stage2_drive_hud):
		stage2_drive_hud.visible = false
	if is_instance_valid(stage2_truck_layer):
		stage2_truck_layer.visible = false
	if is_instance_valid(stage2_drive_clown_layer):
		stage2_drive_clown_layer.visible = false
	if is_instance_valid(stage2_menu_layer):
		stage2_menu_layer.visible = false
	stage2_south_pelham_preload_ready = stage2_blended_panorama == STAGE2_SOUTH_PELHAM_DRIVING_IMAGE and is_instance_valid(stage2_drive_hud) and is_instance_valid(stage2_truck_root) and is_instance_valid(stage2_truck_art) and is_instance_valid(stage2_menu_layer) and is_instance_valid(stage2_drive_clown_layer) and is_instance_valid(horror_atmosphere) and not is_instance_valid(stage2_police_layer) and stage2_drive_clowns.size() >= 12
	stage2_south_pelham_preload_failed = not stage2_south_pelham_preload_ready
	print("[STAGE 2 PIPELINE 3] ", "READY" if stage2_south_pelham_preload_ready else "FAILED", " clowns=", stage2_drive_clowns.size())


func _show_stage_two_south_pelham_briefing() -> void:
	if STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE == null:
		STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE = load("res://images/South Pelham brief.png") as Texture2D
	if STAGE2_MISSION_TWO_MUSIC == null:
		STAGE2_MISSION_TWO_MUSIC = load("res://images/03 - Rob Zombie - Dragula.mp3") as AudioStream
	if STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE == null or STAGE2_MISSION_TWO_MUSIC == null:
		push_error("South Pelham briefing image or music could not be loaded.")
		return
	stage2_current_mission = 3
	stage2_south_pelham_preload_started = false
	stage2_south_pelham_preload_ready = false
	stage2_south_pelham_preload_failed = false
	if is_instance_valid(map_layer):
		map_layer.queue_free()
		map_layer = null
	if music_player != null:
		music_player.stop()
	if not is_instance_valid(stage2_mission_two_music_player) or not stage2_mission_two_music_player.playing:
		_start_stage2_mission_two_music()
	if is_instance_valid(splash_layer):
		splash_layer.queue_free()
	splash_layer = CanvasLayer.new()
	splash_layer.name = "StageTwoSouthPelhamBriefing"
	splash_layer.layer = 40
	add_child(splash_layer)
	var art := TextureRect.new()
	art.name = "StageTwoSouthPelhamBriefingArtwork"
	art.texture = STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	art.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material(true, 1.0, false, false)
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	splash_layer.add_child(art)
	_create_road_transition_briefing_panel(splash_layer, "South Pelham Road", "Final stretch. Make your way down South Pelham and link up with Al at Toke Cannabis.")
	var fade := ColorRect.new()
	fade.name = "StageTwoSouthPelhamBriefingFade"
	fade.color = Color.BLACK
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	splash_layer.add_child(fade)
	active_slot_unlocked_stage2_mission_three = true
	active_slot_progress_label = "Stage 2 — Mission 3: South Pelham — Make your way to Toke Cannabis"
	_save_slot_progress()
	var reveal := create_tween()
	reveal.tween_property(fade, "color:a", 0.0, 0.55)
	await reveal.finished
	# Pipeline Three starts once the South Pelham briefing is visible.
	_start_stage2_south_pelham_preload()
	# The Mission Three briefing gets its own visible loading segment while
	# Pipeline Three prepares the South Pelham drive.
	await _run_stage_one_briefing_loading_timer(splash_layer, BRIEFING_DISPLAY_SECONDS)
	var pipeline_wait_frames := 0
	while not stage2_south_pelham_preload_ready and not stage2_south_pelham_preload_failed and pipeline_wait_frames < 1200:
		await get_tree().process_frame
		pipeline_wait_frames += 1
	if not stage2_south_pelham_preload_ready:
		push_error("Stage 2 Pipeline 3 failed or exceeded its readiness budget; keeping the briefing visible.")
		return
	if not is_instance_valid(splash_layer) or splash_layer.name != "StageTwoSouthPelhamBriefing":
		return
	var cover := create_tween()
	cover.tween_property(fade, "color:a", 1.0, 0.45)
	await cover.finished
	if is_instance_valid(splash_layer):
		splash_layer.queue_free()
	splash_layer = null
	_begin_stage2_south_pelham_driving()


func _begin_stage2_south_pelham_driving() -> void:
	if stage2_south_pelham_segment_active or not stage2_south_pelham_preload_ready or not is_instance_valid(stage2_truck_root):
		return
	stage2_south_pelham_segment_active = true
	stage2_current_mission = 3
	stage2_blended_panorama = STAGE2_SOUTH_PELHAM_DRIVING_IMAGE
	stage2_mission_two_panorama = STAGE2_SOUTH_PELHAM_DRIVING_IMAGE
	stage2_drive_scroll = 0.0
	stage2_drive_scroll_delta = 0.0
	stage2_drive_exit_started = false
	stage2_drive_lane = 0.0
	stage2_drive_lane_target = 0.0
	stage2_drive_lane_shift_start = 0.0
	stage2_drive_lane_shift_elapsed = 0.0
	stage2_drive_lane_shift_active = false
	stage2_drive_up_was_held = false
	stage2_drive_down_was_held = false
	stage2_truck_lane_index = 1
	stage2_truck_root.position.x = get_viewport_rect().size.x * 0.24
	stage2_truck_root.position.y = _stage2_ground_contact_y(stage2_truck_lane_index, stage2_drive_lane) - STAGE2_TRUCK_WHEEL_CONTACT_Y
	stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)
	if is_instance_valid(horror_atmosphere):
		horror_atmosphere.visible = true
	if is_instance_valid(stage2_drive_clown_layer):
		stage2_drive_clown_layer.visible = true
	stage2_driving_active = true
	game_started = true
	_clear_touch_directions()
	if is_instance_valid(stage2_drive_hud):
		stage2_drive_hud.visible = true
	if is_instance_valid(stage2_truck_layer):
		stage2_truck_layer.visible = true
	if is_instance_valid(stage2_menu_layer):
		stage2_menu_layer.visible = true
	# Keep the existing Dragula player and playback position untouched.


func _play_stage2_street3_cinematic() -> void:
	# Duck the continuous driving soundtrack as the cinematic begins.
	# Its stop timer is started from video.play() below, not from road driving.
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
	stage2_street3_cinematic_finished = false

	var fade := ColorRect.new()
	fade.name = "StageTwoStreetThreeVideoFade"
	fade.color = Color.BLACK
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage2_street3_cinematic_layer.add_child(fade)

	# Pipeline Two is deliberately deferred until the Mission Two briefing.
	# This cinematic only plays the transition and synchronized sound cues.
	stage2_mission_two_preload_started = false
	stage2_mission_two_lightweight_ready = false
	stage2_mission_two_preload_ready = false
	stage2_mission_two_preload_failed = false
	video.play()
	# Start the Mission One music cutoff from the actual cinematic playback start.
	stage2_driving_music_elapsed = 0.0
	stage2_driving_music_cinematic_timer_active = stage2_driving_music_active
	# Sound cues are clocked from the video stream position and use independent
	# players, so neither cue pauses, replaces, nor alters the cinematic audio.
	_run_stage2_street3_cinematic_sound_cues(video)
	# Wait for the decoder to expose the source texture, then scale it to cover
	# the full viewport while preserving its original aspect ratio.
	for frame_wait in range(30):
		await get_tree().process_frame
		var source_texture: Texture2D = video.get_video_texture()
		if source_texture != null:
			var source_size := source_texture.get_size()
			if source_size.x > 0.0 and source_size.y > 0.0:
				var viewport_size := get_viewport_rect().size
				var cover_scale := maxf(viewport_size.x / source_size.x, viewport_size.y / source_size.y)
				video.size = source_size * cover_scale
				video.position = (viewport_size - video.size) * 0.5
				break

	var fade_tween := create_tween()
	fade_tween.tween_property(fade, "color:a", 0.0, 1.0)
	await fade_tween.finished
	if is_instance_valid(fade):
		fade.queue_free()

func _play_stage2_mission3_final_cinematic() -> void:
	# Mirror the proven Mission One VideoStreamPlayer setup, while owning a
	# separate stream, layer and completion callback. Mission One's video and
	# its Golden Variety timing/audio cues are not modified by this function.
	if is_instance_valid(stage2_mission3_final_cinematic_layer):
		stage2_mission3_final_cinematic_layer.queue_free()
	stage2_mission3_final_cinematic_layer = CanvasLayer.new()
	stage2_mission3_final_cinematic_layer.name = "StageTwoMissionThreeFinalCinematic"
	stage2_mission3_final_cinematic_layer.layer = 50
	add_child(stage2_mission3_final_cinematic_layer)

	var video := VideoStreamPlayer.new()
	video.name = "StageTwoMissionThreeFinalVideo"
	video.stream = STAGE2_MISSION3_FINAL_CINEMATIC
	video.expand = true
	video.set_anchors_and_offsets_preset(Control.PRESET_TOP_LEFT)
	video.mouse_filter = Control.MOUSE_FILTER_IGNORE
	video.finished.connect(_on_stage2_mission3_final_cinematic_finished)
	stage2_mission3_final_cinematic_layer.add_child(video)

	var fade := ColorRect.new()
	fade.name = "StageTwoMissionThreeFinalVideoFade"
	fade.color = Color.BLACK
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage2_mission3_final_cinematic_layer.add_child(fade)

	video.play()
	for frame_wait in range(30):
		await get_tree().process_frame
		var source_texture: Texture2D = video.get_video_texture()
		if source_texture != null:
			var source_size := source_texture.get_size()
			if source_size.x > 0.0 and source_size.y > 0.0:
				var viewport_size := get_viewport_rect().size
				var cover_scale := maxf(viewport_size.x / source_size.x, viewport_size.y / source_size.y)
				# Uniformly enlarge the Mission Three image to crop the embedded
				# top and bottom black bands without distorting its proportions.
				video.size = source_size * cover_scale * 1.12
				video.position = (viewport_size - video.size) * 0.5
				break

	var fade_tween := create_tween()
	fade_tween.tween_property(fade, "color:a", 0.0, 1.0)
	await fade_tween.finished
	if is_instance_valid(fade):
		fade.queue_free()

	# Clearly visible alternating emergency-light spill around the frame.
	# Keep the strongest color at the edges and taper it smoothly inward so the
	# cinematic remains readable while the red/blue flashes are unmistakable.
	var police_border_glow := ColorRect.new()
	police_border_glow.name = "MissionThreePoliceLightPerimeter"
	police_border_glow.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	police_border_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var police_border_shader := Shader.new()
	police_border_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
	float t = mod(TIME, 1.12);
	float red_burst = max(step(0.02, t) * (1.0 - smoothstep(0.12, 0.22, t)),
		step(0.27, t) * (1.0 - smoothstep(0.37, 0.47, t)));
	float blue_time = mod(t + 0.34, 1.12);
	float blue_burst = max(step(0.02, blue_time) * (1.0 - smoothstep(0.12, 0.22, blue_time)),
		step(0.27, blue_time) * (1.0 - smoothstep(0.37, 0.47, blue_time)));
	float edge_x = min(UV.x, 1.0 - UV.x);
	float edge_y = min(UV.y, 1.0 - UV.y);
	float side_glow = exp(-edge_x * 15.0) * 0.95;
	float top_bottom_glow = exp(-edge_y * 19.0) * 0.52;
	float left_weight = 1.0 - smoothstep(0.10, 0.48, UV.x);
	float right_weight = smoothstep(0.52, 0.90, UV.x);
	float red_edge = side_glow * (0.68 + 0.32 * left_weight) + top_bottom_glow * left_weight;
	float blue_edge = side_glow * (0.68 + 0.32 * right_weight) + top_bottom_glow * right_weight;
	float red = red_burst * red_edge * 0.42;
	float blue = blue_burst * blue_edge * 0.46;
	float center_falloff = smoothstep(0.0, 0.58, min(edge_x, edge_y));
	vec3 glow = vec3(red * (1.0 - center_falloff * 0.88), 0.0, blue * (1.0 - center_falloff * 0.88));
	COLOR = vec4(glow, 1.0);
}
"""
	var police_border_material := ShaderMaterial.new()
	police_border_material.shader = police_border_shader
	police_border_glow.material = police_border_material
	stage2_mission3_final_cinematic_layer.add_child(police_border_glow)


func _on_stage2_mission3_final_cinematic_finished() -> void:
	# The finished signal fires after the complete stream and embedded audio.
	if is_instance_valid(stage2_mission3_final_cinematic_layer):
		stage2_mission3_final_cinematic_layer.queue_free()
	stage2_mission3_final_cinematic_layer = null
	stage2_south_pelham_segment_active = false
	stage2_drive_exit_started = false
	stage_clear_stage_number = 2
	stage_clear_reward_claimed = false
	stage_clear_tally_finished = false
	stage_clear_sequence_complete = false
	stage_clear_skip_tally = false
	game_started = true
	active_stage_id = "stage_two"
	_show_stage_one_clear_screen()


func _play_stage2_street3_cinematic_cue(stream: AudioStream, cue_tag: String) -> AudioStreamPlayer:
	var cue_player := AudioStreamPlayer.new()
	cue_player.stream = stream
	cue_player.name = "StageTwoStreetThreeCinematicCue"
	add_child(cue_player)
	print("[STREET3 AUDIO] PLAY tag=", cue_tag, " stream=", stream.resource_path)
	cue_player.finished.connect(_on_stage2_street3_cinematic_cue_finished.bind(cue_player, cue_tag))
	cue_player.play()
	return cue_player


func _play_stage2_truck_start_with_lets_roll() -> void:
	# The engine-start bed and Gil's "Let's Roll" line begin together with the headlights.
	# Keep the engine audio under the complete spoken line, then let it trail by two
	# seconds before cutting it so the pull-out screech has a clean audio handoff.
	var truck_player := AudioStreamPlayer.new()
	truck_player.name = "StageTwoGoldenVarietyTruckStartAudio"
	truck_player.stream = STAGE2_GOLDEN_VARIETY_TRUCK_START_AUDIO
	truck_player.process_mode = Node.PROCESS_MODE_ALWAYS
	stage2_mission_two_sequence_audio_player = truck_player
	add_child(truck_player)

	var roll_player := AudioStreamPlayer.new()
	roll_player.name = "StageTwoGoldenVarietyLetsRollAudio"
	roll_player.stream = STAGE2_GOLDEN_VARIETY_LETS_ROLL_AUDIO
	roll_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(roll_player)

	truck_player.play()
	roll_player.play()
	await roll_player.finished
	await get_tree().create_timer(STAGE2_GOLDEN_VARIETY_TRUCK_START_TAIL_SECONDS).timeout

	if is_instance_valid(truck_player):
		truck_player.stop()
		truck_player.queue_free()
	if is_instance_valid(roll_player):
		roll_player.queue_free()
	if stage2_mission_two_sequence_audio_player == truck_player:
		stage2_mission_two_sequence_audio_player = null


func _play_stage2_door_close_transition(art: TextureRect, effects: Control) -> void:
	# Show the closed-door artwork at the close transient, before the combined
	# open/close sound file reaches its trailing silence/end padding.
	var audio_player := AudioStreamPlayer.new()
	audio_player.name = "StageTwoGoldenVarietyDoorAudio"
	audio_player.stream = STAGE2_GOLDEN_VARIETY_DOOR_AUDIO
	audio_player.process_mode = Node.PROCESS_MODE_ALWAYS
	stage2_mission_two_sequence_audio_player = audio_player
	add_child(audio_player)
	audio_player.play()

	var cue_time := maxf(0.0, STAGE2_GOLDEN_VARIETY_DOOR_AUDIO.get_length() - STAGE2_GOLDEN_VARIETY_DOOR_CLOSE_LEAD_SECONDS)
	if cue_time > 0.0:
		await get_tree().create_timer(cue_time).timeout
	if not _set_stage2_golden_variety_scene(art, effects, 2):
		audio_player.stop()
		audio_player.queue_free()
		stage2_mission_two_sequence_audio_player = null
		return

	await audio_player.finished
	if is_instance_valid(audio_player):
		audio_player.queue_free()
	if stage2_mission_two_sequence_audio_player == audio_player:
		stage2_mission_two_sequence_audio_player = null


func _play_stage2_golden_variety_scene_with_audio(art: TextureRect, effects: Control, scene_index: int, stream: AudioStream) -> bool:
	# Prepare the sound player first, then switch the artwork and start the cue
	# in the same frame so the tire screech begins with the spinning-wheel image.
	var audio_player := AudioStreamPlayer.new()
	audio_player.name = "StageTwoGoldenVarietyPullOutAudio"
	audio_player.stream = stream
	audio_player.process_mode = Node.PROCESS_MODE_ALWAYS
	stage2_mission_two_sequence_audio_player = audio_player
	add_child(audio_player)
	if not _set_stage2_golden_variety_scene(art, effects, scene_index):
		audio_player.queue_free()
		stage2_mission_two_sequence_audio_player = null
		return false
	audio_player.play()
	await audio_player.finished
	if is_instance_valid(audio_player):
		audio_player.queue_free()
	if stage2_mission_two_sequence_audio_player == audio_player:
		stage2_mission_two_sequence_audio_player = null
	return true


func _on_stage2_street3_cinematic_cue_finished(cue_player: AudioStreamPlayer, cue_tag: String) -> void:
	print("[STREET3 AUDIO] FINISHED tag=", cue_tag, " valid=", is_instance_valid(cue_player))
	if cue_player == stage2_street3_final_bell_player:
		stage2_street3_final_bell_player = null
	if is_instance_valid(cue_player):
		cue_player.queue_free()


func _run_stage2_street3_cinematic_sound_cues(video: VideoStreamPlayer) -> void:
	var first_bell_played := false
	var cash_register_played := false
	var final_bell_played := false
	var cinematic_duration := STAGE2_STREET3_CINEMATIC_DURATION
	var final_bell_duration := maxf(0.01, STAGE2_GOLDEN_VARIETY_BELL.get_length())
	var final_bell_start_time := maxf(0.0, cinematic_duration - final_bell_duration)

	print("[STREET3_MONITOR_STARTED] video_stream=", video.stream.resource_path, " measured_duration=", cinematic_duration, " first_bell_time=", STAGE2_GOLDEN_VARIETY_FIRST_BELL_TIME, " cash_register_time=", STAGE2_CASH_REGISTER_TIME, " final_bell_start=", final_bell_start_time)

	# Cue times are the measured start of each visual crossfade in the source video.
	# Wait for actual video playback so delayed startup cannot shift the cue schedule.
	while is_instance_valid(video) and not stage2_street3_cinematic_finished:
		if video.is_playing():
			var video_time := video.get_stream_position()
			if not first_bell_played and video_time >= STAGE2_GOLDEN_VARIETY_FIRST_BELL_TIME:
				first_bell_played = true
				print("[STREET3 AUDIO] Golden Variety entrance transition at ", video_time)
				_play_stage2_street3_cinematic_cue(STAGE2_GOLDEN_VARIETY_BELL, "golden-variety-entry-bell")
			if not cash_register_played and video_time >= STAGE2_CASH_REGISTER_TIME:
				cash_register_played = true
				print("[STREET3 AUDIO] Counter-perspective transition at ", video_time)
				_play_stage2_street3_cinematic_cue(STAGE2_CASH_REGISTER_SOUND, "golden-variety-register-perspective")
			if not final_bell_played and video_time >= final_bell_start_time:
				final_bell_played = true
				print("[STREET3 AUDIO] Final bell threshold at ", video_time)
				stage2_street3_final_bell_player = _play_stage2_street3_cinematic_cue(STAGE2_GOLDEN_VARIETY_BELL, "scheduled-final-bell")
				# Preserve the existing end fade: it spans the final bell's full duration.
				var fade := ColorRect.new()
				fade.name = "StageTwoStreetThreeVideoEndFade"
				fade.color = Color(0, 0, 0, 0)
				fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
				fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
				if is_instance_valid(stage2_street3_cinematic_layer):
					stage2_street3_cinematic_layer.add_child(fade)
					var tween := create_tween()
					tween.tween_property(fade, "color:a", 1.0, final_bell_duration)
		await get_tree().process_frame


func _on_stage2_street3_cinematic_finished() -> void:
	stage2_street3_cinematic_finished = true
	print("[STREET3 AUDIO] CINEMATIC_FINISHED video_layer_valid=", is_instance_valid(stage2_street3_cinematic_layer))
	# Keep the final black video fade in place until the final bell has actually
	# finished; removing the video layer earlier could expose the title backdrop.
	_run_stage2_golden_variety_exit_sequence()


func _play_stage2_sequence_audio_and_wait(stream: AudioStream) -> void:
	if is_instance_valid(stage2_mission_two_sequence_audio_player):
		stage2_mission_two_sequence_audio_player.stop()
		stage2_mission_two_sequence_audio_player.queue_free()
	stage2_mission_two_sequence_audio_player = null
	var audio_player := AudioStreamPlayer.new()
	audio_player.name = "StageTwoGoldenVarietySequenceAudio"
	audio_player.stream = stream
	audio_player.process_mode = Node.PROCESS_MODE_ALWAYS
	stage2_mission_two_sequence_audio_player = audio_player
	add_child(audio_player)
	audio_player.play()
	await audio_player.finished
	if is_instance_valid(audio_player):
		audio_player.queue_free()
	if stage2_mission_two_sequence_audio_player == audio_player:
		stage2_mission_two_sequence_audio_player = null


func _start_stage2_mission_two_preload() -> void:
	if stage2_mission_two_preload_started:
		return
	stage2_mission_two_preload_started = true
	stage2_mission_two_lightweight_ready = false
	stage2_mission_two_preload_ready = false
	stage2_mission_two_preload_failed = false
	stage2_current_mission = 2
	var resource_paths: Array[String] = [
		"res://images/mission 2 brief.jpg", "res://images/03 - Rob Zombie - Dragula.mp3",
		"res://images/Woodlawn 1.jpg", "res://images/Woodlawn 2.jpg",
		"res://images/Woodlawn 3.jpg", "res://images/Woodlawn 4.jpg",
		"res://images/Woodlawn 5.jpg", "res://images/South Pelham brief.png",
		"res://images/Truck chassis.png", "res://images/Chassis up.png",
		"res://images/Chassis down.png", "res://images/wheel.png",
		"res://images/Wheel up.png", "res://images/Wheel down.png",
		"res://images/Pig 1.png", "res://images/Pig 2.png", "res://images/Pig 3.png",
		"res://images/Clown chassis.png", "res://images/Clown chassis up.png", "res://images/Clown chassis down.png",
		"res://images/Clown chassis.png", "res://images/Clown chassis up.png", "res://images/Clown chassis down.png",
		"res://images/car crash.mp3", "res://images/Tire Screech.mp3", "res://images/car collision.mp3",
		"res://images/universfield-character-fall-impact-352287.mp3",
		"res://images/universfield-slime-impact-352473.mp3",
		"res://images/universfield-wet-squelch-impact-352302.mp3",
		"res://images/clown_1_new.png", "res://images/sprites/clown_enemy/clown_walk_14.png",
		"res://scripts/environmental_atmosphere.gd",
		"res://scripts/stage2_visual_effects.gd"
	]
	print("[STAGE 2 PIPELINE 2] RESOURCE_BATCH_BEGIN count=", resource_paths.size())
	var resources_ready := await _await_stage2_resource_paths(resource_paths, "Stage 2 Pipeline 2")
	if not resources_ready:
		stage2_mission_two_preload_failed = true
		return
	STAGE2_MISSION_TWO_BRIEFING_IMAGE = load("res://images/mission 2 brief.jpg") as Texture2D
	STAGE2_MISSION_TWO_MUSIC = load("res://images/03 - Rob Zombie - Dragula.mp3") as AudioStream
	STAGE2_MISSION_TWO_LEFT_IMAGE = load("res://images/Woodlawn 1.jpg") as Texture2D
	STAGE2_MISSION_TWO_RIGHT_IMAGE = load("res://images/Woodlawn 2.jpg") as Texture2D
	STAGE2_MISSION_TWO_WOODLAWN_3_IMAGE = load("res://images/Woodlawn 3.jpg") as Texture2D
	STAGE2_MISSION_TWO_WOODLAWN_4_IMAGE = load("res://images/Woodlawn 4.jpg") as Texture2D
	STAGE2_MISSION_TWO_WOODLAWN_5_IMAGE = load("res://images/Woodlawn 5.jpg") as Texture2D
	STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE = load("res://images/South Pelham brief.png") as Texture2D
	STAGE2_TRUCK_CHASSIS_TEXTURE = load("res://images/Truck chassis.png") as Texture2D
	STAGE2_TRUCK_CHASSIS_UP_TEXTURE = load("res://images/Chassis up.png") as Texture2D
	STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE = load("res://images/Chassis down.png") as Texture2D
	STAGE2_TRUCK_WHEEL_TEXTURE = load("res://images/wheel.png") as Texture2D
	STAGE2_TRUCK_WHEEL_UP_TEXTURE = load("res://images/Wheel up.png") as Texture2D
	STAGE2_TRUCK_WHEEL_DOWN_TEXTURE = load("res://images/Wheel down.png") as Texture2D
	STAGE2_POLICE_CAR_SPRITE_SHEET = load("res://images/Pig 1.png") as Texture2D
	STAGE2_POLICE_LANE_CHANGE_SPRITE_SHEET = load("res://images/Pig 3.png") as Texture2D
	STAGE2_POLICE_CHASSIS_TEXTURE = load("res://images/Clown chassis.png") as Texture2D
	STAGE2_POLICE_CHASSIS_UP_TEXTURE = load("res://images/Clown chassis up.png") as Texture2D
	STAGE2_POLICE_CHASSIS_DOWN_TEXTURE = load("res://images/Clown chassis down.png") as Texture2D
	STAGE2_POLICE_EXPLOSION_SPRITE_SHEET = load("res://images/Pig 2.png") as Texture2D
	STAGE2_POLICE_EXPLOSION_SOUND = load("res://images/car crash.mp3") as AudioStream
	STAGE2_TIRE_SCREECH_SOUND = load("res://images/Tire Screech.mp3") as AudioStream
	STAGE2_CAR_COLLISION_SOUND = load("res://images/car collision.mp3") as AudioStream
	STAGE2_CLOWN_IMPACT_SOUNDS = [
		load("res://images/universfield-character-fall-impact-352287.mp3") as AudioStream,
		load("res://images/universfield-slime-impact-352473.mp3") as AudioStream,
		load("res://images/universfield-wet-squelch-impact-352302.mp3") as AudioStream
	]
	if STAGE2_MISSION_TWO_BRIEFING_IMAGE == null or STAGE2_MISSION_TWO_MUSIC == null or STAGE2_MISSION_TWO_LEFT_IMAGE == null or STAGE2_MISSION_TWO_RIGHT_IMAGE == null or STAGE2_MISSION_TWO_WOODLAWN_3_IMAGE == null or STAGE2_MISSION_TWO_WOODLAWN_4_IMAGE == null or STAGE2_MISSION_TWO_WOODLAWN_5_IMAGE == null or STAGE2_SOUTH_PELHAM_BRIEFING_IMAGE == null or STAGE2_TRUCK_CHASSIS_TEXTURE == null or STAGE2_TRUCK_CHASSIS_UP_TEXTURE == null or STAGE2_TRUCK_CHASSIS_DOWN_TEXTURE == null or STAGE2_TRUCK_WHEEL_TEXTURE == null or STAGE2_TRUCK_WHEEL_UP_TEXTURE == null or STAGE2_TRUCK_WHEEL_DOWN_TEXTURE == null or STAGE2_POLICE_CAR_SPRITE_SHEET == null or STAGE2_POLICE_LANE_CHANGE_SPRITE_SHEET == null or STAGE2_POLICE_CHASSIS_TEXTURE == null or STAGE2_POLICE_CHASSIS_UP_TEXTURE == null or STAGE2_POLICE_CHASSIS_DOWN_TEXTURE == null or STAGE2_POLICE_EXPLOSION_SPRITE_SHEET == null or STAGE2_POLICE_EXPLOSION_SOUND == null or STAGE2_TIRE_SCREECH_SOUND == null or STAGE2_CAR_COLLISION_SOUND == null or STAGE2_CLOWN_IMPACT_SOUNDS.size() != 3:
		stage2_mission_two_preload_failed = true
		push_error("Stage 2 Pipeline 2 could not bind every Mission Two driving resource.")
		return
	await get_tree().process_frame
	if not is_inside_tree():
		stage2_mission_two_preload_failed = true
		return
	stage2_drive_scroll = 0.0
	stage2_drive_scroll_delta = 0.0
	stage2_drive_lane = 0.0
	stage2_drive_lane_target = 0.0
	stage2_truck_lane_index = 1
	stage2_mission_two_panorama = null
	stage2_blended_panorama = null
	_prepare_stage2_driving_scene(false, false)
	_prepare_stage2_driving_truck()
	_prepare_stage2_police_sprite_assets()
	_prewarm_stage2_enemy_sprites()
	await get_tree().process_frame
	var clown_warmup_visual := stage2_enemy_sprite_warmup_layer.get_node_or_null("Stage2ClownSpriteWarmup") as Sprite2D if is_instance_valid(stage2_enemy_sprite_warmup_layer) else null
	stage2_mission_two_lightweight_ready = is_instance_valid(stage2_drive_hud) and is_instance_valid(stage2_truck_layer) and is_instance_valid(stage2_truck_root) and is_instance_valid(stage2_truck_art) and is_instance_valid(stage2_menu_layer) and not stage2_police_sprite_frames_cache.is_empty() and is_instance_valid(clown_warmup_visual) and clown_warmup_visual.texture != null
	if not stage2_mission_two_lightweight_ready:
		stage2_mission_two_preload_failed = true
		push_error("Stage 2 Pipeline 2 lightweight assets failed to prepare.")
		return
	await _build_stage2_mission_two_panorama()
	if not is_inside_tree() or stage2_mission_two_panorama == null:
		stage2_mission_two_preload_failed = true
		push_error("Stage 2 Pipeline 2 could not build the complete Woodlawn panorama.")
		return
	stage2_blended_panorama = stage2_mission_two_panorama
	_create_stage2_drive_clowns()
	_setup_stage2_driving_atmosphere()
	if is_instance_valid(stage2_visual_effects):
		await stage2_visual_effects.call("prewarm_rendering")
	if is_instance_valid(horror_atmosphere):
		horror_atmosphere.visible = false
	if not _stage2_prewarm_vehicle_alpha_masks():
		stage2_mission_two_preload_failed = true
		push_error("Mission Two vehicle collision textures could not be prewarmed.")
		return
	_create_stage2_police_encounter()
	if is_instance_valid(stage2_police_layer):
		stage2_police_layer.visible = false
	if is_instance_valid(stage2_drive_hud):
		stage2_drive_hud.visible = false
	if is_instance_valid(stage2_truck_layer):
		stage2_truck_layer.visible = false
	if is_instance_valid(stage2_drive_clown_layer):
		stage2_drive_clown_layer.visible = false
	if is_instance_valid(stage2_menu_layer):
		stage2_menu_layer.visible = false
	# Build the broad-phase animation unions once and let the renderer upload
	# all vehicle, wreck, glow and panorama textures while the briefing is up.
	_stage2_get_truck_vehicle_footprint()
	_stage2_get_police_vehicle_footprint()
	await _stage2_prewarm_vehicle_render_textures()
	stage2_mission_two_preload_ready = _stage2_mission_two_scene_is_prepared()
	stage2_mission_two_preload_failed = not stage2_mission_two_preload_ready
	print("[STAGE 2 PIPELINE 2] ", "READY" if stage2_mission_two_preload_ready else "FAILED", " panorama=", stage2_mission_two_panorama.get_width() if stage2_mission_two_panorama != null else 0, " clowns=", stage2_drive_clowns.size(), " police=", is_instance_valid(stage2_police_layer))


func _prewarm_stage2_enemy_sprites() -> void:
	# Warm the supplied walk atlas without instantiating CharacterVisual. Its
	# full animation controller performs per-frame image processing and is not
	# needed to verify that the GPU can upload the source texture.
	if is_instance_valid(stage2_enemy_sprite_warmup_layer):
		if not stage2_enemy_sprite_warmup_layer.is_queued_for_deletion():
			var existing_visual := stage2_enemy_sprite_warmup_layer.get_node_or_null("Stage2ClownSpriteWarmup") as Sprite2D
			if is_instance_valid(existing_visual) and existing_visual.texture != null:
				return
		stage2_enemy_sprite_warmup_layer.queue_free()
		stage2_enemy_sprite_warmup_layer = null
	stage2_enemy_sprite_warmup_layer = CanvasLayer.new()
	stage2_enemy_sprite_warmup_layer.name = "Stage2EnemySpriteWarmup"
	stage2_enemy_sprite_warmup_layer.layer = 39
	add_child(stage2_enemy_sprite_warmup_layer)
	var warmup_visual := Sprite2D.new()
	warmup_visual.name = "Stage2ClownSpriteWarmup"
	warmup_visual.texture = load("res://images/sprites/clown_enemy/clown_walk_14.png") as Texture2D
	warmup_visual.region_enabled = true
	warmup_visual.region_rect = Rect2(0.0, 0.0, 192.0, 192.0)
	warmup_visual.centered = true
	warmup_visual.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	warmup_visual.scale = Vector2.ONE * 0.5
	warmup_visual.position = get_viewport_rect().size * 0.5
	stage2_enemy_sprite_warmup_layer.add_child(warmup_visual)
	if warmup_visual.texture == null:
		push_error("Mission Two clown walk atlas could not be loaded for warm-up.")
	print("[MISSION 2 PRELOAD] CLOWN_WARMUP layer_valid=", is_instance_valid(stage2_enemy_sprite_warmup_layer),
		" texture_ready=", warmup_visual.texture != null)


func _start_stage2_mission_two_panorama_preload() -> void:
	if stage2_mission_two_preload_ready or stage2_mission_two_preload_failed:
		return
	_build_stage2_mission_two_panorama_async()


func _build_stage2_mission_two_panorama_async() -> void:
	print("[MISSION 2 PRELOAD] BRIEFING_VISIBLE_PANORAMA_BEGIN")
	await _build_stage2_mission_two_panorama()
	if not is_inside_tree() or stage2_mission_two_panorama == null:
		stage2_mission_two_preload_failed = true
		push_error("Mission Two Woodlawn panorama could not be created during briefing.")
		return
	stage2_blended_panorama = stage2_mission_two_panorama
	await get_tree().process_frame
	var prepared := _ensure_stage2_mission_two_driving_scene()
	stage2_mission_two_preload_ready = prepared
	stage2_mission_two_preload_failed = not prepared
	print("[MISSION 2 PRELOAD] ", "READY" if prepared else "FAILED",
		" panorama=", stage2_mission_two_panorama.get_width(), "x", stage2_mission_two_panorama.get_height(),
		" clowns=", stage2_drive_clowns.size())


func _stage2_mission_two_scene_is_prepared() -> bool:
	return stage2_mission_two_panorama != null and stage2_blended_panorama == stage2_mission_two_panorama and is_instance_valid(stage2_drive_hud) and not stage2_drive_hud.is_queued_for_deletion() and is_instance_valid(stage2_truck_layer) and not stage2_truck_layer.is_queued_for_deletion() and is_instance_valid(stage2_truck_root) and is_instance_valid(stage2_truck_art) and is_instance_valid(stage2_menu_layer) and not stage2_menu_layer.is_queued_for_deletion() and is_instance_valid(stage2_drive_clown_layer) and not stage2_drive_clown_layer.is_queued_for_deletion() and stage2_drive_clowns.size() >= 20 and is_instance_valid(stage2_police_layer) and not stage2_police_layer.is_queued_for_deletion() and is_instance_valid(horror_atmosphere)


func _ensure_stage2_mission_two_driving_scene() -> bool:
	stage2_current_mission = 2
	if stage2_mission_two_panorama == null:
		push_error("Mission Two panorama must be ready before final scene assembly.")
		return false
	stage2_blended_panorama = stage2_mission_two_panorama
	if not is_instance_valid(stage2_drive_hud) or not is_instance_valid(stage2_truck_layer) or not is_instance_valid(stage2_truck_root) or not is_instance_valid(stage2_menu_layer):
		_prepare_stage2_driving_scene(false)
	if not is_instance_valid(stage2_drive_clown_layer) or stage2_drive_clowns.size() < 16:
		_create_stage2_drive_clowns()
	if not _stage2_mission_two_scene_is_prepared():
		push_error("Mission Two driving scene did not finish preparing.")
		return false
	# Keep the prebuilt scene completely invisible until the briefing finishes.
	stage2_drive_hud.visible = false
	stage2_truck_layer.visible = false
	stage2_drive_clown_layer.visible = false
	stage2_menu_layer.visible = false
	return true


func _set_stage2_golden_variety_scene(art: TextureRect, effects: Control, scene_index: int) -> bool:
	if not is_instance_valid(art) or not is_instance_valid(effects):
		return false
	if scene_index < 1 or scene_index > STAGE2_GOLDEN_VARIETY_SCENE_PATHS.size():
		push_error("Golden Variety scene index is outside the four-image sequence.")
		return false
	var image_path: String = STAGE2_GOLDEN_VARIETY_SCENE_PATHS[scene_index - 1]
	# Ignore the global resource cache so only the currently displayed JPEG
	# remains referenced by the cutscene layer. Replacing this texture releases
	# the previous scene's decoded image instead of retaining all four at once.
	var next_texture := stage2_pipeline_one_golden_textures.get(image_path) as Texture2D
	if next_texture == null:
		next_texture = ResourceLoader.load(image_path) as Texture2D
	if next_texture == null:
		push_error("Could not load Golden Variety cutscene image: " + image_path)
		return false
	art.texture = next_texture
	effects.call("set_scene_index", scene_index)
	return true


func _run_stage2_golden_variety_exit_sequence() -> void:
	if not stage2_pipeline_one_ready:
		push_error("Stage 2 Pipeline 1 was not ready for the Golden Variety exit sequence.")
		return
	if is_instance_valid(stage2_street3_final_bell_player) and stage2_street3_final_bell_player.playing:
		await stage2_street3_final_bell_player.finished
	if is_instance_valid(stage2_street3_cinematic_layer):
		stage2_street3_cinematic_layer.queue_free()
	stage2_street3_cinematic_layer = null
	var exit_layer := CanvasLayer.new()
	exit_layer.name = "StageTwoGoldenVarietyExitScene"
	exit_layer.layer = 50
	stage2_golden_variety_exit_layer = exit_layer
	add_child(exit_layer)
	var art := TextureRect.new()
	art.name = "GoldenVarietyCutSceneArtwork"
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	exit_layer.add_child(art)
	var effects := STAGE2_GOLDEN_VARIETY_EFFECTS_SCRIPT.new() as Control
	effects.name = "GoldenVarietyEnvironmentalEffects"
	effects.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	effects.mouse_filter = Control.MOUSE_FILTER_IGNORE
	exit_layer.add_child(effects)
	if not _set_stage2_golden_variety_scene(art, effects, 1):
		exit_layer.queue_free()
		stage2_golden_variety_exit_layer = null
		return
	var fade := ColorRect.new()
	fade.name = "GoldenVarietyExitFade"
	fade.color = Color.BLACK
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	exit_layer.add_child(fade)
	var reveal := create_tween()
	reveal.tween_property(fade, "color:a", 0.0, 0.55)
	await reveal.finished
	fade.queue_free()
	await _play_stage2_door_close_transition(art, effects)
	await _play_stage2_sequence_audio_and_wait(STAGE2_GOLDEN_VARIETY_DIALOGUE_AUDIO)
	if not _set_stage2_golden_variety_scene(art, effects, 3):
		return
	await _play_stage2_truck_start_with_lets_roll()
	var pull_out_audio_completed := await _play_stage2_golden_variety_scene_with_audio(art, effects, 4, STAGE2_GOLDEN_VARIETY_PULL_OUT_AUDIO)
	if not pull_out_audio_completed:
		return
	if is_instance_valid(exit_layer):
		exit_layer.hide()
		exit_layer.queue_free()
	if stage2_golden_variety_exit_layer == exit_layer:
		stage2_golden_variety_exit_layer = null
	_show_stage_two_mission_two_briefing()
	stage2_pipeline_one_golden_textures.clear()
	stage2_pipeline_one_started = false
	stage2_pipeline_one_ready = false
	stage2_pipeline_one_failed = false


func _build_stage2_mission_two_panorama() -> void:
	# Stitch the five approved Woodlawn captures left-to-right with a short,
	# feathered overlap. The 80px handoff hides hard image edges without making
	# the blend wide enough to create obvious double-images or ghosted scenery.
	var source_textures: Array[Texture2D] = [
		STAGE2_MISSION_TWO_LEFT_IMAGE,
		STAGE2_MISSION_TWO_RIGHT_IMAGE,
		STAGE2_MISSION_TWO_WOODLAWN_3_IMAGE,
		STAGE2_MISSION_TWO_WOODLAWN_4_IMAGE,
		STAGE2_MISSION_TWO_WOODLAWN_5_IMAGE
	]
	var source_images: Array[Image] = []
	var target_height := 0
	for index in range(source_textures.size()):
		await get_tree().process_frame
		var source_texture := source_textures[index]
		if source_texture == null:
			push_error("Mission Two Woodlawn panorama source texture %d is missing." % (index + 1))
			return
		var source_image := source_texture.get_image()
		if source_image == null or source_image.is_empty():
			push_error("Mission Two Woodlawn panorama source image %d is missing." % (index + 1))
			return
		if source_image.is_compressed() and source_image.decompress() != OK:
			push_error("Could not decompress Mission Two Woodlawn source image %d." % (index + 1))
			return
		source_image.convert(Image.FORMAT_RGBA8)
		target_height = maxi(target_height, source_image.get_height())
		source_images.append(source_image)
	if target_height <= 0:
		push_error("Mission Two Woodlawn panorama has no valid image height.")
		return

	# Normalize height only when necessary, preserving each capture's aspect ratio.
	for source_image in source_images:
		if source_image.get_height() != target_height:
			var normalized_width := maxi(1, int(round(float(source_image.get_width()) * float(target_height) / float(source_image.get_height()))))
			source_image.resize(normalized_width, target_height, Image.INTERPOLATE_LANCZOS)

	# Four short joins, capped by the available width of both neighbouring images.
	var seam_overlaps: Array[int] = []
	for index in range(1, source_images.size()):
		var available_width := mini(source_images[index - 1].get_width(), source_images[index].get_width())
		seam_overlaps.append(mini(80, maxi(1, int(available_width / 2))))

	var panorama_width := source_images[0].get_width()
	for index in range(1, source_images.size()):
		panorama_width += source_images[index].get_width() - seam_overlaps[index - 1]
	var panorama := Image.create(panorama_width, target_height, false, Image.FORMAT_RGBA8)
	panorama.blit_rect(source_images[0], Rect2i(0, 0, source_images[0].get_width(), target_height), Vector2i.ZERO)

	var cursor_x := source_images[0].get_width()
	for index in range(1, source_images.size()):
		var incoming := source_images[index]
		var overlap := seam_overlaps[index - 1]
		var seam_start := cursor_x - overlap
		# A compact smoothstep crossfade blends the full image height, so the
		# road edge, curb, buildings, trees and skyline share the same handoff.
		for y in range(target_height):
			for x in range(overlap):
				var linear_amount := float(x + 1) / float(overlap + 1)
				var blend_amount := linear_amount * linear_amount * (3.0 - 2.0 * linear_amount)
				var blended_color := panorama.get_pixel(seam_start + x, y).lerp(incoming.get_pixel(x, y), blend_amount)
				blended_color.a = 1.0
				panorama.set_pixel(seam_start + x, y, blended_color)
			if y % 32 == 0:
				await get_tree().process_frame
		var remaining_width := incoming.get_width() - overlap
		panorama.blit_rect(incoming, Rect2i(overlap, 0, remaining_width, target_height), Vector2i(cursor_x, 0))
		cursor_x += remaining_width

	stage2_mission_two_panorama = ImageTexture.create_from_image(panorama)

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
		source_image.convert(Image.FORMAT_RGBA8)
		if source_image.get_height() != target_height:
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
				var linear_amount := float(x + 1) / float(overlap + 1)
				# Ease both ends of the panorama handoff so the sky/horizon does
				# not reveal a hard scroll seam as the join crosses the viewport.
				var amount := linear_amount * linear_amount * (3.0 - 2.0 * linear_amount)
				var existing_color := panorama.get_pixel(seam_start + x, y)
				var incoming_color := incoming.get_pixel(x, y)
				var blended_color := existing_color.lerp(incoming_color, amount)
				blended_color.a = 1.0
				panorama.set_pixel(seam_start + x, y, blended_color)
			if y % 32 == 0:
				await get_tree().process_frame
		var remaining_width := incoming.get_width() - overlap
		panorama.blit_rect(
			incoming,
			Rect2i(overlap, 0, remaining_width, target_height),
			Vector2i(cursor_x, 0)
		)
		cursor_x += remaining_width

	stage2_blended_panorama = ImageTexture.create_from_image(panorama)


func _draw_stage2_driving() -> void:
	# Draw only the panorama prepared by the active loading pipeline. Never
	# launch a fallback build from _draw(), where it would be unawaited.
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
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_two_cutscene_layer.add_child(art)

	# Restore Gil's approved top-of-screen dialogue panel for the Stage Two opening.
	var dialogue_panel := PanelContainer.new()
	dialogue_panel.visible = false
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
	# Match Stage One: the visible loading bar runs for the exact duration of
	# Gil's spoken dialogue while Pipeline One prepares the complete drive.
	var dialogue_duration := maxf(stage_two_cutscene_audio_player.stream.get_length(), 0.1)
	call_deferred("_run_stage_one_briefing_loading_timer", stage_two_cutscene_layer, dialogue_duration)
	stage_two_cutscene_audio_player.play()
	# Pipeline One prepares the complete Mission One drive, Golden Variety
	# sequence, Street 3 movie and next briefing behind Gil's dialogue.
	_run_stage2_pipeline_one_preload()


func _on_stage_two_cinematic_audio_finished() -> void:
	var pipeline_wait_frames := 0
	while not stage2_pipeline_one_ready and not stage2_pipeline_one_failed and pipeline_wait_frames < 1800:
		await get_tree().process_frame
		pipeline_wait_frames += 1
	if not stage2_pipeline_one_ready:
		push_error("Stage 2 Pipeline 1 was not ready when Gil's dialogue finished; keeping the cinematic visible.")
		return
	if is_instance_valid(stage_two_cutscene_audio_player):
		stage_two_cutscene_audio_player.queue_free()
	stage_two_cutscene_audio_player = null
	if is_instance_valid(stage_two_cutscene_layer):
		stage_two_cutscene_layer.hide()
		stage_two_cutscene_layer.queue_free()
	stage_two_cutscene_layer = null
	_start_stage2_driving()


func _show_stage_two_mission_one_briefing() -> void:
	# Mission One's panorama is now part of Pipeline One and is built behind
	# Gil's opening still, not while this earlier briefing is being displayed.
	stage2_current_mission = 1
	stage2_blended_panorama = null
	stage2_mission_two_panorama = null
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
	art.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material(true, 1.0, false, false)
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



func _start_stage2_mission_two_music() -> void:
	if is_instance_valid(stage2_driving_music_player):
		stage2_driving_music_player.stop()
		stage2_driving_music_player.queue_free()
	stage2_driving_music_player = null
	stage2_driving_music_active = false
	if is_instance_valid(stage2_mission_two_music_player):
		stage2_mission_two_music_player.stop()
		stage2_mission_two_music_player.queue_free()
	stage2_mission_two_music_player = AudioStreamPlayer.new()
	stage2_mission_two_music_player.name = "StageTwoMissionTwoDragulaMusic"
	stage2_mission_two_music_player.stream = STAGE2_MISSION_TWO_MUSIC
	stage2_mission_two_music_player.volume_db = 0.0
	stage2_mission_two_music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(stage2_mission_two_music_player)
	stage2_mission_two_music_player.play()


func _show_stage_two_mission_two_briefing() -> void:
	if STAGE2_MISSION_TWO_BRIEFING_IMAGE == null:
		STAGE2_MISSION_TWO_BRIEFING_IMAGE = load("res://images/mission 2 brief.jpg") as Texture2D
	if STAGE2_MISSION_TWO_MUSIC == null:
		STAGE2_MISSION_TWO_MUSIC = load("res://images/03 - Rob Zombie - Dragula.mp3") as AudioStream
	if STAGE2_MISSION_TWO_BRIEFING_IMAGE == null or STAGE2_MISSION_TWO_MUSIC == null:
		push_error("Mission Two briefing image or music could not be loaded.")
		return
	stage2_current_mission = 2
	stage2_mission_two_briefing_transition_started = false
	stage2_mission_two_preload_started = false
	stage2_mission_two_lightweight_ready = false
	stage2_mission_two_preload_ready = false
	stage2_mission_two_preload_failed = false
	if music_player != null:
		music_player.stop()
	if is_instance_valid(map_layer):
		map_layer.queue_free()
		map_layer = null
	if is_instance_valid(splash_layer):
		splash_layer.queue_free()
		splash_layer = null
	splash_layer = CanvasLayer.new()
	splash_layer.name = "StageTwoMissionTwoBriefing"
	splash_layer.layer = 40
	add_child(splash_layer)
	var art := TextureRect.new()
	art.name = "StageTwoMissionTwoBriefingArtwork"
	art.texture = STAGE2_MISSION_TWO_BRIEFING_IMAGE
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	splash_layer.add_child(art)
	var fade := ColorRect.new()
	fade.name = "StageTwoMissionTwoBriefingFade"
	fade.color = Color.BLACK
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_create_road_transition_briefing_panel(splash_layer, "Woodlawn Road to South Pelham", "Continue down Woodlawn Road and make your way to South Pelham. Al is still waiting for you at Toke Cannabis.")
	splash_layer.add_child(fade)
	active_slot_unlocked_stage2_mission_two = true
	active_slot_progress_label = "Stage 2 — Mission 2: Woodlawn to South Pelham"
	_save_slot_progress()
	_start_stage2_mission_two_music()
	var reveal := create_tween()
	reveal.tween_property(fade, "color:a", 0.0, 0.55)
	await reveal.finished
	_start_stage2_mission_two_preload()
	# Keep the established three-second briefing segment, with the same visible
	# loading treatment used by Stage One while Pipeline Two finishes warming.
	await _run_stage_one_briefing_loading_timer(splash_layer, BRIEFING_DISPLAY_SECONDS)
	var pipeline_wait_frames := 0
	while not stage2_mission_two_preload_ready and not stage2_mission_two_preload_failed and pipeline_wait_frames < 1800:
		await get_tree().process_frame
		pipeline_wait_frames += 1
	if not stage2_mission_two_preload_ready:
		push_error("Stage 2 Pipeline 2 failed or exceeded its readiness budget; keeping the briefing visible.")
		return
	if not is_instance_valid(splash_layer) or splash_layer.name != "StageTwoMissionTwoBriefing":
		return
	await _complete_stage2_mission_two_briefing()


func _complete_stage2_mission_two_briefing() -> void:
	if stage2_mission_two_briefing_transition_started:
		return
	stage2_mission_two_briefing_transition_started = true
	if is_instance_valid(splash_layer):
		var fade := splash_layer.get_node_or_null("StageTwoMissionTwoBriefingFade") as ColorRect
		if fade != null:
			var cover := create_tween()
			cover.tween_property(fade, "color:a", 1.0, 0.45)
			await cover.finished
		if is_instance_valid(splash_layer):
			splash_layer.queue_free()
	splash_layer = null
	_start_stage2_driving(true)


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
	screen_label.add_theme_color_override("font_color", Color("#f4f0ee"))
	screen_label.add_theme_color_override("font_outline_color", Color(0.015, 0.012, 0.02, 0.95))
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
		var pulse := create_tween().bind_node(marker).set_loops()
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
	street_panorama = _normalize_street_panorama(MCRAE_PANORAMA_IMAGE, "McRae Drive")
	world_end = float(street_panorama.get_width())
	current_street = "McRAE DRIVE"
	active_slot_area = "McCrae Drive"
	_save_slot_progress()
	_start_game(world_end - 45.0, 475.0)
	if is_instance_valid(player):
		# The McRae checkpoint begins at the right edge and follows the same
		# leftward direction as the continuous Leaside-to-McRae transition.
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
	street_panorama = _normalize_street_panorama(STREET_PANORAMA_IMAGE, "Newleaf Crescent")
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
			camera.position.x = _get_stage_one_camera_lookahead_x(get_viewport_rect().size.x, camera.zoom.x)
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
	# The street immediately beyond Davy Jones's secret pathway uses the
	# second supplied Leaside image; keep the existing Woodlawn handoff flow intact.
	street_panorama = _normalize_street_panorama(LEASIDE_PANORAMA_IMAGE, "Leaside Part 2")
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
	street_panorama = _normalize_street_panorama(WOODLAWN_PLAYGROUND_IMAGE, "Woodlawn Playground")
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

	var objective := Label.new()
	objective.name = "StageOneObjective" if heading_text.begins_with("STAGE 1") else "StageObjective"
	objective.text = objective_text
	objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective.add_theme_font_size_override("font_size", 18)
	objective.add_theme_color_override("font_color", Color("#fff4d5"))
	content.add_child(objective)

	var prompt := Button.new()
	prompt.name = "StageOneBeginButton" if heading_text.begins_with("STAGE 1") else "StageBeginButton"
	prompt.text = prompt_text
	prompt.custom_minimum_size = Vector2(0, 42)
	prompt.focus_mode = Control.FOCUS_NONE
	prompt.add_theme_font_size_override("font_size", 17)
	prompt.add_theme_color_override("font_color", Color("#ffffff"))
	prompt.add_theme_color_override("font_hover_color", Color("#fff4d5"))
	var prompt_style := StyleBoxFlat.new()
	prompt_style.bg_color = Color("#10080d")
	prompt_style.border_color = Color("#b10e2d")
	prompt_style.set_border_width_all(1)
	prompt_style.set_corner_radius_all(6)
	prompt.add_theme_stylebox_override("normal", prompt_style)
	var prompt_hover: StyleBoxFlat = prompt_style.duplicate() as StyleBoxFlat
	prompt_hover.bg_color = Color("#261019")
	prompt.add_theme_stylebox_override("hover", prompt_hover)
	var prompt_pressed: StyleBoxFlat = prompt_style.duplicate() as StyleBoxFlat
	prompt_pressed.bg_color = Color("#4a1424")
	prompt.add_theme_stylebox_override("pressed", prompt_pressed)
	prompt.pressed.connect(func() -> void:
		_run_title_button_action(prompt, action)
	)
	content.add_child(prompt)
	return panel
	_fit_briefing_panel_to_text(panel, heading, objective, 0.575)


func _create_road_transition_briefing_panel(
	layer: CanvasLayer,
	heading_text: String,
	objective_text: String
) -> PanelContainer:
	# Match the established Leaside-to-McCrae / road-entry briefing treatment:
	# compact square-corner crimson frame, warm-gold heading and cream objective.
	var panel := PanelContainer.new()
	panel.name = "RoadTransitionBriefingPanel"
	panel.anchor_left = 0.10
	panel.anchor_right = 0.90
	panel.anchor_top = 0.70
	panel.anchor_bottom = 0.94
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color("#08070c")
	panel_style.border_color = Color("#b10e2d")
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(4)
	panel_style.shadow_color = Color(0.72, 0.0, 0.10, 0.62)
	panel_style.shadow_size = 14
	panel.add_theme_stylebox_override("panel", panel_style)
	layer.add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 18)
	margin.add_theme_constant_override("margin_right", 18)
	margin.add_theme_constant_override("margin_top", 10)
	margin.add_theme_constant_override("margin_bottom", 10)
	panel.add_child(margin)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 6)
	margin.add_child(content)

	var heading := Label.new()
	heading.name = "RoadTransitionHeading"
	heading.text = heading_text
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 25)
	heading.add_theme_color_override("font_color", Color("#f2c879"))
	heading.add_theme_color_override("font_shadow_color", Color("#142332"))
	heading.add_theme_constant_override("shadow_offset_x", 2)
	heading.add_theme_constant_override("shadow_offset_y", 2)
	heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(heading)

	var objective := Label.new()
	objective.name = "RoadTransitionObjective"
	objective.text = objective_text
	objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective.add_theme_font_size_override("font_size", 18)
	objective.add_theme_color_override("font_color", Color("#fff4d5"))
	objective.add_theme_color_override("font_shadow_color", Color("#142332"))
	objective.add_theme_constant_override("shadow_offset_x", 1)
	objective.add_theme_constant_override("shadow_offset_y", 1)
	objective.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.add_child(objective)
	_fit_briefing_panel_to_text(panel, heading, objective, 0.575)
	return panel


func _fit_briefing_panel_to_text(panel: PanelContainer, heading: Label, objective: Label, top_ratio: float = 0.575) -> void:
	# Restore the established Woodlawn Park briefing-panel proportions and
	# typography. Only narrow the frame and raise it to protect the LOADING
	# indicator and the progress-bar glow; keep the panel centred at all sizes.
	var viewport_size := get_viewport_rect().size
	var panel_width := viewport_size.x * 0.70
	panel.anchor_left = 0.15
	panel.anchor_right = 0.85
	panel.anchor_top = top_ratio
	panel.anchor_bottom = top_ratio + 0.2375
	panel.offset_left = 0.0
	panel.offset_right = 0.0
	panel.offset_top = 0.0
	panel.offset_bottom = 0.0
	panel.custom_minimum_size = Vector2(panel_width, 0.0)
	objective.custom_minimum_size.x = panel_width - 72.0
	objective.size_flags_horizontal = Control.SIZE_EXPAND_FILL


func _start_stage_one_cutscene() -> void:
	if stage_one_cutscene_active:
		return
	stage_one_cutscene_active = true
	if is_instance_valid(splash_layer):
		splash_layer.queue_free()
		splash_layer = null

	stage_one_cutscene_layer = CanvasLayer.new()
	stage_one_cutscene_layer.name = "StageOneOpeningCutscene"
	stage_one_cutscene_layer.layer = 30
	add_child(stage_one_cutscene_layer)

	# Display the supplied image itself edge-to-edge. STRETCH_SCALE fills the
	# viewport exactly, without adding a backdrop or cropping either side.
	var artwork := TextureRect.new()
	artwork.name = "StageOneCutsceneArtwork"
	artwork.texture = STAGE_ONE_CUTSCENE_IMAGE
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	artwork.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material(true)
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_one_cutscene_layer.add_child(artwork)

	# Match the top-of-screen dialogue treatment used by the boss encounters.
	var panel := PanelContainer.new()
	panel.visible = false
	panel.name = "StageOneCutsceneDialoguePanel"
	panel.anchor_left = 0.06
	panel.anchor_right = 0.94
	panel.anchor_top = 0.025
	panel.anchor_bottom = 0.225
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#07060b")
	style.border_color = Color("#b10e2d")
	style.set_border_width_all(3)
	style.set_corner_radius_all(4)
	style.shadow_color = Color(0.82, 0.0, 0.12, 0.72)
	style.shadow_size = 16
	panel.add_theme_stylebox_override("panel", style)
	stage_one_cutscene_layer.add_child(panel)

	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 14)
	margin.add_theme_constant_override("margin_right", 14)
	margin.add_theme_constant_override("margin_top", 8)
	margin.add_theme_constant_override("margin_bottom", 8)
	panel.add_child(margin)

	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 5)
	margin.add_child(content)

	var heading := _make_hud_label("STAGE 1 — OPENING CUTSCENE", Vector2.ZERO, 17)
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_color_override("font_color", Color("#ffffff"))
	content.add_child(heading)

	var dialogue := _make_hud_label(STAGE_ONE_CUTSCENE_DIALOGUE, Vector2.ZERO, 13)
	dialogue.name = "StageOneCutsceneDialogue"
	dialogue.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	dialogue.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	content.add_child(dialogue)

	stage_one_cutscene_audio_player = AudioStreamPlayer.new()
	stage_one_cutscene_audio_player.name = "StageOneCutsceneAudio"
	stage_one_cutscene_audio_player.stream = STAGE_ONE_CUTSCENE_AUDIO
	stage_one_cutscene_audio_player.volume_db = 0.0
	stage_one_cutscene_layer.add_child(stage_one_cutscene_audio_player)
	stage_one_cutscene_audio_player.finished.connect(_on_stage_one_cutscene_audio_finished, CONNECT_ONE_SHOT)

	# Reuse the established Stage One LOADING indicator and progress bar.
	# Its duration is measured from the exact voice track that carries the
	# dialogue, so the bar completes as the spoken line ends.
	var dialogue_duration := maxf(stage_one_cutscene_audio_player.stream.get_length(), 0.1)
	call_deferred("_run_stage_one_briefing_loading_timer", stage_one_cutscene_layer, dialogue_duration)

	# Defer audio start until the image and dialogue nodes have entered the
	# scene tree. This also works in the headless gameplay test renderer.
	call_deferred("_play_stage_one_cutscene_audio")


func _play_stage_one_cutscene_audio() -> void:
	await get_tree().process_frame
	if not stage_one_cutscene_active or not is_instance_valid(stage_one_cutscene_audio_player):
		return
	stage_one_cutscene_audio_player.play()


func _on_stage_one_cutscene_audio_finished() -> void:
	if not stage_one_cutscene_active:
		return
	# Guarantee the progress bar visibly reaches 100% before gameplay replaces
	# the cutscene, even if the audio stream's finish signal arrives a frame
	# ahead of the duration-based progress coroutine.
	if is_instance_valid(stage_one_cutscene_layer):
		var progress_fill := stage_one_cutscene_layer.get_node_or_null("IntroProgressFill") as ColorRect
		if progress_fill != null:
			progress_fill.offset_right = get_viewport_rect().size.x
			await get_tree().process_frame
			if not stage_one_cutscene_active:
				return
	stage_one_cutscene_active = false
	if is_instance_valid(stage_one_cutscene_layer):
		stage_one_cutscene_layer.queue_free()
	stage_one_cutscene_layer = null
	stage_one_cutscene_audio_player = null
	_begin_stage_one_mission()


func _begin_stage_one_mission() -> void:
	# Stage One now begins at the far end of Leaside, away from McRae.
	# David travels rightward along Leaside toward the McRae intersection.
	street_panorama = _normalize_street_panorama(LEASIDE_FORWARD_IMAGE, "Leaside Drive")
	world_end = float(street_panorama.get_width())
	current_street = "LEASIDE DRIVE"
	active_slot_unlocked_leaside = true
	active_slot_area = "Leaside Drive"
	_save_slot_progress()
	_start_game(55.0, 475.0)
	player.get_child(0).set("facing", 1.0)
	var camera := player.get_node_or_null("Camera2D") as Camera2D
	if camera != null:
		camera.position.x = _get_stage_one_camera_lookahead_x(get_viewport_rect().size.x, camera.zoom.x)
		camera.reset_smoothing()

func _start_leaside_checkpoint_game() -> void:
	_clear_street_obstacles()
	active_slot_area = "Leaside Drive"
	_save_slot_progress()
	for child in get_children():
		if child is CanvasLayer and child.name == "LeasideCheckpointBriefing":
			child.queue_free()
	street_panorama = _normalize_street_panorama(LEASIDE_FORWARD_IMAGE, "Leaside Drive")
	world_end = float(street_panorama.get_width())
	current_street = "LEASIDE DRIVE"
	active_slot_unlocked_leaside = true
	active_slot_area = "Leaside Drive"
	_save_slot_progress()
	street_transition_active = false
	game_started = true
	_start_game(55.0, 475.0)
	player.get_child(0).set("facing", 1.0)
	var camera := player.get_node_or_null("Camera2D") as Camera2D
	if camera != null:
		camera.position.x = _get_stage_one_camera_lookahead_x(get_viewport_rect().size.x, camera.zoom.x)
		camera.reset_smoothing()


func _show_leaside_checkpoint_briefing() -> void:
	var layer := CanvasLayer.new()
	layer.name = "LeasideCheckpointBriefing"
	layer.layer = 20
	add_child(layer)
	var artwork := TextureRect.new()
	artwork.texture = LEASIDE_FORWARD_IMAGE
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	layer.add_child(artwork)
	var panel := PanelContainer.new()
	panel.anchor_left = 0.10
	panel.anchor_right = 0.90
	panel.anchor_top = 0.70
	panel.anchor_bottom = 0.94
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var style := StyleBoxFlat.new()
	style.bg_color = Color("#08070c")
	style.border_color = Color("#b10e2d")
	style.set_border_width_all(2)
	style.set_corner_radius_all(9)
	style.shadow_color = Color(0, 0, 0, 0.55)
	style.shadow_size = 8
	panel.add_theme_stylebox_override("panel", style)
	layer.add_child(panel)
	var margin := MarginContainer.new()
	margin.add_theme_constant_override("margin_left", 18)
	margin.add_theme_constant_override("margin_right", 18)
	margin.add_theme_constant_override("margin_top", 10)
	margin.add_theme_constant_override("margin_bottom", 10)
	panel.add_child(margin)
	var content := VBoxContainer.new()
	content.add_theme_constant_override("separation", 6)
	margin.add_child(content)
	var heading := Label.new()
	heading.text = "NOW ENTERING LEASIDE DRIVE"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 25)
	heading.add_theme_color_override("font_color", Color("#ffffff"))
	content.add_child(heading)
	var objective := Label.new()
	objective.text = "Make your way up the street to John's house."
	objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective.add_theme_font_size_override("font_size", 18)
	objective.add_theme_color_override("font_color", Color("#fff4d5"))
	content.add_child(objective)
	var prompt := Button.new()
	prompt.text = "CLICK HERE TO CONTINUE"
	prompt.custom_minimum_size = Vector2(0, 42)
	prompt.focus_mode = Control.FOCUS_NONE
	prompt.add_theme_font_size_override("font_size", 17)
	prompt.add_theme_color_override("font_color", Color("#ffffff"))
	var prompt_style := StyleBoxFlat.new()
	prompt_style.bg_color = Color("#10080d")
	prompt_style.border_color = Color("#b10e2d")
	prompt_style.set_border_width_all(1)
	prompt_style.set_corner_radius_all(6)
	prompt.add_theme_stylebox_override("normal", prompt_style)
	prompt.add_theme_stylebox_override("hover", prompt_style)
	prompt.add_theme_stylebox_override("pressed", prompt_style)
	prompt.pressed.connect(_continue_leaside_briefing)
	content.add_child(prompt)

func _continue_leaside_briefing() -> void:
	if not awaiting_leaside_briefing:
		return
	awaiting_leaside_briefing = false
	_start_leaside_checkpoint_game()

func _start_game(start_x: float, start_y: float) -> void:
	_reset_davy_boss_state()
	if title_layer != null:
		title_layer.queue_free()
		title_layer = null
	if map_layer != null:
		map_layer.queue_free()
		map_layer = null
	if splash_layer != null:
		splash_layer.queue_free()
		splash_layer = null
	if music_player:
		music_player.stop()
		music_player.stream = STAGE_ONE_MUSIC
		music_player.volume_db = STAGE_ONE_MUSIC_VOLUME_DB
		music_player.finished.connect(func() -> void:
			if game_started:
				music_player.play()
		)
	game_started = true
	stage_one_kill_count = 0
	stage_clear_reward_claimed = false
	stage_clear_tally_finished = false
	stage_clear_sequence_complete = false
	stage_clear_skip_tally = false
	player_health = 5
	player_bonus_heart = false
	game_over_pending = false
	player_invulnerable = 0.0
	if resurrection_restart_pending:
		player_lives = 3
		resurrection_restart_pending = false
		_save_slot_progress()
	_build_game(start_x, start_y)
	queue_redraw()
	# Wait until Godot has actually drawn the gameplay frame before starting
	# the Stage One soundtrack, so the music never leads the visible level.
	await RenderingServer.frame_post_draw
	if game_started and is_instance_valid(music_player):
		music_player.play()

func _return_to_title_screen() -> void:
	_queue_game_return("title")


func _return_to_stage_select() -> void:
	if game_started:
		_queue_game_return("stage_select")
		return
	# Mission Select is outside gameplay, so its shortcut can switch directly.
	if is_instance_valid(map_layer):
		if music_player != null:
			music_player.stop()
		map_layer.queue_free()
		map_layer = null
		_show_stage_select_screen()


func _return_to_mission_select() -> void:
	_queue_game_return("mission_select")


func _queue_game_return(destination: String) -> void:
	if not game_started:
		return
	# Defer teardown until the pressed signal has finished dispatching. Freeing
	# the emitting Button synchronously can invalidate the active signal stack.
	call_deferred("_complete_game_return", destination)


# Kept as a compatibility entry point for the existing smoke test.
func _complete_return_to_mission_select() -> void:
	_complete_game_return("mission_select")


func _complete_game_return(destination: String) -> void:
	if not game_started:
		return
	# Hide the Matt-ijuana screen-space HUD synchronously before teardown and
	# mission-map creation; queue_free alone leaves it visible until frame end.
	if is_instance_valid(mattijuana_boss_hud_layer):
		mattijuana_boss_hud_layer.visible = false
	if stage_clear_prompt_pulse != null and stage_clear_prompt_pulse.is_running():
		stage_clear_prompt_pulse.kill()
	stage_clear_prompt_pulse = null
	if is_instance_valid(stage_clear_music_player):
		stage_clear_music_player.stop()
	if is_instance_valid(stage_clear_layer):
		stage_clear_layer.queue_free()
	stage_clear_layer = null
	stage_clear_music_player = null
	# Do not leave gameplay unless the current slot was safely persisted.
	if not _save_slot_progress():
		push_error("Could not save the active slot; staying in gameplay instead of losing progress.")
		return
	_clear_stage2_driving_layers()
	_reset_davy_boss_state()
	# Remove the entire encounter before switching screens. The Continue route
	# uses a separate menu teardown, so both exits share the same cleanup helper.
	_clear_mattijuana_encounter(false)
	_clear_touch_directions()
	direction_touch_buttons.clear()
	game_started = false
	street_transition_active = false
	awaiting_leaside_briefing = false
	player_recovery_active = false
	player_recovery_timer = 0.0
	combo_step = 0
	combo_timer = 0.0
	if music_player != null:
		music_player.stop()
	_clear_street_obstacles()
	for rival in rivals:
		if is_instance_valid(rival):
			remove_child(rival)
			rival.free()
	rivals.clear()
	for shot in slingshot_projectiles:
		var projectile: Node2D = shot.get("node")
		if is_instance_valid(projectile):
			remove_child(projectile)
			projectile.free()
	slingshot_projectiles.clear()
	if is_instance_valid(slingshot_pickup):
		remove_child(slingshot_pickup)
		slingshot_pickup.free()
	slingshot_pickup = null
	if is_instance_valid(baggy_pickup):
		remove_child(baggy_pickup)
		baggy_pickup.free()
	baggy_pickup = null
	if is_instance_valid(brick_stash_pickup):
		remove_child(brick_stash_pickup)
		brick_stash_pickup.free()
	brick_stash_pickup = null
	if is_instance_valid(player):
		remove_child(player)
		player.free()
	player = null
	if is_instance_valid(hud):
		remove_child(hud)
		hud.free()
	hud = null
	health_label = null
	notice_label = null
	mission_label = null
	location_label = null
	slingshot_notice = null
	baggy_notice = null
	if is_instance_valid(brick_coke_notice):
		brick_coke_notice.queue_free()
	brick_coke_notice = null
	slingshot_shoot_button = null
	slingshot_cooldown = 0.0
	if is_instance_valid(horror_atmosphere):
		remove_child(horror_atmosphere)
		horror_atmosphere.free()
	horror_atmosphere = null
	material = null
	light_mask = 1
	if destination == "stage_select":
		_show_stage_select_screen()
	elif destination == "title":
		_show_title()
		_restart_title_music()
	else:
		_show_map_screen()
	queue_redraw()


func _clear_mattijuana_encounter(reset_progress: bool = false) -> void:
	# Free synchronously: queue_free() would leave the old boss visible through
	# the map/first gameplay frame after Continue is pressed.
	if is_instance_valid(mattijuana_dialogue_layer):
		mattijuana_dialogue_layer.queue_free()
	mattijuana_dialogue_layer = null
	if is_instance_valid(mattijuana_voice_player):
		mattijuana_voice_player.stop()
		mattijuana_voice_player.queue_free()
	mattijuana_voice_player = null
	if is_instance_valid(mattijuana_boss):
		var old_parent := mattijuana_boss.get_parent()
		if old_parent != null:
			old_parent.remove_child(mattijuana_boss)
		mattijuana_boss.free()
	mattijuana_boss = null
	mattijuana_boss_visual = null
	if is_instance_valid(mattijuana_boss_hud_layer):
		mattijuana_boss_hud_layer.queue_free()
	mattijuana_boss_hud_layer = null
	mattijuana_health_bar = null
	mattijuana_boss_active = false
	mattijuana_boss_state = "inactive"
	mattijuana_health = 10
	mattijuana_phase = 1
	mattijuana_attack_cooldown = 1.4
	mattijuana_fire_cooldown = 2.8
	if reset_progress:
		mattijuana_defeated = false


func _get_stage_one_safe_spawn_x(requested_x: float) -> float:
	# Preserve the intended entry side and facing while keeping Johnny clear of
	# the fixed mobile controls: left entries move inward from the left, and
	# right entries move inward from the right.
	var safe_inset := 220.0
	var right_limit := maxf(safe_inset, world_end - safe_inset)
	if requested_x <= world_end * 0.5:
		return maxf(requested_x, safe_inset)
	return minf(requested_x, right_limit)



func _get_stage_one_camera_lookahead_x(viewport_width: float, camera_zoom: float = 1.0546875) -> float:
	# Keep Johnny at least 220 screen pixels from the left edge on narrow
	# Android viewports, while retaining the established 180px world look-ahead
	# on wider displays. Negative offsets are valid and keep the camera in bounds.
	return minf(180.0, (viewport_width * 0.5 - 220.0) / maxf(camera_zoom, 0.001))

func _build_game(start_x: float, start_y: float) -> void:
	var safe_spawn_x := _get_stage_one_safe_spawn_x(start_x)
	player = _make_character(Vector2(safe_spawn_x, start_y), Color("#287caa"), false)
	# Establish depth before the first rendered frame so fog never covers David.
	player.z_index = clampi(roundi(player.position.y), 0, 1024)
	add_child(player)
	_setup_horror_atmosphere()
	_add_vehicle_obstacles()
	# The slingshot remains at its original Newleaf location; do not place it
	# on Leaside merely because the route now begins there.
	if not has_slingshot and current_street == "NEWLEAF CRESCENT":
		_create_slingshot_pickup()
	_spawn_level_enemies()
	# Direct Mission Select loads bypass the street-transition coroutine. Build
	# the same fresh waiting boss encounter for that entry route as well.
	if current_street == "WOODLAWN PARK PLAYGROUND":
		_create_mattijuana_waiting()
	# Enemies join the same depth-sorted actor plane immediately on spawn.
	for rival in rivals:
		if is_instance_valid(rival):
			rival.z_index = clampi(roundi(rival.position.y), 0, 1024)
	if current_street == "LEASIDE DRIVE":
		_create_baggy_pickup()
		_create_brick_stash_pickup()
	var camera := Camera2D.new()
	# Keep the camera looking ahead along the opening rightward Leaside run.
	camera.position = Vector2(_get_stage_one_camera_lookahead_x(get_viewport_rect().size.x, camera.zoom.x), 256.0 - player.position.y)
	camera.zoom = Vector2(1.0546875, 1.0546875)
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.limit_left = 0
	camera.limit_right = int(world_end)
	camera.limit_top = 0
	camera.limit_bottom = 512
	player.add_child(camera)
	camera.make_current()

	player.get_child(0).set("facing", -1.0)
	hud = CanvasLayer.new()
	hud.layer = 2
	add_child(hud)

	# In-game menu. The larger hit target is inset from the screen edges
	# so it is easier to reach on a phone without crowding the HUD.
	var menu_button := Button.new()
	menu_button.text = "—"
	menu_button.position = Vector2(32, 24)
	menu_button.size = Vector2(48, 40)
	menu_button.focus_mode = Control.FOCUS_NONE
	menu_button.add_theme_font_size_override("font_size", 23)
	menu_button.add_theme_color_override("font_color", Color(0.72, 0.76, 0.79, 0.72))
	menu_button.add_theme_color_override("font_hover_color", Color(0.9, 0.93, 0.95, 0.9))
	var invisible_menu_style := StyleBoxEmpty.new()
	menu_button.add_theme_stylebox_override("normal", invisible_menu_style)
	menu_button.add_theme_stylebox_override("hover", invisible_menu_style)
	menu_button.add_theme_stylebox_override("pressed", invisible_menu_style)
	menu_button.add_theme_stylebox_override("focus", invisible_menu_style)
	hud.add_child(menu_button)
	var menu_panel := PanelContainer.new()
	menu_panel.position = Vector2(32, 74)
	menu_panel.custom_minimum_size = Vector2(250, 170)
	menu_panel.visible = false
	var menu_panel_style := StyleBoxFlat.new()
	menu_panel_style.bg_color = Color("#08070c")
	menu_panel_style.border_color = Color("#a90f2b")
	menu_panel_style.set_border_width_all(2)
	menu_panel_style.set_corner_radius_all(4)
	menu_panel_style.shadow_color = Color(0.72, 0.0, 0.10, 0.62)
	menu_panel_style.shadow_size = 14
	menu_panel_style.content_margin_left = 5.0
	menu_panel_style.content_margin_right = 5.0
	menu_panel_style.content_margin_top = 5.0
	menu_panel_style.content_margin_bottom = 5.0
	menu_panel.add_theme_stylebox_override("panel", menu_panel_style)
	hud.add_child(menu_panel)
	var menu_contents := VBoxContainer.new()
	menu_panel.add_child(menu_contents)
	var title_button := _make_menu_button("RETURN TO TITLE SCREEN")
	title_button.name = "ReturnToTitleScreenButton"
	title_button.custom_minimum_size = Vector2(240, 48)
	title_button.pressed.connect(_return_to_title_screen)
	menu_contents.add_child(title_button)
	var stage_select_button := _make_menu_button("RETURN TO STAGE SELECT")
	stage_select_button.name = "ReturnToStageSelectButton"
	stage_select_button.custom_minimum_size = Vector2(240, 48)
	stage_select_button.pressed.connect(_return_to_stage_select)
	menu_contents.add_child(stage_select_button)
	var mission_select_button := _make_menu_button("RETURN TO MISSION SELECT")
	mission_select_button.name = "ReturnToMissionSelectButton"
	mission_select_button.custom_minimum_size = Vector2(240, 48)
	mission_select_button.pressed.connect(_return_to_mission_select)
	menu_contents.add_child(mission_select_button)
	menu_button.pressed.connect(func(): menu_panel.visible = not menu_panel.visible)

	mission_label = null
	location_label = null
	health_label = HeartMeter.new()
	health_label.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	health_label.offset_left = -248
	health_label.offset_top = 10
	health_label.offset_right = -16
	health_label.offset_bottom = 88
	health_label.custom_minimum_size = Vector2(232, 82)
	health_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	health_label.z_index = 100
	health_label.visible = true
	hud.add_child(health_label)
	_update_health_display()
	notice_label = _make_hud_label("", Vector2.ZERO, 20)
	notice_label.set_anchors_preset(Control.PRESET_CENTER_TOP)
	notice_label.offset_left = -270
	notice_label.offset_top = 82
	notice_label.offset_right = 270
	notice_label.offset_bottom = 128
	notice_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hud.add_child(notice_label)

	_add_touch_button("◀", Vector2.ZERO, Vector2(58, 58), "move_left")
	_add_touch_button("▶", Vector2.ZERO, Vector2(58, 58), "move_right")
	_add_touch_button("▲", Vector2.ZERO, Vector2(58, 58), "move_up")
	_add_touch_button("▼", Vector2.ZERO, Vector2(58, 58), "move_down")
	_add_touch_button("PUNCH", Vector2.ZERO, Vector2(76, 76), "attack")
	slingshot_shoot_button = _add_touch_button("SHOOT", Vector2.ZERO, Vector2(76, 58), "fire_slingshot")
	slingshot_shoot_button.visible = has_slingshot
	_update_location()
	_save_game()

func _setup_horror_atmosphere() -> void:
	# Stage One environmental lights affect only the panorama drawn by this
	# world node. Player/enemy/boss sprites retain light mask 1 and stay crisp.
	if is_instance_valid(horror_atmosphere):
		remove_child(horror_atmosphere)
		horror_atmosphere.free()
	horror_atmosphere = null
	var stage_one_environment := current_street.to_upper() in [
		"LEASIDE DRIVE",
		"MCRAE DRIVE",
		"NEWLEAF CRESCENT",
		"WOODLAWN PARK",
		"WOODLAWN PARK PLAYGROUND"
	]
	light_mask = 2 if stage_one_environment else 1
	# Apply a slightly stronger night grade to gameplay panoramas only.
	# The shader leaves the supplied sky artwork unchanged and blends in 40%
	# of the cool night treatment for a noticeably darker street while retaining
	# painted detail. Cutscene/briefing backgrounds use separate materials and
	# are not changed here; actors and practical light layers keep their brightness.
	material = ENVIRONMENTAL_ATMOSPHERE.create_background_grade_material(0.40) if stage_one_environment else null
	horror_atmosphere = ENVIRONMENTAL_ATMOSPHERE.new()
	horror_atmosphere.name = "WorldOnlyHorrorAtmosphere"
	horror_atmosphere.call("configure", world_end, current_street)
	add_child(horror_atmosphere)

func _process(delta: float) -> void:
	if stage2_driving_active and is_instance_valid(stage2_police_root):
		if is_instance_valid(stage2_police_light_glow) and stage2_police_light_glow.visible:
			stage2_police_light_elapsed += delta
			var flash := 0.38 + 0.58 * absf(sin(stage2_police_light_elapsed * TAU * 2.7))
			stage2_police_light_glow.modulate.a = flash
	# Mission One's driving soundtrack cutoff is measured from Golden Variety
	# cinematic playback, never from the start of road driving.
	if stage2_driving_music_active and stage2_driving_music_cinematic_timer_active:
		stage2_driving_music_elapsed += delta
		if stage2_driving_music_elapsed >= STAGE2_DRIVING_MUSIC_CINEMATIC_STOP_SECONDS:
			stage2_driving_music_active = false
			stage2_driving_music_cinematic_timer_active = false
			if is_instance_valid(stage2_driving_music_player):
				stage2_driving_music_player.stop()
				stage2_driving_music_player.queue_free()
				stage2_driving_music_player = null
	if intro_active:
		_update_intro_sequence()
	if stage2_driving_active and is_instance_valid(horror_atmosphere):
		# Scroll the world-anchored lights/fog with the panorama; keep camera-space
		# leaf particles following the same virtual camera as Stage One.
		horror_atmosphere.position.x = -stage2_drive_scroll
		horror_atmosphere.call("follow_camera", Vector2(stage2_drive_scroll, 0.0))
	if is_instance_valid(horror_atmosphere):
		var active_camera := get_viewport().get_camera_2d()
		if active_camera != null:
			# Street cameras are children of the player so horizontal tracking follows
			# naturally. Counteract the player's vertical movement every frame so the
			# camera stays locked to the full-height panorama instead of revealing its edges.
			if is_instance_valid(player) and active_camera.get_parent() == player:
				active_camera.position.y = 256.0 - player.position.y
			horror_atmosphere.call("follow_camera", active_camera.global_position)
	if stage2_driving_active and is_instance_valid(stage2_visual_effects):
		var police_position := stage2_police_root.global_position if is_instance_valid(stage2_police_root) else Vector2.ZERO
		var police_active := is_instance_valid(stage2_police_root) and stage2_police_root.visible and not stage2_police_wrecked
		var truck_position := stage2_truck_art.global_position if is_instance_valid(stage2_truck_art) else Vector2.ZERO
		var truck_active := is_instance_valid(stage2_truck_art) and stage2_truck_art.visible
		var truck_headlight_positions: Array[Vector2] = [truck_position, truck_position]
		if is_instance_valid(stage2_truck_art) and stage2_truck_art.texture != null:
			var truck_texture_size := Vector2(stage2_truck_art.texture.get_size())
			var truck_pose_uvs: Array = STAGE2_TRUCK_HEADLIGHT_UVS_BY_POSE.get(stage2_truck_animation_name, STAGE2_TRUCK_HEADLIGHT_UVS_BY_POSE["drive"])
			for lamp_index in range(mini(truck_pose_uvs.size(), truck_headlight_positions.size())):
				var lamp_uv: Vector2 = truck_pose_uvs[lamp_index]
				var lamp_local := Vector2(
					(lamp_uv.x - 0.5) * truck_texture_size.x,
					(lamp_uv.y - 0.5) * truck_texture_size.y
				)
				truck_headlight_positions[lamp_index] = stage2_truck_art.to_global(lamp_local)
		var police_headlight_positions: Array[Vector2] = [police_position, police_position]
		if is_instance_valid(stage2_police_sprite) and stage2_police_sprite.sprite_frames != null:
			var police_texture := stage2_police_sprite.sprite_frames.get_frame_texture(stage2_police_sprite.animation, stage2_police_sprite.frame)
			if police_texture != null:
				var police_texture_size := Vector2(police_texture.get_size())
				var police_pose_uvs: Array = STAGE2_POLICE_HEADLIGHT_UVS_BY_POSE.get(stage2_police_sprite.animation, STAGE2_POLICE_HEADLIGHT_UVS_BY_POSE["drive"])
				for lamp_index in range(mini(police_pose_uvs.size(), police_headlight_positions.size())):
					var lamp_uv: Vector2 = police_pose_uvs[lamp_index]
					var lamp_local := Vector2(
						(lamp_uv.x - 0.5) * police_texture_size.x,
						(lamp_uv.y - 0.5) * police_texture_size.y
					)
					police_headlight_positions[lamp_index] = stage2_police_sprite.to_global(lamp_local)
		var wreck_positions: Array[Vector2] = []
		if is_instance_valid(stage2_police_wreck_root):
			wreck_positions.append(stage2_police_wreck_root.global_position)
		for older_wreck in stage2_police_older_wreck_roots:
			if is_instance_valid(older_wreck) and wreck_positions.size() < 2:
				wreck_positions.append(older_wreck.global_position)
		stage2_visual_effects.call("update_scene_state", police_position, police_active, police_headlight_positions, wreck_positions, truck_position, truck_active, truck_headlight_positions, delta)
	# One authoritative post-update pass after physics, steering and encounter updates.
	if stage2_driving_active:
		_stage2_enforce_police_lane_invariant()

func _make_hud_label(caption: String, at: Vector2, font_size: int) -> Label:
	var label := Label.new()
	label.text = caption
	label.position = at
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", Color("#fff4d5"))
	label.add_theme_color_override("font_shadow_color", Color("#142332"))
	label.add_theme_constant_override("shadow_offset_x", 2)
	label.add_theme_constant_override("shadow_offset_y", 2)
	return label

func _add_touch_button(caption: String, at: Vector2, dimensions: Vector2, action: String) -> Button:
	var button := Button.new()
	button.text = caption
	button.size = dimensions
	button.focus_mode = Control.FOCUS_NONE
	button.mouse_filter = Control.MOUSE_FILTER_STOP
	button.keep_pressed_outside = true
	button.add_theme_font_size_override("font_size", 13 if action == "attack" else 22)
	button.add_theme_color_override("font_color", Color("#fff8e9"))
	button.add_theme_color_override("font_hover_color", Color.WHITE)
	button.add_theme_color_override("font_pressed_color", Color("#f5d28a"))
	var normal := StyleBoxFlat.new()
	normal.bg_color = Color(0.12, 0.18, 0.23, 0.78)
	normal.border_color = Color(0.78, 0.82, 0.84, 0.72)
	normal.set_border_width_all(2)
	normal.set_corner_radius_all(34)
	normal.shadow_color = Color(0, 0, 0, 0.3)
	normal.shadow_size = 4
	normal.content_margin_left = 4
	normal.content_margin_right = 4
	button.add_theme_stylebox_override("normal", normal)
	var hover: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color(0.2, 0.29, 0.35, 0.88)
	button.add_theme_stylebox_override("hover", hover)
	var pressed: StyleBoxFlat = normal.duplicate() as StyleBoxFlat
	pressed.bg_color = Color(0.42, 0.29, 0.16, 0.94)
	pressed.border_color = Color("#f0c879")
	button.add_theme_stylebox_override("pressed", pressed)
	if action == "attack":
		# Keep mouse/keyboard GUI activation, while raw screen-touch routing
		# below handles a second finger independently of Android mouse emulation.
		combat_touch_buttons[action] = button
		button.button_down.connect(_try_punch)
	elif action == "fire_slingshot":
		combat_touch_buttons[action] = button
		button.button_down.connect(_dismiss_slingshot_notice_on_action)
		button.button_down.connect(_try_fire_slingshot)
	elif action.begins_with("move_"):
		direction_touch_buttons[action] = button
	if action == "fire_slingshot":
		button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		button.position = Vector2(-166, -172)
	elif action == "move_left":
		button.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
		button.position = Vector2(18, -126)
	elif action == "move_right":
		button.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
		button.position = Vector2(138, -126)
	elif action == "move_up":
		button.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
		button.position = Vector2(78, -186)
	elif action == "move_down":
		button.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
		button.position = Vector2(78, -66)
	elif action == "attack":
		button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		button.position = Vector2(-166, -98)
	hud.add_child(button)
	return button

func _spawn_level_enemies() -> void:
	# Remove old opponents synchronously so no previous-street sprite can
	# survive the handoff frame or appear attached to the player.
	for rival in rivals:
		if is_instance_valid(rival):
			var old_parent := rival.get_parent()
			if old_parent != null:
				old_parent.remove_child(rival)
			rival.free()
	rivals.clear()

	# Keep enemies distinct and at least 560 world pixels ahead of the spawn.
	# Fractional placements avoid the old max(180, ...) pile-up at x=180.
	var facing := float(player.get_child(0).get("facing")) if is_instance_valid(player) else 1.0
	var fractions := [0.88, 0.70, 0.52, 0.34, 0.16]
	var lane_y := [455.0, 475.0, 450.0, 470.0, 455.0]
	var spawn_index := 0
	for i in range(fractions.size()):
		var x := clampf(world_end * float(fractions[i]), 100.0, world_end - 100.0)
		var rival := _make_character(Vector2(x, lane_y[i]), Color.WHITE, true, 0)
		rival.set_meta("health", 2)
		rival.set_meta("attack_cooldown", 0.6 + float(spawn_index) * 0.35)
		rival.get_child(0).set("facing", -facing)
		add_child(rival)
		rivals.append(rival)
		spawn_index += 1



func _defeat_regular_rival(rival: CharacterBody2D) -> void:
	if not is_instance_valid(rival) or not rivals.has(rival):
		return
	if active_stage_id != "stage_two":
		stage_one_kill_count += 1
	rivals.erase(rival)
	rival.collision_layer = 0
	rival.collision_mask = 0
	rival.velocity = Vector2.ZERO
	if rival.get_child_count() > 0:
		var visual := rival.get_child(0)
		if visual.has_signal("death_animation_finished"):
			visual.connect(
				"death_animation_finished",
				Callable(self, "_on_regular_rival_death_animation_finished").bind(rival),
				CONNECT_ONE_SHOT
			)
		visual.call("play_death")
	else:
		# Defensive fallback for a malformed enemy with no visual child.
		rival.queue_free()
	_maybe_begin_davy_entrance()
	_maybe_begin_mattijuana_entrance()


func _on_regular_rival_death_animation_finished(rival: CharacterBody2D) -> void:
	# The visual emits only after all six Row 3 frames and the grounded hold.
	# Removing the body here keeps the sprite alive for the entire animation
	# without leaving a detached timer or callback behind at scene shutdown.
	if is_instance_valid(rival):
		rival.queue_free()


func _maybe_begin_davy_entrance() -> void:
	# Match Woodlawn Park: the final regular enemy's defeat, not player
	# position along the street, starts the boss entrance sequence.
	if current_street != "NEWLEAF CRESCENT":
		return
	if davy_boss_state != "inactive" or davy_boss_active or davy_boss_defeated:
		return
	if not rivals.is_empty():
		return
	_begin_davy_boss_encounter()


func _begin_davy_boss_encounter() -> void:
	if davy_boss_active or davy_boss_defeated or current_street != "NEWLEAF CRESCENT" or not rivals.is_empty():
		return
	davy_boss_active = true
	davy_boss_state = "entrance"
	davy_boss_health = 10
	davy_human_hits_since_knockdown = 0
	davy_boss_phase = 1
	davy_boss_attack_cooldown = 1.0
	if music_player != null:
		davy_saved_music_stream = music_player.stream
		davy_saved_music_position = music_player.get_playback_position()
		davy_saved_music_volume_db = music_player.volume_db
		music_player.stop()
		music_player.stream = DAVY_BOSS_MUSIC
		music_player.volume_db = DAVY_BOSS_MUSIC_VOLUME_DB
		music_player.play()
	_clear_touch_directions()
	player.velocity = Vector2.ZERO
	var boss := CharacterBody2D.new()
	boss.name = "DavyJonesMiniBoss"
	boss.position = Vector2(world_end - 185.0, 330.0)
	# Match the street depth immediately: Davy must render in front of the
	# atmospheric fog during his entrance and spoken introduction, not only
	# after the combat update begins.
	boss.z_index = clampi(roundi(boss.position.y), 0, 1024)
	boss.collision_layer = 4
	boss.collision_mask = 1
	# Match the regular fighter rendering setup so Davy's dialogue idle and
	# human movement sprites cannot inherit unintended tint/material settings.
	boss.light_mask = 1
	boss.use_parent_material = false
	boss.modulate = Color.WHITE
	boss.self_modulate = Color.WHITE
	var visual := Sprite2D.new()
	visual.set_script(DAVY_VISUAL)
	visual.light_mask = 1
	visual.use_parent_material = false
	visual.modulate = Color.WHITE
	visual.self_modulate = Color.WHITE
	visual.position = Vector2(0, -121)
	visual.scale = Vector2(0.72, 0.72)
	# Do not start the animation until the sprite is inside the scene tree.
	# Its _ready() captures this driveway offset as the registration baseline;
	# calling play_animation() before _ready() would reset the offset to (0, 0).
	boss.add_child(visual)
	var collision := CollisionShape2D.new()
	var shape := CapsuleShape2D.new()
	shape.radius = 31.0
	shape.height = 70.0
	collision.shape = shape
	collision.position = Vector2(0, -35.0)
	boss.add_child(collision)
	add_child(boss)
	# Keep Davy's boss meter in the screen HUD, not attached to his moving sprite.
	var boss_hud_layer := CanvasLayer.new()
	boss_hud_layer.name = "DavyBossHUDLayer"
	boss_hud_layer.layer = 40
	boss_hud_layer.visible = false
	add_child(boss_hud_layer)
	davy_boss_hud_layer = boss_hud_layer
	var bar := Node2D.new()
	bar.name = "DavyBossHealthHUD"
	bar.set_script(DAVY_HEALTH_BAR)
	bar.set("davy_hud_style", true)
	bar.set("boss_name", "DAVY JONES")
	boss_hud_layer.add_child(bar)
	davy_boss_health_bar = bar
	bar.call("update_health", davy_boss_health, davy_boss_phase, 10)
	davy_boss = boss
	davy_voice_player = AudioStreamPlayer.new()
	davy_voice_player.stream = DAVY_INTRO_VOICE
	davy_voice_player.volume_db = -1.5
	davy_voice_player.finished.connect(_on_davy_voice_finished)
	add_child(davy_voice_player)
	# Show the approved dialogue and start Davy's spoken line as he begins
	# walking down the driveway, while the boss theme is already playing.
	_show_davy_boss_intro()
	visual.call("play_animation", "entrance", 7.0, true)
	_update_character_depth_sorting()


func _davy_boss_visual_animation(name: String, fps: float, loop: bool) -> void:
	if is_instance_valid(davy_boss):
		davy_boss.get_child(0).call("play_animation", name, fps, loop)


func _show_davy_boss_intro() -> void:
	# Keep the spoken introduction and music ducking, without the old
	# on-screen mini-boss heading or dialogue panel.
	davy_boss_dialogue_layer = null
	if is_instance_valid(davy_voice_player):
		if is_instance_valid(music_player) and music_player.playing:
			music_player.volume_db = DAVY_DIALOGUE_MUSIC_VOLUME_DB
		davy_voice_player.play()


func _get_davy_entrance_clear_world_x(visual: Sprite2D) -> float:
	# The punch/shoot buttons are bottom-right anchored CanvasLayer controls.
	# Use their live screen rectangles rather than a fixed world coordinate.
	var controls_left := get_viewport_rect().size.x
	for action in ["attack", "fire_slingshot"]:
		var button := combat_touch_buttons.get(action) as Button
		if is_instance_valid(button) and button.visible:
			controls_left = minf(controls_left, button.get_global_rect().position.x)
	# Include the current camera zoom and sprite scale when reserving Davy's
	# half-width, then convert the safe screen coordinate back into world space.
	var visual_screen_width := visual.get_rect().size.x * absf(visual.get_global_transform_with_canvas().get_scale().x)
	var safe_screen_x := controls_left - visual_screen_width * 0.5 - 12.0
	var boss_screen_position := davy_boss.get_global_transform_with_canvas().origin
	var safe_world_position := get_viewport().get_canvas_transform().affine_inverse() * Vector2(safe_screen_x, boss_screen_position.y)
	return safe_world_position.x


func _set_davy_boss_boss_intro_finished(visual: Node2D) -> void:
	# The voice may finish before Davy has cleared the controls. Only reveal
	# the fight HUD once both the spoken line and entrance movement are done.
	if is_instance_valid(davy_voice_player) and davy_voice_player.playing:
		davy_boss_state = "dialogue"
		visual.call("play_animation", "human_idle", 2.4, true)
	else:
		davy_boss_state = "fight"
		visual.call("play_animation", "side_walk", 7.0, true)
		_set_davy_boss_hud_visible(true)


func _on_davy_voice_finished() -> void:
	if davy_boss_active and not davy_boss_defeated:
		if is_instance_valid(music_player):
			# Keep the boss theme running continuously; only restore its mix level.
			music_player.volume_db = DAVY_BOSS_MUSIC_VOLUME_DB
		if is_instance_valid(davy_boss_dialogue_layer):
			davy_boss_dialogue_layer.queue_free()
		davy_boss_dialogue_layer = null
		if davy_boss_state == "dialogue":
			# Resume the normal human locomotion cycle only when the spoken
			# introduction has finished and the actual fight is beginning.
			if is_instance_valid(davy_boss):
				davy_boss.get_child(0).call("play_animation", "side_walk", 7.0, true)
			davy_boss_state = "fight"
			_set_davy_boss_hud_visible(true)


func _set_davy_boss_hud_visible(visible: bool) -> void:
	if is_instance_valid(davy_boss_hud_layer):
		davy_boss_hud_layer.visible = visible


func _update_davy_boss(delta: float) -> void:
	if not davy_boss_active or not is_instance_valid(davy_boss):
		return
	var visual := davy_boss.get_child(0)
	if davy_boss_state == "entrance":
		# First reach Johnny's street-depth line while the spoken introduction
		# continues. The horizontal approach is a separate, screen-space phase.
		var street_y := player.position.y if is_instance_valid(player) else 475.0
		davy_boss.position.y = move_toward(davy_boss.position.y, street_y, 58.0 * delta)
		davy_boss.z_index = clampi(roundi(davy_boss.position.y), 0, 1024)
		var entrance_progress := clampf(inverse_lerp(330.0, street_y, davy_boss.position.y), 0.0, 1.0)
		visual.call("set_entrance_depth", entrance_progress)
		if davy_boss.position.y >= street_y - 0.5:
			davy_boss.position.y = street_y
			visual.set("flip_h", true)
			visual.call("play_animation", "side_walk", 7.0, true)
			davy_boss_state = "entrance_horizontal"
		return
	if davy_boss_state == "entrance_horizontal":
		# Stop just left of the right-side touch controls. Resolve the target
		# through the live camera transform so different viewport sizes and
		# camera offsets produce the same visible clearance.
		var safe_x := _get_davy_entrance_clear_world_x(visual)
		davy_boss.position.x = move_toward(davy_boss.position.x, safe_x, 58.0 * delta)
		davy_boss.z_index = clampi(roundi(davy_boss.position.y), 0, 1024)
		if absf(davy_boss.position.x - safe_x) <= 0.5:
			davy_boss.position.x = safe_x
			davy_boss.velocity = Vector2.ZERO
			davy_boss_state = "dialogue" if is_instance_valid(davy_voice_player) and davy_voice_player.playing else "fight"
			_set_davy_boss_boss_intro_finished(visual)
		return
	if davy_boss_state == "dialogue":
		# Dialogue completion is driven by the voice player's finished signal,
		# not a guessed timer, so the music stays ducked for the full spoken line.
		return
	if davy_boss_state == "octopus_defeat_transform":
		# Reverse the authored human-to-octopus strip so the final form visibly
		# retracts back into Davy before the human knockdown begins.
		if visual.call("is_animation_finished"):
			_begin_davy_death_fall(visual)
		return
	if davy_boss_state == "octopus_defeat_fall":
		# Pace the fall to the supplied death audio. Hold the final ground-impact
		# pose for at least one rendered frame and until the audio-finished signal.
		if visual.call("is_animation_finished"):
			if not davy_death_impact_frame_presented:
				davy_death_impact_frame_presented = true
				return
			if davy_death_audio_finished:
				_finish_davy_boss_encounter()
		return
	if davy_boss_state == "hit_reaction":
		if visual.call("is_animation_finished"):
			davy_boss_state = "fight"
			visual.call("play_animation", "side_walk", 7.0, true)
		return
	if davy_boss_state == "human_defeat_fall":
		# The final human-form hit must finish the complete authored fall/knockdown
		# sequence before the transformation animation is allowed to begin.
		if visual.call("is_animation_finished"):
			davy_boss_state = "transform"
			visual.call("play_animation", "transformation", 4.0, false)
		return
	if davy_boss_state == "transform":
		if visual.call("is_animation_finished"):
			davy_boss_phase = 2
			davy_boss_health = 12
			# Bridge through the authored front-facing octopus pose. It matches
			# the final transformation silhouette better than jumping straight
			# to the low, side-facing forward-walk cycle.
			visual.call("transition_to_animation", "octopus_transition", 1.0, true, 0.62)
			if is_instance_valid(davy_boss_health_bar):
				davy_boss_health_bar.call("update_health", davy_boss_health, davy_boss_phase, 12)
			davy_boss_handoff_timer = 0.82
			davy_boss_state = "handoff"
			_start_davy_boss_music(2)
		return
	if davy_boss_state == "handoff":
		davy_boss_handoff_timer = maxf(0.0, davy_boss_handoff_timer - delta)
		if davy_boss_handoff_timer <= 0.0:
			visual.call("play_animation", "octopus_walk", 7.0, true)
			davy_boss_state = "fight"
		return
	if davy_boss_state != "fight":
		return
	davy_boss_attack_cooldown = maxf(0.0, davy_boss_attack_cooldown - delta)
	davy_boss_attack_timer = maxf(0.0, davy_boss_attack_timer - delta)
	var dx := player.position.x - davy_boss.position.x
	var dy := player.position.y - davy_boss.position.y
	if davy_boss_attack_timer > 0.0:
		if davy_boss_attack_timer <= 0.22 and not davy_boss_attack_hit_done:
			davy_boss_attack_hit_done = true
			var boss_facing := -1.0 if bool(visual.get("flip_h")) else 1.0
			# A punch only connects in front of Davy and on the same depth lane.
			# The previous 82x32 world-pixel box reached players visibly above him.
			if absf(dx) <= 58.0 and absf(dy) <= 16.0 and signf(dx) == boss_facing:
				_hurt_player(davy_boss)
		return
	if visual.call("is_animation_finished"):
		visual.call("play_animation", "side_walk" if davy_boss_phase == 1 else "octopus_idle", 7.0, true)
	if absf(dx) <= 68.0 and absf(dy) <= 20.0:
		davy_boss.velocity = Vector2.ZERO
		if davy_boss_phase == 2 and String(visual.get("animation_name")) != "octopus_attack":
			visual.call("play_animation", "octopus_idle", 6.0, true)
		if davy_boss_attack_cooldown <= 0.0:
			davy_boss_attack_timer = 0.58
			davy_boss_attack_hit_done = false
			davy_boss_attack_cooldown = 1.35
			visual.call("play_animation", "human_attack" if davy_boss_phase == 1 else "octopus_attack", 10.0, false)
	else:
		var chase := Vector2(dx, dy)
		if absf(dx) <= 68.0:
			chase.x = 0.0
		if absf(dy) <= 20.0:
			chase.y = 0.0
		davy_boss.velocity = chase.normalized() * 29.0 if chase.length_squared() > 1.0 else Vector2.ZERO
		if davy_boss.velocity.length() > 1.0:
			if davy_boss_phase == 1:
				visual.call("play_animation", "side_walk", 7.0, true)
			else:
				var octopus_move := "octopus_walk"
				if davy_boss.velocity.y > 7.0:
					octopus_move = "octopus_walk_down"
				elif davy_boss.velocity.y < -7.0:
					octopus_move = "octopus_walk_up"
				visual.call("play_animation", octopus_move, 7.0, true)
	davy_boss.move_and_slide()
	if absf(dx) > 1.0:
		visual.set("flip_h", dx < 0.0)
	davy_boss.z_index = clampi(roundi(davy_boss.position.y), 0, 1024)



func _begin_davy_death_fall(visual: Node) -> void:
	davy_boss_state = "octopus_defeat_fall"
	davy_death_audio_finished = false
	davy_death_impact_frame_presented = false
	var audio_player := AudioStreamPlayer.new()
	audio_player.name = "DavyDeathAudio"
	audio_player.stream = DAVY_DEATH_AUDIO
	audio_player.finished.connect(_on_davy_death_audio_finished)
	add_child(audio_player)
	davy_death_audio_player = audio_player
	var audio_duration := DAVY_DEATH_AUDIO.get_length()
	var fall_frame_count := int(visual.call("get_animation_frame_count", "human_fall"))
	var fall_fps := 12.0
	if audio_duration > 0.0 and fall_frame_count > 0:
		# The animation completes after frame_count/fps seconds, aligning the
		# last authored prone pose with the death-audio endpoint.
		fall_fps = float(fall_frame_count) / audio_duration
	visual.call("play_animation", "human_fall", fall_fps, false)
	audio_player.play()


func _on_davy_death_audio_finished() -> void:
	davy_death_audio_finished = true


func _reset_davy_boss_state() -> void:
	if is_instance_valid(davy_boss):
		davy_boss.queue_free()
	davy_boss = null
	if is_instance_valid(davy_boss_dialogue_layer):
		davy_boss_dialogue_layer.queue_free()
	davy_boss_dialogue_layer = null
	if is_instance_valid(davy_voice_player):
		davy_voice_player.stop()
		davy_voice_player.queue_free()
	davy_voice_player = null
	if is_instance_valid(davy_death_audio_player):
		davy_death_audio_player.stop()
		davy_death_audio_player.queue_free()
	davy_death_audio_player = null
	davy_death_audio_finished = false
	davy_death_impact_frame_presented = false
	if is_instance_valid(davy_boss_hud_layer):
		davy_boss_hud_layer.queue_free()
	davy_boss_hud_layer = null
	davy_boss_health_bar = null
	davy_boss_active = false
	davy_boss_defeated = false
	davy_boss_state = "inactive"
	davy_boss_health = 10
	davy_human_hits_since_knockdown = 0
	davy_boss_phase = 1
	davy_boss_intro_timer = 0.0
	davy_boss_handoff_timer = 0.0
	davy_boss_attack_timer = 0.0
	davy_boss_attack_cooldown = 1.1
	davy_saved_music_stream = null
	davy_saved_music_position = 0.0
	davy_saved_music_volume_db = -15.0


func _finish_davy_boss_encounter() -> void:
	davy_boss_state = "defeated"
	davy_boss_active = false
	davy_boss_defeated = true
	if active_stage_id != "stage_two":
		stage_one_kill_count += 1
	if is_instance_valid(davy_boss):
		davy_boss.queue_free()
	davy_boss = null
	if is_instance_valid(davy_boss_hud_layer):
		davy_boss_hud_layer.queue_free()
	davy_boss_hud_layer = null
	davy_boss_health_bar = null
	if is_instance_valid(davy_boss_dialogue_layer):
		davy_boss_dialogue_layer.queue_free()
		davy_boss_dialogue_layer = null
	if is_instance_valid(davy_death_audio_player):
		davy_death_audio_player.queue_free()
	davy_death_audio_player = null
	_show_notice("DAVY JONES DEFEATED! THE SECRET PATHWAY IS OPEN!")
	_restore_davy_music_after_victory()



func _play_davy_victory_sting() -> void:
	if sfx_player == null:
		return
	var duration := 1.15
	var count := int(duration * MUSIC_RATE)
	var pcm := PackedByteArray()
	pcm.resize(count * 2)
	var notes := [523.25, 659.25, 783.99, 1046.5]
	for i in range(count):
		var time := float(i) / MUSIC_RATE
		var sample := 0.0
		for n in range(notes.size()):
			var onset := float(n) * 0.12
			if time >= onset:
				var local_time := time - onset
				var envelope := minf(1.0, local_time * 18.0) * exp(-local_time * 2.0)
				sample += sin(TAU * notes[n] * time) * envelope * 0.12
		pcm.encode_s16(i * 2, int(clampf(sample, -0.8, 0.8) * 32767.0))
	var sting := AudioStreamWAV.new()
	sting.format = AudioStreamWAV.FORMAT_16_BITS
	sting.mix_rate = MUSIC_RATE
	sting.stereo = false
	sting.data = pcm
	sfx_player.stream = sting
	sfx_player.play()


func _restore_davy_music_after_victory() -> void:
	await get_tree().create_timer(1.25).timeout
	if is_instance_valid(davy_voice_player):
		davy_voice_player.stop()
		davy_voice_player.queue_free()
		davy_voice_player = null
	if music_player != null and davy_saved_music_stream != null and game_started:
		music_player.stop()
		music_player.stream = davy_saved_music_stream
		music_player.volume_db = davy_saved_music_volume_db
		music_player.play(davy_saved_music_position)
	davy_saved_music_stream = null


func _start_davy_boss_music(_phase: int) -> void:
	# The uploaded boss theme runs continuously through both fight phases.
	# Phase changes must not restart or replace the selected track.
	if music_player == null:
		return
	if music_player.stream != DAVY_BOSS_MUSIC:
		music_player.stream = DAVY_BOSS_MUSIC
	if not music_player.playing:
		music_player.play()
	music_player.volume_db = DAVY_BOSS_MUSIC_VOLUME_DB


func _make_davy_boss_music(phase: int) -> AudioStreamWAV:
	# Original eight-second loop: distorted low power-chord riff, sub-bass,
	# punchy kick/snare and ticking hats. Phase two raises the riff for urgency.
	var roots := [55.0, 55.0, 65.41, 49.0] if phase == 1 else [65.41, 73.42, 55.0, 65.41]
	var duration := 8.0
	var total_samples := int(duration * MUSIC_RATE)
	var pcm := PackedByteArray()
	pcm.resize(total_samples * 2)
	for i in range(total_samples):
		var time := float(i) / MUSIC_RATE
		var beat := int(time / 0.5)
		var beat_phase := fposmod(time, 0.5)
		var root: float = roots[int(beat / 4) % roots.size()]
		var riff_step := int(time / 0.25) % 8
		var riff_gate := 1.0 if riff_step in [0, 1, 3, 4, 6] else 0.0
		var riff_frequency := root * (1.0 if riff_step % 4 != 3 else 1.5)
		var guitar_raw := sin(TAU * riff_frequency * time) + 0.52 * sin(TAU * riff_frequency * 2.0 * time) + 0.22 * sin(TAU * riff_frequency * 3.0 * time)
		var guitar := tanh(guitar_raw * 2.8) * 0.17 * riff_gate
		var bass := sin(TAU * (root * 0.5) * time) * 0.20
		var kick := 0.0
		if beat % 4 == 0 or beat % 4 == 2:
			var kick_env := exp(-beat_phase * 18.0)
			kick = sin(TAU * (82.0 - 34.0 * minf(beat_phase * 3.0, 1.0)) * time) * kick_env * 0.42
		var snare := 0.0
		if beat % 4 == 1 or beat % 4 == 3:
			var snare_env := exp(-beat_phase * 24.0)
			var noise := sin(float(i) * 12.9898) * sin(float(i) * 78.233)
			snare = noise * snare_env * 0.19
		var hat_phase := fposmod(time, 0.25)
		var hat := sin(float(i) * 91.7) * exp(-hat_phase * 75.0) * 0.035
		var sample := clampf(guitar + bass + kick + snare + hat, -0.92, 0.92)
		pcm.encode_s16(i * 2, int(sample * 32767.0))
	var stream := AudioStreamWAV.new()
	stream.format = AudioStreamWAV.FORMAT_16_BITS
	stream.mix_rate = MUSIC_RATE
	stream.stereo = false
	stream.data = pcm
	stream.loop_mode = AudioStreamWAV.LOOP_FORWARD
	stream.loop_begin = 0
	stream.loop_end = total_samples
	return stream


func _update_character_depth_sorting() -> void:
	# CharacterBody2D.position.y is the ground/feet anchor. A larger Y means
	# the character is farther down the street and must render in front.
	if is_instance_valid(player):
		player.z_index = clampi(roundi(player.position.y), 0, 1024)
	for rival in rivals:
		if is_instance_valid(rival):
			rival.z_index = clampi(roundi(rival.position.y), 0, 1024)

func _update_rivals(delta: float) -> void:
	if player == null:
		return
	var active_camera := get_viewport().get_camera_2d()
	var visible_world_rect := Rect2()
	if active_camera != null:
		var screen_center := active_camera.get_screen_center_position()
		var half_view_size := get_viewport_rect().size / (2.0 * active_camera.zoom)
		visible_world_rect = Rect2(screen_center - half_view_size, half_view_size * 2.0)
	for rival in rivals:
		if not is_instance_valid(rival):
			continue
		var visual := rival.get_child(0)
		# Enemies remain completely idle until their sprite reaches the camera view.
		# A small margin lets them activate as soon as their body begins to appear.
		var enemy_visible := active_camera == null or visible_world_rect.grow_individual(130.0, 50.0, 130.0, 50.0).has_point(rival.global_position)
		if not enemy_visible:
			rival.velocity = Vector2.ZERO
			rival.move_and_slide()
			visual.set("walking", false)
			continue
		rival.call("tick_fighter", delta)
		var dx := player.position.x - rival.position.x
		var dy := player.position.y - rival.position.y
		var cooldown := maxf(0.0, float(rival.get_meta("attack_cooldown", 0.0)) - delta)
		rival.set_meta("attack_cooldown", cooldown)
		var within_attack_range := absf(dx) <= 62.0 and absf(dy) <= 22.0
		if bool(rival.call("can_move")):
			if within_attack_range:
				rival.velocity = Vector2.ZERO
				if cooldown <= 0.0 and bool(rival.call("can_start_attack")):
					if bool(rival.call("begin_attack", 1, 0.14)):
						visual.call("play_headbutt")
						rival.set_meta("attack_cooldown", 1.55)
			else:
				# Once visible, opponents pursue John and correct street depth.
				var chase_vector := Vector2(dx, dy)
				if absf(dx) <= 62.0:
					chase_vector.x = 0.0
				if absf(dy) <= 22.0:
					chase_vector.y = 0.0
				rival.velocity = chase_vector.normalized() * 34.0 if chase_vector.length_squared() > 1.0 else Vector2.ZERO
		var previous_rival_position := rival.position
		rival.move_and_slide()
		var displacement := rival.position - previous_rival_position
		var rival_walking := rival.velocity.length() > 1.0 and bool(rival.call("can_move"))
		visual.set("walking", rival_walking)
		# Feed the complete 2D ground displacement so depth pursuit cannot leave
		# the walk cycle frozen. Scale only Stage One's animation travel: the
		# authored 24 px threshold and Stage Two's raw 175 px/s scroll stay intact.
		visual.call("advance_clown_walk_distance", displacement.length() * STAGE1_CLOWN_WALK_DISTANCE_SCALE)
		if absf(dx) > 1.0:
			visual.set("facing", signf(dx))
		if bool(rival.call("attack_window_active")) and not bool(rival.get("attack_hit_confirmed")):
			if absf(dx) <= 46.0 and absf(dy) <= 22.0:
				rival.call("mark_attack_hit")
				_hurt_player(rival)

func _make_character(at: Vector2, shirt: Color, rival: bool, rival_variant: int = 0) -> CharacterBody2D:
	var body := CharacterBody2D.new()
	body.set_script(FIGHTER_BASE)
	# Actors stay on the unlit character mask; environmental lights target mask 2.
	body.light_mask = 1
	body.use_parent_material = false
	body.position = at
	# Character bodies only collide with street obstacles, not one another.
	body.collision_layer = 4 if rival else 2
	body.collision_mask = 1
	var visual := Sprite2D.new()
	visual.set_script(CHARACTER_VISUAL)
	visual.light_mask = 1
	visual.use_parent_material = false
	visual.position = Vector2(0, -46)
	visual.scale = Vector2(0.5, 0.5)
	visual.set("is_rival", rival)
	visual.set("rival_variant", rival_variant)
	body.add_child(visual)
	var collision := CollisionShape2D.new()
	var shape := CapsuleShape2D.new()
	shape.radius = 20
	shape.height = 40
	collision.shape = shape
	collision.position = Vector2(0, -20)
	body.add_child(collision)
	return body

func _add_vehicle_obstacles() -> void:
	# These two fixed vehicle footprints belong exclusively to Newleaf.
	# Never create them on McRae, Leaside, or either Woodlawn street.
	if current_street != "NEWLEAF CRESCENT":
		return
	# Keep the blockers tight to the visible parked vehicles. Their lower
	# edges stop at y=412 so the player can walk along the road beneath them.
	var vehicles := [
		[676.0, 395.0, 100.0, 34.0],
		[1260.0, 395.0, 128.0, 34.0]
	]
	for vehicle in vehicles:
		var obstacle := StaticBody2D.new()
		obstacle.position = Vector2(float(vehicle[0]), float(vehicle[1]))
		obstacle.add_to_group("street_obstacles")
		var collision := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		shape.size = Vector2(float(vehicle[2]), float(vehicle[3]))
		collision.shape = shape
		obstacle.add_child(collision)
		add_child(obstacle)

func _clear_street_obstacles() -> void:
	# Remove collision bodies synchronously before installing another street.
	# queue_free() leaves them active until the end of the frame, which can
	# briefly create invisible walls during a street handoff or checkpoint load.
	for obstacle in get_tree().get_nodes_in_group("street_obstacles"):
		if not is_instance_valid(obstacle):
			continue
		var parent := obstacle.get_parent()
		if parent != null:
			parent.remove_child(obstacle)
		obstacle.free()


# Keep the two beat-'em-up movement axes independent. If two touch controls
# are pressed together, resolve to the stronger axis rather than drifting
# diagonally down the street while the player is trying to move forward.
func _resolve_player_direction(raw_direction: Vector2) -> Vector2:
	if absf(raw_direction.x) < 0.001 and absf(raw_direction.y) < 0.001:
		return Vector2.ZERO
	if absf(raw_direction.x) >= absf(raw_direction.y):
		return Vector2(signf(raw_direction.x), 0.0)
	return Vector2(0.0, signf(raw_direction.y))


func _play_stage2_one_shot(stream: AudioStream, player_name: String) -> AudioStreamPlayer:
	var one_shot := AudioStreamPlayer.new()
	one_shot.name = player_name
	one_shot.stream = stream
	one_shot.volume_db = 0.0
	one_shot.finished.connect(one_shot.queue_free)
	add_child(one_shot)
	one_shot.play()
	return one_shot


func _stop_stage2_driving_start_cue() -> void:
	if is_instance_valid(stage2_driving_start_cue_player):
		stage2_driving_start_cue_player.stop()
		stage2_driving_start_cue_player.queue_free()
	stage2_driving_start_cue_player = null


func _play_stage2_clown_impact_sound() -> void:
	if STAGE2_CLOWN_IMPACT_SOUNDS.is_empty():
		return
	# Randomize independently for each actual bumper collision only.
	var sound_index := randi_range(0, STAGE2_CLOWN_IMPACT_SOUNDS.size() - 1)
	_play_stage2_one_shot(STAGE2_CLOWN_IMPACT_SOUNDS[sound_index], "Stage2ClownImpactSFX")


func _start_stage2_driving_music() -> void:
	if is_instance_valid(stage2_driving_music_player):
		stage2_driving_music_player.stop()
		stage2_driving_music_player.queue_free()
	stage2_driving_music_player = AudioStreamPlayer.new()
	stage2_driving_music_player.name = "Stage2DrivingSoundtrack"
	stage2_driving_music_player.stream = STAGE2_DRIVING_MUSIC
	stage2_driving_music_player.volume_db = 0.0
	stage2_driving_music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(stage2_driving_music_player)
	stage2_driving_music_elapsed = 0.0
	stage2_driving_music_active = true
	stage2_driving_music_cinematic_timer_active = false
	stage2_driving_music_player.play()


func _stage2_get_active_road_panorama() -> Texture2D:
	if stage2_current_mission == 3:
		return STAGE2_SOUTH_PELHAM_DRIVING_IMAGE
	if stage2_current_mission == 2:
		return stage2_mission_two_panorama
	return stage2_blended_panorama


func _get_stage2_truck_lane_bounds(viewport_height: float) -> Vector2:
	# Restore the proven Build 1897 road-depth boundaries for all three missions.
	# The wheel-contact line starts at the asphalt midpoint; both limits retain
	# the original six-pixel inset from the road edges.
	var road_top_y := viewport_height * STAGE2_ROAD_TOP_RATIO
	var road_bottom_y := viewport_height * STAGE2_ROAD_BOTTOM_RATIO
	var road_center_y := (road_top_y + road_bottom_y) * 0.5
	var upper_wheel_stop_y := road_top_y + STAGE2_ROAD_EDGE_MARGIN
	# Mission Two's upper lane alone moves five percent higher; the lower
	# boundary and shared road-centre anchor remain unchanged.
	if stage2_current_mission == 2:
		upper_wheel_stop_y -= viewport_height * 0.05
	var lower_wheel_stop_y := road_bottom_y - STAGE2_ROAD_EDGE_MARGIN
	return Vector2(upper_wheel_stop_y - road_center_y, lower_wheel_stop_y - road_center_y)


func _stage2_vehicle_lanes_can_collide() -> bool:
	var police_lane := clampi(stage2_police_lane_index, 0, 2)
	var current_truck_lane := clampi(_stage2_lane_index_for_offset(stage2_drive_lane), 0, 2)
	if current_truck_lane == police_lane:
		return true
	if not stage2_drive_lane_shift_active:
		return false
	var shift_start_lane := clampi(_stage2_lane_index_for_offset(stage2_drive_lane_shift_start), 0, 2)
	var shift_target_lane := clampi(_stage2_lane_index_for_offset(stage2_drive_lane_target), 0, 2)
	return shift_start_lane == police_lane or shift_target_lane == police_lane


func _stage2_start_truck_lane_bump() -> void:
	if not is_instance_valid(stage2_truck_root) or stage2_truck_lane_bump_active:
		return
	stage2_truck_lane_bump_active = true
	stage2_truck_lane_bump_elapsed = 0.0
	stage2_truck_lane_bump_x_offset = 0.0
	# A rejected lane entry does not change lanes: keep the straight-driving art.
	_stage2_set_truck_animation("drive")
	_play_stage2_one_shot(STAGE2_CAR_COLLISION_SOUND, "Stage2CarCollisionSFX")


func _stage2_update_truck_lane_bump(delta: float) -> void:
	if not stage2_truck_lane_bump_active:
		return
	if not is_instance_valid(stage2_truck_root):
		stage2_truck_lane_bump_active = false
		stage2_truck_lane_bump_x_offset = 0.0
		return
	stage2_truck_lane_bump_elapsed = minf(stage2_truck_lane_bump_elapsed + maxf(delta, 0.0), STAGE2_TRUCK_LANE_BUMP_SECONDS)
	var progress := stage2_truck_lane_bump_elapsed / STAGE2_TRUCK_LANE_BUMP_SECONDS
	var next_offset := 0.0
	if progress < 0.5:
		next_offset = -STAGE2_TRUCK_LANE_BUMP_DISTANCE * _stage2_smootherstep(progress * 2.0)
	else:
		next_offset = -STAGE2_TRUCK_LANE_BUMP_DISTANCE * (1.0 - _stage2_smootherstep((progress - 0.5) * 2.0))
	stage2_truck_root.position.x += next_offset - stage2_truck_lane_bump_x_offset
	stage2_truck_lane_bump_x_offset = next_offset
	if progress >= 1.0:
		stage2_truck_lane_bump_active = false
		stage2_truck_lane_bump_x_offset = 0.0
		_stage2_set_truck_animation("drive")


func _stage2_swept_vehicle_footprints_overlap(previous_truck: Rect2, current_truck: Rect2, previous_police: Rect2, current_police: Rect2) -> bool:
	# Interpolate both vehicles at the same time fraction. Merging each vehicle's
	# entire path independently creates a false-positive cross-product of positions.
	const SWEEP_SAMPLE_COUNT := 12
	for sample_index in range(1, SWEEP_SAMPLE_COUNT + 1):
		var progress := float(sample_index) / float(SWEEP_SAMPLE_COUNT)
		var truck_at_sample := Rect2(previous_truck.position.lerp(current_truck.position, progress), previous_truck.size.lerp(current_truck.size, progress))
		var police_at_sample := Rect2(previous_police.position.lerp(current_police.position, progress), previous_police.size.lerp(current_police.size, progress))
		if truck_at_sample.grow(STAGE2_VEHICLE_CONTACT_BUFFER_PIXELS).intersects(police_at_sample):
			return true
	return false


func _stage2_swept_vehicle_footprints_overlap_horizontally(previous_truck: Rect2, current_truck: Rect2, previous_police: Rect2, current_police: Rect2) -> bool:
	# Lane-entry contact is a side-by-side event. Vertical alpha bounds can
	# disagree between the two authored chassis poses, so use synchronized
	# horizontal sweeps once the truck has visibly begun entering the police lane.
	const SWEEP_SAMPLE_COUNT := 12
	for sample_index in range(0, SWEEP_SAMPLE_COUNT + 1):
		var progress := float(sample_index) / float(SWEEP_SAMPLE_COUNT)
		var truck_at_sample := Rect2(previous_truck.position.lerp(current_truck.position, progress), previous_truck.size.lerp(current_truck.size, progress))
		var police_at_sample := Rect2(previous_police.position.lerp(current_police.position, progress), previous_police.size.lerp(current_police.size, progress))
		if truck_at_sample.grow(STAGE2_VEHICLE_CONTACT_BUFFER_PIXELS).position.x < police_at_sample.end.x and truck_at_sample.end.x > police_at_sample.position.x:
			return true
	return false


func _stage2_guard_vehicle_overlap(previous_truck: Rect2, previous_police: Rect2) -> void:
	if stage2_police_wrecked or stage2_truck_collision_recoil_active:
		return
	# During a confirmed post-pass RAM, allow the short approach to the authored
	# bumper window. A rounded interpolated-lane value must not veto the RAM;
	# the actual alpha-mask contact below still owns ordinary collision/recoil.
	if (
		stage2_truck_ram_intent_active
		and stage2_police_pass_completed
		and not stage2_passing_lock
		and stage2_drive_lane_shift_active
		and _stage2_lane_index_for_offset(stage2_drive_lane_target) == clampi(stage2_police_lane_index, 0, 2)
	):
		_stage2_apply_ram_damage_if_aligned()
		if stage2_police_wrecked:
			return
		var ram_chassis_overlap := _stage2_sprite_alpha_masks_overlap(
			stage2_truck_art,
			_stage2_get_truck_current_frame_texture(),
			stage2_police_sprite,
			_stage2_get_police_current_frame_texture()
		)
		if not ram_chassis_overlap:
			return
	# Sprite alpha-bound rectangles are taller than the usable lane gap. Do
	# not treat their vertical overlap as contact when the vehicles occupy
	# different lanes. During a lane transition, retain collision checking if
	# either endpoint of that transition is the police car's lane.
	if not _stage2_vehicle_lanes_can_collide():
		if not stage2_drive_lane_shift_active and not stage2_truck_lane_bump_active:
			stage2_last_safe_truck_lane_index = clampi(stage2_truck_lane_index, 0, 2)
		return
	# During lane entry, use actual opaque chassis/tire pixels rather than the
	# merged alpha-bound rectangles. The collision path is symmetric for up/down.
	var lane_entry_horizontal_contact := false
	if stage2_drive_lane_shift_active:
		var police_lane := clampi(stage2_police_lane_index, 0, 2)
		var shift_target_lane := clampi(_stage2_lane_index_for_offset(stage2_drive_lane_target), 0, 2)
		if shift_target_lane == police_lane:
			var shift_distance := stage2_drive_lane_target - stage2_drive_lane_shift_start
			var shift_progress := absf(stage2_drive_lane - stage2_drive_lane_shift_start) / maxf(absf(shift_distance), 0.001)
			# Test the actual visible chassis and tire alpha masks at every point
			# in their current transforms. No lane-direction-specific threshold or
			# horizontal-only overlap: recoil starts on the first opaque-pixel touch.
			if shift_progress > 0.0:
				lane_entry_horizontal_contact = _stage2_vehicle_alpha_masks_overlap()
	var current_truck := _stage2_get_truck_vehicle_footprint()
	var current_police := _stage2_get_police_vehicle_footprint()
	if current_truck.size == Vector2.ZERO or current_police.size == Vector2.ZERO:
		return
	var current_overlap := false
	var swept_overlap := false
	if stage2_drive_lane_shift_active:
		# Reuse the exact chassis/tire alpha result calculated above; no padded
		# rectangle or second independent approximation decides lane-entry contact.
		current_overlap = lane_entry_horizontal_contact
	else:
		current_overlap = current_truck.intersects(current_police)
		if previous_truck.size != Vector2.ZERO and previous_police.size != Vector2.ZERO:
			swept_overlap = _stage2_swept_vehicle_footprints_overlap(previous_truck, current_truck, previous_police, current_police)
	if not current_overlap and not swept_overlap and not lane_entry_horizontal_contact:
		if not stage2_drive_lane_shift_active and not stage2_truck_lane_bump_active:
			stage2_last_safe_truck_lane_index = clampi(stage2_truck_lane_index, 0, 2)
		return

	# Reverse the lane movement from its actual contact point instead of
	# snapping to the safe lane and layering a separate horizontal bump on top.
	# The same eased lane interpolation now carries both the attempted swerve
	# and its recoil, keeping chassis pose and wheel pivots synchronized.
	var safe_lane := clampi(stage2_last_safe_truck_lane_index, 0, 2)
	if safe_lane == stage2_police_lane_index:
		safe_lane = 0 if stage2_police_lane_index != 0 else 2
	var safe_offset := _stage2_lane_offset_for_index(safe_lane)
	stage2_drive_lane_shift_start = stage2_drive_lane
	stage2_drive_lane_target = safe_offset
	stage2_drive_lane_shift_elapsed = 0.0
	stage2_drive_lane_shift_active = true
	stage2_truck_collision_recoil_active = true
	stage2_truck_lane_index = safe_lane
	stage2_last_safe_truck_lane_index = safe_lane
	_play_stage2_one_shot(STAGE2_CAR_COLLISION_SOUND, "Stage2CarCollisionSFX")


func _stage2_should_keep_truck_in_front_of_police(truck_bounds: Rect2, police_bounds: Rect2, shifting_up: bool) -> bool:
	if not shifting_up or truck_bounds.size == Vector2.ZERO or police_bounds.size == Vector2.ZERO:
		return false
	return truck_bounds.position.x < police_bounds.end.x and truck_bounds.end.x > police_bounds.position.x


func _stage2_truck_front_depth_index(police_root_depth: int) -> int:
	# Police wheels are two relative CanvasItem depth steps below their root
	# (AnimatedSprite2D + wheel Sprite2D). Put the truck root two steps ahead so
	# even its chassis outranks the police wheels, not merely the police chassis.
	return police_root_depth + 2


func _stage2_preserve_truck_depth_order_during_upward_pass() -> void:
	if stage2_police_wrecked:
		return
	if not is_instance_valid(stage2_truck_root) or not is_instance_valid(stage2_police_root):
		return
	var truck_bounds := _stage2_get_truck_vehicle_footprint()
	var police_bounds := _stage2_get_police_vehicle_footprint()
	# Collision handling reverses the lane target as soon as contact is detected.
	# Keep the truck in front while recoil still overlaps the police; otherwise
	# ordinary Y sorting draws the police wheels over the truck during recoil.
	if stage2_truck_collision_recoil_active:
		_stage2_apply_collision_recoil_depth_order(truck_bounds, police_bounds)
		return
	if not stage2_drive_lane_shift_active:
		return
	var start_lane := _stage2_lane_index_for_offset(stage2_drive_lane_shift_start)
	var target_lane := _stage2_lane_index_for_offset(stage2_drive_lane_target)
	if target_lane >= start_lane or target_lane != clampi(stage2_police_lane_index, 0, 2):
		return
	# Apply the temporary depth override from the first upward-shift frame.
	if _stage2_should_keep_truck_in_front_of_police(truck_bounds, police_bounds, true):
		stage2_truck_root.z_index = maxi(stage2_truck_root.z_index, _stage2_truck_front_depth_index(stage2_police_root.z_index))


func _stage2_apply_collision_recoil_depth_order(truck_bounds: Rect2, police_bounds: Rect2) -> void:
	if not stage2_truck_collision_recoil_active:
		return
	if not is_instance_valid(stage2_truck_root) or not is_instance_valid(stage2_police_root):
		return
	if _stage2_vehicle_footprints_overlap_horizontally(truck_bounds, police_bounds):
		stage2_truck_root.z_index = maxi(stage2_truck_root.z_index, _stage2_truck_front_depth_index(stage2_police_root.z_index))

func _stage2_log_collision_guard_state(label: String) -> void:
	if not OS.is_debug_build():
		return
	var truck_z := stage2_truck_root.z_index if is_instance_valid(stage2_truck_root) else -99999
	var police_z := stage2_police_root.z_index if is_instance_valid(stage2_police_root) else -99999
	print("[STAGE2_COLLISION] %s truck_lane=%d drive_lane=%.3f shift_active=%s shift_start=%.3f shift_target=%.3f police_lane=%d police_phase=%s recoil=%s ram_intent=%s truck_z=%d police_z=%d" % [label, stage2_truck_lane_index, stage2_drive_lane, str(stage2_drive_lane_shift_active), stage2_drive_lane_shift_start, stage2_drive_lane_target, stage2_police_lane_index, str(stage2_police_phase), str(stage2_truck_collision_recoil_active), str(stage2_truck_ram_intent_active), truck_z, police_z])


func _stage2_vehicle_footprints_overlap_horizontally(truck_bounds: Rect2, police_bounds: Rect2) -> bool:
	if truck_bounds.size == Vector2.ZERO or police_bounds.size == Vector2.ZERO:
		return false
	return truck_bounds.position.x < police_bounds.end.x and truck_bounds.end.x > police_bounds.position.x


func _request_stage2_truck_lane_shift(action: String) -> void:
	if not stage2_driving_active or stage2_drive_exit_started or stage2_drive_lane_shift_active or stage2_truck_lane_bump_active or not is_instance_valid(stage2_truck_root):
		return
	if action not in ["move_up", "move_down", "ram_up", "ram_down"]:
		return
	var current_lane_index := _stage2_lane_index_for_offset(stage2_drive_lane)
	var moving_up := action in ["move_up", "ram_up"]
	var requested_lane_index := current_lane_index - 1 if moving_up else current_lane_index + 1
	if requested_lane_index < 0 or requested_lane_index > 2:
		return
	if not _stage2_can_truck_enter_lane(requested_lane_index, current_lane_index):
		var police_is_passing := _stage2_police_is_passing_truck()
		_stage2_start_truck_lane_bump()
		if police_is_passing:
			# Show the directional swerve cell during the existing brief bump
			# response. Bump completion restores drive art; lane eligibility and
			# all collision/RAM state remain unchanged.
			if moving_up:
				_set_stage2_truck_steering_animation(1.0, 0.0)
			else:
				_set_stage2_truck_steering_animation(0.0, 1.0)
		return
	stage2_drive_lane_shift_start = stage2_drive_lane
	stage2_drive_lane_target = _stage2_lane_offset_for_index(requested_lane_index)
	stage2_drive_lane_shift_elapsed = 0.0
	stage2_drive_lane_shift_active = true
	var police_was_wrecked_before_shift := stage2_police_wrecked
	if action in ["ram_up", "ram_down"]:
		_stage2_on_right_ram_swerve(requested_lane_index)
	else:
		_stage2_on_left_evade_shift(requested_lane_index)
	# A RAM aimed at an aligned police car is expected to hit during the
	# swerve, so reserve its audio for the collision. All non-impact lane
	# changes start the tire screech as the transition begins.
	var ram_hit_expected := (
		action in ["ram_up", "ram_down"]
		and stage2_truck_ram_intent_active
		and stage2_truck_lane_index == stage2_police_lane_index
	)
	var alongside_police_contact_expected := (
		requested_lane_index == stage2_police_lane_index
		and not stage2_police_wrecked
		and not _stage2_police_is_behind_truck()
		and not _stage2_police_has_fully_cleared_truck()
	)
	if police_was_wrecked_before_shift or (not stage2_police_wrecked and not ram_hit_expected and not alongside_police_contact_expected):
		_play_stage2_one_shot(STAGE2_TIRE_SCREECH_SOUND, "Stage2TireScreechSFX")
	if moving_up:
		_set_stage2_truck_steering_animation(1.0, 0.0)
	else:
		_set_stage2_truck_steering_animation(0.0, 1.0)



func _is_stage2_truck_fully_offscreen(viewport_width: float) -> bool:
	if not is_instance_valid(stage2_truck_root) or not is_instance_valid(stage2_truck_art):
		return false
	# SpriteFrames exposes the actual cropped AtlasTexture used by the
	# currently displayed animation frame. AnimatedSprite2D has no get_rect().
	var frame_texture: Texture2D = stage2_truck_art.texture
	if frame_texture == null:
		return false
	var frame_size: Vector2 = frame_texture.get_size()
	# The truck sprite is centred; account for the current frame's width and
	# horizontal scale so the transition waits until its left edge clears screen.
	var scaled_half_width: float = frame_size.x * absf(stage2_truck_art.scale.x) * 0.5
	var truck_left_edge: float = stage2_truck_root.position.x + stage2_truck_art.position.x - scaled_half_width
	return truck_left_edge >= viewport_width + 4.0


func _physics_process(delta: float) -> void:
	if stage2_driving_active:
		var previous_truck_footprint := _stage2_get_truck_vehicle_footprint()
		var previous_police_footprint := _stage2_get_police_vehicle_footprint()
		_stage2_update_truck_visual(delta)
		_stage2_update_truck_lane_bump(delta)
		var viewport := get_viewport_rect().size
		stage2_drive_scroll_delta = 0.0
		if is_instance_valid(stage2_truck_root):
			if stage2_drive_exit_started:
				# The panorama is now fixed at its final edge; let the truck carry
				# on under its own momentum until almost all of it has left screen.
				stage2_truck_root.position.x += 530.0 * delta
				_stage2_update_ram_lunge(delta)
				_stage2_enforce_police_lane_invariant()
				stage2_truck_root.position.y = _stage2_ground_contact_y(stage2_truck_lane_index, stage2_drive_lane) - STAGE2_TRUCK_WHEEL_CONTACT_Y
				stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)
				# Both axle wheels inherit the truck root transform.
				if _is_stage2_truck_fully_offscreen(viewport.x):
					# Do not cut off a final collision's authored death animation.
					var clown_death_still_playing := false
					for encounter in stage2_drive_clowns:
						if bool(encounter.get("hit", false)):
							clown_death_still_playing = true
							break
					if not clown_death_still_playing:
						queue_redraw()
						_finish_stage2_driving_sequence()
						return
			else:
				if Input.is_action_just_pressed("move_up"):
					_request_stage2_truck_lane_shift("move_up")
				elif Input.is_action_just_pressed("move_down"):
					_request_stage2_truck_lane_shift("move_down")
				elif Input.is_action_just_pressed("ram_up"):
					_request_stage2_truck_lane_shift("ram_up")
				elif Input.is_action_just_pressed("ram_down"):
					_request_stage2_truck_lane_shift("ram_down")
				if stage2_drive_lane_shift_active:
					stage2_drive_lane_shift_elapsed = minf(stage2_drive_lane_shift_elapsed + delta, STAGE2_TRUCK_LANE_SHIFT_SECONDS)
					var turn_progress := clampf(stage2_drive_lane_shift_elapsed / STAGE2_TRUCK_LANE_SHIFT_SECONDS, 0.0, 1.0)
					var eased_progress := _stage2_smootherstep(turn_progress)
					stage2_drive_lane = lerpf(stage2_drive_lane_shift_start, stage2_drive_lane_target, eased_progress)
					if turn_progress >= 1.0:
						_complete_stage2_truck_lane_shift()
				_stage2_enforce_police_lane_invariant()
				stage2_truck_root.position.y = _stage2_ground_contact_y(stage2_truck_lane_index, stage2_drive_lane) - STAGE2_TRUCK_WHEEL_CONTACT_Y
				stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)
				# Independent axle-pivot wheels inherit the chassis/root lane transform.
				var previous_drive_scroll := stage2_drive_scroll
				var frame_drive_speed := _get_stage2_drive_speed_for_frame(delta)
				stage2_drive_scroll += frame_drive_speed * delta
				var panorama_width := viewport.y * float(stage2_blended_panorama.get_width()) / float(stage2_blended_panorama.get_height()) if stage2_blended_panorama != null else 0.0
				var road_end_scroll := maxf(0.0, panorama_width - viewport.x)
				if stage2_drive_scroll >= road_end_scroll:
					# Do not freeze a directional RAM halfway through its outbound
					# swerve or return just because the panorama reached its edge.
					if not stage2_drive_lane_shift_active:
						stage2_drive_scroll = road_end_scroll
						stage2_drive_exit_started = true
					else:
						stage2_drive_scroll = minf(stage2_drive_scroll, maxf(0.0, road_end_scroll - 1.0))
				stage2_drive_scroll_delta = maxf(0.0, stage2_drive_scroll - previous_drive_scroll)
		if is_instance_valid(stage2_truck_root):
			_stage2_enforce_police_lane_invariant()
			stage2_truck_root.position.y = _stage2_ground_contact_y(stage2_truck_lane_index, stage2_drive_lane) - STAGE2_TRUCK_WHEEL_CONTACT_Y
			stage2_truck_root.z_index = clampi(roundi(stage2_truck_root.position.y + STAGE2_TRUCK_WHEEL_CONTACT_Y), -4096, 4096)
		_update_stage2_drive_clowns(delta, stage2_drive_scroll_delta)
		_update_stage2_police_encounter(delta)
		if OS.is_debug_build():
			_stage2_log_collision_guard_state("PRE_GUARD")
		_stage2_guard_vehicle_overlap(previous_truck_footprint, previous_police_footprint)
		if not stage2_police_wrecked and is_instance_valid(stage2_truck_root):
			_stage2_enforce_police_lane_invariant()
		# Depth arbitration must be last: the invariant above repositions the roots
		# and recalculates their ordinary Y-sorted z_index values. Re-apply the
		# symmetric pass/recoil override only after that final invariant write.
		_stage2_preserve_truck_depth_order_during_upward_pass()
		if OS.is_debug_build():
			_stage2_log_collision_guard_state("POST_GUARD")
		queue_redraw()
		return
	if not game_started or player == null or street_transition_active or game_over_pending:
		return
	if mattijuana_boss_active and mattijuana_boss_state in ["entrance", "dialogue"]:
		player.velocity = Vector2.ZERO
		player.move_and_slide()
		return
	player.call("tick_fighter", delta)
	if player_recovery_active:
		player_recovery_timer = maxf(0.0, player_recovery_timer - delta)
		if player_recovery_timer <= 0.0:
			# End the movement/attack lockout exactly when Johnny finishes his
			# 2.4-second get-up animation. The remaining three seconds are active
			# gameplay with flashing and full damage immunity.
			player_recovery_active = false
			_reset_player_health()
			player_recovery_pulse_timer = 3.0
			_save_game()
	player_recovery_pulse_timer = maxf(0.0, player_recovery_pulse_timer - delta)
	combo_timer = maxf(0.0, combo_timer - delta)
	if combo_timer <= 0.0:
		combo_step = 0
	var move_right := maxf(Input.get_action_strength("move_right"), _touch_direction_strength("move_right"))
	var move_left := maxf(Input.get_action_strength("move_left"), _touch_direction_strength("move_left"))
	var move_down := maxf(Input.get_action_strength("move_down"), _touch_direction_strength("move_down"))
	var move_up := maxf(Input.get_action_strength("move_up"), _touch_direction_strength("move_up"))
	var raw_direction := Vector2(move_right - move_left, move_down - move_up)
	var direction := _resolve_player_direction(raw_direction)
	if davy_boss_active and davy_boss_state != "fight":
		direction = Vector2.ZERO
	if player_recovery_active:
		direction = Vector2.ZERO
	if bool(player.call("can_move")) and not player_recovery_active:
		# A complete house-to-corner walk should take roughly 24 seconds.
		player.velocity = direction * 76.0
	else:
		player.velocity = Vector2.ZERO
	var previous_player_x := player.position.x
	player.move_and_slide()
	var actual_horizontal_travel := absf(player.position.x - previous_player_x)
	player.position.x = clampf(player.position.x, 40.0, world_end - 45.0)
	if current_street == "LEASIDE DRIVE" and player.position.x >= world_end - 45.0:
		_begin_mcrae_transition()
		return
	if current_street == "McRAE DRIVE" and player.position.x <= 42.0:
		_begin_newleaf_transition()
		return
		return
	if current_street == "NEWLEAF CRESCENT" and player.position.x >= world_end - 45.0:
		if not davy_boss_defeated:
			player.position.x = world_end - 46.0
			return
		_begin_woodlawn_park_transition()
		return
	if current_street == "WOODLAWN PARK" and player.position.x <= 42.0:
		_begin_woodlawn_playground_transition()
		return
	# Enforce the curb line after collision resolution, and cancel any remaining
	# upward velocity at the limit so input cannot push David through the edge.
	player.position.y = clampf(player.position.y, PLAYER_DEPTH_MIN, PLAYER_DEPTH_MAX)
	if player.position.y <= PLAYER_DEPTH_MIN + 0.01 and player.velocity.y < 0.0:
		player.velocity.y = 0.0
	var visual := player.get_child(0)
	var actual_velocity: Vector2 = player.get_real_velocity()
	var moving := actual_velocity.length() > 1.0 and bool(player.call("can_move"))
	visual.set("walking", moving)
	if absf(direction.x) > 0.1 and moving:
		visual.set("depth_direction", 0.0)
		visual.set("facing", 1.0 if direction.x > 0.0 else -1.0)
	elif absf(direction.y) > 0.1 and moving:
		visual.set("depth_direction", 1.0 if direction.y > 0.0 else -1.0)
	var side_motion := moving and absf(direction.x) > 0.1 and absf(float(visual.get("depth_direction"))) <= 0.25
	visual.call("set_side_walk_motion", actual_horizontal_travel, delta, side_motion)
	player_invulnerable = maxf(0.0, player_invulnerable - delta)
	if player_recovery_pulse_timer > 0.0:
		visual.modulate = Color(1.0, 1.0, 1.0, 0.28) if int(Time.get_ticks_msec() / 120) % 2 == 0 else Color.WHITE
	else:
		visual.modulate = Color.WHITE

	if not player_recovery_active and bool(player.call("attack_window_active")) and not bool(player.get("attack_hit_confirmed")):
		_resolve_player_attack()
	attack_cooldown = maxf(0.0, attack_cooldown - delta)
	if not player_recovery_active and Input.is_action_just_pressed("attack"):
		_try_punch()
	if not player_recovery_active and Input.is_action_just_pressed("fire_slingshot"):
		_try_fire_slingshot()
	_update_slingshot_pickup()
	_update_baggy_pickup()
	_update_brick_coke_pickup()
	_update_slingshot_projectiles(delta)
	_update_rivals(delta)
	_update_davy_boss(delta)
	_update_mattijuana_boss(delta)
	_update_location()
	_update_character_depth_sorting()
	save_timer += delta
	if save_timer >= 3.0:
		save_timer = 0.0
		_save_game()
	if notice_timer > 0.0:
		notice_timer -= delta
		if notice_timer <= 0.0:
			notice_label.text = ""

func _update_health_display() -> void:
	if health_label == null or not is_instance_valid(health_label):
		return
	health_label.set("health", clampi(player_health, 0, 6 if player_bonus_heart else 5))
	health_label.set("bonus_heart", player_bonus_heart)
	health_label.set("lives", clampi(player_lives, 0, 99))
	health_label.queue_redraw()

func _apply_baggy_powerup_effect() -> void:
	# Damaged players return to the standard five hearts; only a full five-heart
	# meter earns the extra heart at the left edge of the HUD.
	if player_health < 5:
		player_health = 5
		player_bonus_heart = false
	elif player_health == 5:
		player_health = 6
		player_bonus_heart = true
	_update_health_display()

func _consume_player_heart() -> void:
	player_health = maxi(0, player_health - 1)
	# The bonus heart is always the first heart lost. Once it is gone, the
	# ordinary five-heart meter returns to its normal width and position.
	if player_bonus_heart and player_health < 6:
		player_bonus_heart = false
	_update_health_display()

func _reset_player_health() -> void:
	player_health = 5
	player_bonus_heart = false
	_update_health_display()

func _lose_life_or_end_run() -> bool:
	# Every exhausted heart set consumes exactly one life and earns the
	# standard fall-and-recovery. This includes the transition from one life
	# to zero: Johnny gets one final, fully restored heart set at zero lives.
	# Only exhausting that final set while already at zero ends the run.
	if player_lives <= 0:
		game_over_pending = true
		return false
	player_lives -= 1
	player_bonus_heart = false
	_update_health_display()
	_save_game()
	return true

func _trigger_hitstop() -> void:
	if hitstop_active:
		return
	hitstop_active = true
	Engine.time_scale = 0.05
	await get_tree().create_timer(0.04, true, false, true).timeout
	Engine.time_scale = 1.0
	hitstop_active = false

func _hurt_player(source: Node2D) -> void:
	if player_invulnerable > 0.0 or player_recovery_active or game_over_pending:
		return
	# Play the dedicated player-hit sound only for a hit accepted by the
	# existing damage/invulnerability gate. Keep it independent of other SFX
	# so fatal-hit audio and unrelated sound effects remain untouched.
	if player_damage_player != null:
		player_damage_player.stop()
		player_damage_player.stream = PLAYER_DAMAGE_SOUND
		player_damage_player.play()
	_trigger_hitstop()
	_consume_player_heart()
	# The recovery pose is directional: Johnny falls behind himself, away
	# from the direction his face is pointing, regardless of enemy placement.
	var facing := signf(float(player.get_child(0).get("facing")))
	if facing == 0.0:
		facing = 1.0
	var knockback := -facing
	if player_health <= 0:
		if not _lose_life_or_end_run():
			# The fourth exhausted heart set is the actual game-over: play the
			# supplied fatal-hit sound, then stop the existing fall animation
			# on its landed frame instead of allowing its get-up poses to play.
			player_recovery_active = true
			player.velocity = Vector2.ZERO
			player.call("receive_hit", Vector2.ZERO, true)
			if sfx_player != null:
				sfx_player.stop()
				sfx_player.stream = DEATH_SOUND
				sfx_player.volume_db = -3.0
				sfx_player.play()
			player.get_child(0).call("play_death_fall")
			_save_game()
			_show_death_screen_after_fall()
			return
		# Each of the first three depleted heart sets consumes one life, then
		# uses the complete existing fall-and-recovery animation before refilling.
		_play_sfx(110.0, 0.13, 0.18)
		player_recovery_active = true
		# Keep Johnny locked only for the duration of the authored get-up
		# animation. Invulnerability spans that animation plus three full
		# seconds of flashing, mobile and attack-capable gameplay afterward.
		player_recovery_timer = 2.40
		player_recovery_pulse_timer = 0.0
		player_invulnerable = 5.40
		player.velocity = Vector2.ZERO
		player.call("receive_hit", Vector2.ZERO, true)
		player.position.x = clampf(player.position.x + knockback * 42.0, 40.0, world_end - 45.0)
		player.get_child(0).call("play_death_recovery")
		_show_notice("JOHN'S DOWN! GET BACK UP!")
		_save_game()
		return
	# Ordinary damage only removes a heart and grants brief invulnerability.
	# Do not enter FighterBase.HURT, apply knockback, or play a hit animation:
	# Johnny keeps his current movement and can continue attacking immediately.
	_play_sfx(110.0, 0.13, 0.18)
	player_invulnerable = 0.85
	# Ordinary enemy hits do not interrupt locomotion or combat input.

func _show_death_screen_after_fall() -> void:
	# The four-pose fatal fall takes 1.05 seconds to reach its landed pose.
	# Use an unscaled timer so hit-stop cannot shorten or delay the presentation.
	await get_tree().create_timer(1.25, true, false, true).timeout
	if not is_inside_tree() or not game_over_pending:
		return
	_show_death_screen()

func _show_death_screen() -> void:
	# The boss HUD belongs exclusively to the active boss arena. Hide it
	# immediately on death, before the continue screen or map can be shown.
	if is_instance_valid(mattijuana_boss_hud_layer):
		mattijuana_boss_hud_layer.visible = false
	if death_layer != null:
		death_layer.queue_free()
	death_layer = CanvasLayer.new()
	death_layer.name = "DeathScreen"
	death_layer.layer = 40
	add_child(death_layer)
	if music_player != null:
		music_player.stop()
		music_player.queue_free()
	music_player = AudioStreamPlayer.new()
	music_player.stream = DEATH_SCREEN_MUSIC
	music_player.volume_db = -30.0
	add_child(music_player)
	music_player.finished.connect(func() -> void:
		if is_instance_valid(death_layer) and game_over_pending:
			music_player.play()
	)
	music_player.play()
	create_tween().tween_property(music_player, "volume_db", -15.0, 1.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)
	var artwork := TextureRect.new()
	artwork.texture = DEATH_SCREEN_IMAGE
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_SCALE
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	death_layer.add_child(artwork)

	# Fade up from black after Johnny has landed so the artwork eases into view.
	var fade_cover := ColorRect.new()
	fade_cover.name = "DeathScreenFadeCover"
	fade_cover.color = Color.BLACK
	fade_cover.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade_cover.mouse_filter = Control.MOUSE_FILTER_IGNORE
	death_layer.add_child(fade_cover)
	var fade_tween := create_tween()
	fade_tween.tween_property(fade_cover, "modulate:a", 0.0, 2.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	# Invisible hit areas sit directly over the YES and NO buttons in the
	# supplied artwork; the image itself provides all visible button styling.
	var yes_button := _make_title_hitbox(0.525, 0.735, 0.750, 0.935)
	yes_button.name = "DeathScreenYesHitbox"
	yes_button.pressed.connect(_resurrect_to_mission_select)
	death_layer.add_child(yes_button)
	var no_button := _make_title_hitbox(0.765, 0.735, 0.980, 0.935)
	no_button.name = "DeathScreenNoHitbox"
	no_button.pressed.connect(_return_to_title_from_death)
	death_layer.add_child(no_button)

func _clear_gameplay_for_menu() -> void:
	_reset_davy_boss_state()
	# Continue after game-over must discard the previous boss instance and
	# entrance/combat state before the checkpoint map can start a new run.
	_clear_mattijuana_encounter(true)
	game_started = false
	street_transition_active = false
	player_recovery_active = false
	if player != null and is_instance_valid(player):
		remove_child(player)
		player.free()
	player = null
	for rival in rivals:
		if is_instance_valid(rival):
			remove_child(rival)
			rival.free()
	rivals.clear()
	_clear_street_obstacles()
	if hud != null:
		hud.queue_free()
		hud = null
	health_label = null
	notice_label = null
	if splash_layer != null:
		splash_layer.queue_free()
		splash_layer = null
	if music_player != null:
		music_player.stop()

func _resurrect_to_mission_select() -> void:
	if not game_over_pending:
		return
	_clear_gameplay_for_menu()
	# Start a new run from the selected checkpoint with all three lives,
	# while preserving the save slot's unlocked checkpoints and inventory.
	resurrection_restart_pending = true
	game_over_pending = false
	if death_layer != null:
		death_layer.queue_free()
		death_layer = null
	_show_map_screen()

func _return_to_title_from_death() -> void:
	if not game_over_pending:
		return
	_clear_gameplay_for_menu()
	game_over_pending = false
	if death_layer != null:
		death_layer.queue_free()
		death_layer = null
	if music_player != null:
		music_player.queue_free()
		music_player = null
	_start_title_music()
	_show_title()

func _try_punch() -> void:
	if attack_cooldown > 0.0 or not bool(player.call("can_start_attack")):
		return
	combo_step = 1 if combo_timer <= 0.0 or combo_step >= 3 else combo_step + 1
	combo_timer = 0.72
	attack_cooldown = 0.18
	if not bool(player.call("begin_attack", combo_step)):
		return
	_play_sfx(165.0 if combo_step < 3 else 205.0, 0.08, 0.16)
	player.get_child(0).call("play_punch", combo_step)

func _resolve_player_attack() -> void:
	var facing := float(player.get_child(0).get("facing"))
	var reach := 78.0 if int(player.get("combo_step")) < 3 else 90.0
	for rival in rivals:
		if not is_instance_valid(rival) or not bool(rival.call("can_start_attack")):
			continue
		var dx := rival.position.x - player.position.x
		if absf(dx) <= reach and absf(rival.position.y - player.position.y) <= 14.0 and signf(dx) == facing:
			player.call("mark_attack_hit")
			var finisher := int(player.get("combo_step")) == 3
			var hp := int(rival.get_meta("health", 2)) - (2 if finisher else 1)
			rival.set_meta("health", hp)
			rival.position.x += facing * (36.0 if finisher else 22.0)
			rival.call("receive_hit", Vector2(facing * (210.0 if finisher else 110.0), 0.0), finisher)
			rival.get_child(0).call("play_hurt")
			_play_sfx(245.0 if finisher else 190.0, 0.06, 0.18)
			_trigger_hitstop()
			if hp <= 0:
				_defeat_regular_rival(rival)
			else:
				_show_notice("HEAVY HIT!" if finisher else "BONK!  Keep moving!")
			break
	if not bool(player.get("attack_hit_confirmed")) and mattijuana_boss_active and mattijuana_boss_state in ["human_fight", "joint_fight", "monster_fight"] and is_instance_valid(mattijuana_boss):
		var matt_dx := mattijuana_boss.position.x - player.position.x
		var matt_dy := mattijuana_boss.position.y - player.position.y
		if absf(matt_dx) <= reach and absf(matt_dy) <= 18.0 and signf(matt_dx) == facing:
			player.call("mark_attack_hit")
			mattijuana_health = maxi(0, mattijuana_health - 1)
			if is_instance_valid(mattijuana_health_bar):
				mattijuana_health_bar.call("update_health", mattijuana_health, mattijuana_phase, 10)
			mattijuana_boss.position.x += facing * 10.0
			_play_sfx(245.0 if int(player.get("combo_step")) == 3 else 190.0, 0.06, 0.18)
			_trigger_hitstop()
			if mattijuana_boss_state == "human_fight" and is_instance_valid(mattijuana_boss_visual):
				mattijuana_boss_visual.call("play_animation", "fall", 8.0, false)
			if mattijuana_health <= 0:
				if mattijuana_phase == 1:
					mattijuana_boss_state = "phase2_pending"
					mattijuana_boss_active = false
					_transition_mattijuana_to_joint()
				elif mattijuana_phase == 2:
					mattijuana_boss_state = "phase3_pending"
					mattijuana_boss_active = false
					_transition_mattijuana_to_monster()
				else:
					mattijuana_boss_state = "victory_pending"
					mattijuana_boss_active = false
					_finish_mattijuana_encounter()
	if not bool(player.get("attack_hit_confirmed")) and davy_boss_active and davy_boss_state == "fight" and is_instance_valid(davy_boss):
		var boss_dx := davy_boss.position.x - player.position.x
		var boss_dy := davy_boss.position.y - player.position.y
		# Use the same narrow depth lane as regular street enemies; do not let
		# punches connect to Davy when the player is visibly above/below him.
		if absf(boss_dx) <= reach and absf(boss_dy) <= 18.0 and signf(boss_dx) == facing:
			player.call("mark_attack_hit")
			davy_boss_health = maxi(0, davy_boss_health - 1)
			if is_instance_valid(davy_boss_health_bar):
				davy_boss_health_bar.call("update_health", davy_boss_health, davy_boss_phase, 10 if davy_boss_phase == 1 else 12)
			davy_boss.position.x += facing * 12.0
			_play_sfx(245.0 if int(player.get("combo_step")) == 3 else 190.0, 0.06, 0.18)
			_trigger_hitstop()
			var boss_visual := davy_boss.get_child(0)
			if davy_boss_phase == 1:
				davy_human_hits_since_knockdown += 1
				if davy_boss_health <= 0:
					# Hit ten is the final knockdown. The supplied fall/recovery
					# strip completes (including Davy getting back to his feet)
					# before the octopus transformation begins.
					davy_boss_state = "human_defeat_fall"
					boss_visual.call("play_animation", "human_fall", 12.0, false)
				elif davy_human_hits_since_knockdown % 3 == 0:
					# Only every third non-final human hit triggers the full
					# knockdown-and-get-up animation. Hits one and two do not.
					davy_boss_state = "hit_reaction"
					boss_visual.call("play_animation", "human_fall", 12.0, false)
			elif davy_boss_phase == 2 and davy_boss_health <= 0:
				# Freeze combat and hide the HUD while the octopus retracts into
				# human form. The death sound starts with the subsequent human fall.
				davy_boss.velocity = Vector2.ZERO
				_set_davy_boss_hud_visible(false)
				davy_boss_state = "octopus_defeat_transform"
				boss_visual.call("play_animation_reversed", "transformation", 4.0)
	player.call("mark_attack_hit")


func _begin_mcrae_transition() -> void:
	if street_transition_active or current_street != "LEASIDE DRIVE":
		return
	if is_instance_valid(baggy_pickup):
		baggy_pickup.queue_free()
	baggy_pickup = null
	if is_instance_valid(brick_stash_pickup):
		brick_stash_pickup.queue_free()
	brick_stash_pickup = null
	_clear_touch_directions()
	street_transition_active = true
	player.velocity = Vector2.ZERO
	player.get_child(0).set("walking", false)

	var transition_layer := CanvasLayer.new()
	transition_layer.layer = 100
	add_child(transition_layer)

	var fade := ColorRect.new()
	fade.color = Color(0.0, 0.0, 0.0, 0.0)
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	transition_layer.add_child(fade)

	var fade_to_black := create_tween()
	fade_to_black.tween_property(fade, "color:a", 1.0, 0.38)
	await fade_to_black.finished

	var forward_view := TextureRect.new()
	forward_view.texture = MCRAE_FORWARD_IMAGE
	forward_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	forward_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	forward_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	forward_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	forward_view.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material()
	transition_layer.add_child(forward_view)

	# Reusable street-entry briefing: consistent with the game's navy HUD,
	# warm gold trim, and cream typography. Only the heading/objective change
	# when later streets are added.
	var briefing_panel := PanelContainer.new()
	briefing_panel.anchor_left = 0.10
	briefing_panel.anchor_right = 0.90
	briefing_panel.anchor_top = 0.70
	briefing_panel.anchor_bottom = 0.94
	briefing_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var briefing_style := StyleBoxFlat.new()
	briefing_style.bg_color = Color("#08070c")
	briefing_style.border_color = Color("#b10e2d")
	briefing_style.set_border_width_all(2)
	briefing_style.set_corner_radius_all(4)
	briefing_style.shadow_color = Color(0.72, 0.0, 0.10, 0.62)
	briefing_style.shadow_size = 14
	briefing_panel.add_theme_stylebox_override("panel", briefing_style)
	transition_layer.add_child(briefing_panel)

	var briefing_margin := MarginContainer.new()
	briefing_margin.add_theme_constant_override("margin_left", 18)
	briefing_margin.add_theme_constant_override("margin_right", 18)
	briefing_margin.add_theme_constant_override("margin_top", 10)
	briefing_margin.add_theme_constant_override("margin_bottom", 10)
	briefing_panel.add_child(briefing_margin)

	var briefing_content := VBoxContainer.new()
	briefing_content.add_theme_constant_override("separation", 6)
	briefing_margin.add_child(briefing_content)

	var street_title := Label.new()
	street_title.text = "NOW ENTERING McCRAE"
	street_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	street_title.add_theme_font_size_override("font_size", 25)
	street_title.add_theme_color_override("font_color", Color("#f2c879"))
	street_title.add_theme_color_override("font_shadow_color", Color("#142332"))
	street_title.add_theme_constant_override("shadow_offset_x", 2)
	street_title.add_theme_constant_override("shadow_offset_y", 2)
	street_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(street_title)

	var objective := Label.new()
	objective.text = "Make your way down McCrae to Newleaf Crescent."
	objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective.add_theme_font_size_override("font_size", 18)
	objective.add_theme_color_override("font_color", Color("#fff4d5"))
	objective.add_theme_color_override("font_shadow_color", Color("#142332"))
	objective.add_theme_constant_override("shadow_offset_x", 1)
	objective.add_theme_constant_override("shadow_offset_y", 1)
	objective.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(objective)
	_fit_briefing_panel_to_text(briefing_panel, street_title, objective, 0.575)

	var reveal := create_tween()
	reveal.tween_property(fade, "color:a", 0.0, 0.55)
	await reveal.finished
	await _run_stage_one_briefing_loading_timer(transition_layer, BRIEFING_DISPLAY_SECONDS)

	var cover := create_tween()
	cover.tween_property(fade, "color:a", 1.0, 0.45)
	await cover.finished

	street_panorama = _normalize_street_panorama(MCRAE_PANORAMA_IMAGE, "McRae Drive")
	world_end = float(street_panorama.get_width())
	current_street = "McRAE DRIVE"
	# Rebuild all street-sized atmosphere layers while the transition is still black.
	# McRae has a different panorama width and street profile from Leaside.
	_setup_horror_atmosphere()
	active_slot_unlocked_mcrae = true
	active_slot_area = "McCrae Drive"
	_save_slot_progress()
	# Enter at McRae's far-right playable edge, matching the street boundary,
	# with the complete character sprite on-screen and facing left toward Newleaf.
	player.position = Vector2(world_end - 220.0, 475.0)
	player.velocity = Vector2.ZERO
	var mcrae_visual := player.get_child(0) as Sprite2D
	mcrae_visual.set("facing", -1.0)
	mcrae_visual.set("depth_direction", 0.0)
	mcrae_visual.set("walking", false)
	mcrae_visual.set("action_kind", "")
	mcrae_visual.set("action_timer", 0.0)
	mcrae_visual.modulate = Color.WHITE
	mcrae_visual.show()

	_clear_street_obstacles()
	_spawn_level_enemies()

	# Do not reuse Leaside's camera: it carries the previous street's smoothed
	# position and can keep the view anchored to the old location after teleporting.
	# Mission Select creates a fresh Camera2D, so reproduce that exact setup here.
	var previous_camera := player.get_node_or_null("Camera2D") as Camera2D
	if previous_camera != null:
		previous_camera.enabled = false
		player.remove_child(previous_camera)
		previous_camera.free()
	var camera := Camera2D.new()
	camera.position = Vector2(0.0, 256.0 - player.position.y)
	camera.zoom = Vector2(1.0546875, 1.0546875)
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.limit_left = 0
	camera.limit_right = int(world_end)
	camera.limit_top = 0
	camera.limit_bottom = 512
	player.add_child(camera)
	await get_tree().process_frame
	camera.make_current()
	camera.reset_smoothing()
	camera.force_update_scroll()

	# Reassert the intended right-edge entry after the new camera and enemy
	# setup have settled, so no transition-side initialization can overwrite it.
	player.position = Vector2(world_end - 220.0, 475.0)
	player.velocity = Vector2.ZERO
	mcrae_visual.set("facing", -1.0)
	mcrae_visual.set("depth_direction", 0.0)
	mcrae_visual.set("walking", false)
	mcrae_visual.modulate = Color.WHITE
	mcrae_visual.show()
	camera.reset_smoothing()
	camera.force_update_scroll()

	_update_location()
	queue_redraw()
	var reveal_mcrae := create_tween()
	reveal_mcrae.tween_property(fade, "color:a", 0.0, 0.65)
	await reveal_mcrae.finished
	# Keep the right-edge entry invariant through the final fade frame as well;
	# the gameplay loop can resume while the transition overlay is fading out.
	player.position = Vector2(world_end - 220.0, 475.0)
	player.velocity = Vector2.ZERO
	mcrae_visual.set("facing", -1.0)
	mcrae_visual.set("depth_direction", 0.0)
	mcrae_visual.set("walking", false)
	mcrae_visual.set("action_kind", "")
	mcrae_visual.set("action_timer", 0.0)
	mcrae_visual.modulate = Color.WHITE
	mcrae_visual.show()
	camera.reset_smoothing()
	camera.force_update_scroll()
	transition_layer.queue_free()
	street_transition_active = false


func _make_leaside_panorama() -> Texture2D:
	# Use the supplied Leaside Drive image for the first Leaside gameplay segment.
	# Normalize its height to the game's 512px street canvas without cropping,
	# flipping, splitting, or joining any other capture.
	var panorama := LEASIDE_FORWARD_IMAGE.get_image()
	if panorama == null or panorama.is_empty() or panorama.get_height() <= 0:
		push_error("The Leaside Drive panorama could not be loaded.")
		return LEASIDE_FORWARD_IMAGE
	var target_width := int(round(float(panorama.get_width()) * 512.0 / float(panorama.get_height())))
	panorama.resize(target_width, 512, Image.INTERPOLATE_LANCZOS)
	return ImageTexture.create_from_image(panorama)


func _make_leaside_part2_panorama() -> Texture2D:
	# Preserve the complete supplied Leaside Part 2 image while matching the game's 512px street canvas.
	var panorama := LEASIDE_PANORAMA_IMAGE.get_image()
	if panorama == null or panorama.is_empty() or panorama.get_height() <= 0:
		push_error("The Leaside Part 2 panorama could not be loaded.")
		return LEASIDE_PANORAMA_IMAGE
	var target_width := int(round(float(panorama.get_width()) * 512.0 / float(panorama.get_height())))
	panorama.resize(target_width, 512, Image.INTERPOLATE_LANCZOS)
	return ImageTexture.create_from_image(panorama)


func _make_woodlawn_park_panorama() -> Texture2D:
	# Preserve the complete supplied image while matching the game's 512px street canvas.
	var panorama := WOODLAWN_PARK_IMAGE.get_image()
	if panorama == null or panorama.is_empty() or panorama.get_height() <= 0:
		push_error("The supplied Woodlawn Park panorama could not be loaded.")
		return WOODLAWN_PARK_IMAGE
	var target_width := int(round(float(panorama.get_width()) * 512.0 / float(panorama.get_height())))
	panorama.resize(target_width, 512, Image.INTERPOLATE_LANCZOS)
	return ImageTexture.create_from_image(panorama)

func _begin_newleaf_transition() -> void:
	if street_transition_active or current_street != "McRAE DRIVE":
		return
	_clear_touch_directions()
	street_transition_active = true
	player.velocity = Vector2.ZERO
	player.get_child(0).set("walking", false)

	var transition_layer := CanvasLayer.new()
	transition_layer.layer = 100
	add_child(transition_layer)

	var fade := ColorRect.new()
	fade.color = Color(0.0, 0.0, 0.0, 0.0)
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	transition_layer.add_child(fade)

	var fade_to_black := create_tween()
	fade_to_black.tween_property(fade, "color:a", 1.0, 0.38)
	await fade_to_black.finished

	var forward_view := TextureRect.new()
	forward_view.texture = NEWLEAF_FORWARD_IMAGE
	forward_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	forward_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	forward_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	forward_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	forward_view.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material()
	transition_layer.add_child(forward_view)

	# Reusable street-entry briefing: consistent with the game's navy HUD,
	# warm gold trim, and cream typography. Only the heading/objective change
	# when later streets are added.
	var briefing_panel := PanelContainer.new()
	briefing_panel.anchor_left = 0.10
	briefing_panel.anchor_right = 0.90
	briefing_panel.anchor_top = 0.70
	briefing_panel.anchor_bottom = 0.94
	briefing_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var briefing_style := StyleBoxFlat.new()
	briefing_style.bg_color = Color("#08070c")
	briefing_style.border_color = Color("#b10e2d")
	briefing_style.set_border_width_all(2)
	briefing_style.set_corner_radius_all(4)
	briefing_style.shadow_color = Color(0.72, 0.0, 0.10, 0.62)
	briefing_style.shadow_size = 14
	briefing_panel.add_theme_stylebox_override("panel", briefing_style)
	transition_layer.add_child(briefing_panel)

	var briefing_margin := MarginContainer.new()
	briefing_margin.add_theme_constant_override("margin_left", 18)
	briefing_margin.add_theme_constant_override("margin_right", 18)
	briefing_margin.add_theme_constant_override("margin_top", 10)
	briefing_margin.add_theme_constant_override("margin_bottom", 10)
	briefing_panel.add_child(briefing_margin)

	var briefing_content := VBoxContainer.new()
	briefing_content.add_theme_constant_override("separation", 6)
	briefing_margin.add_child(briefing_content)

	var street_title := Label.new()
	street_title.text = "NOW ENTERING NEWLEAF CRESCENT"
	street_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	street_title.add_theme_font_size_override("font_size", 25)
	street_title.add_theme_color_override("font_color", Color("#f2c879"))
	street_title.add_theme_color_override("font_shadow_color", Color("#142332"))
	street_title.add_theme_constant_override("shadow_offset_x", 2)
	street_title.add_theme_constant_override("shadow_offset_y", 2)
	street_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(street_title)

	var objective := Label.new()
	objective.text = "Make your way down Newleaf Crescent to find the secret shortcut."
	objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective.add_theme_font_size_override("font_size", 18)
	objective.add_theme_color_override("font_color", Color("#fff4d5"))
	objective.add_theme_color_override("font_shadow_color", Color("#142332"))
	objective.add_theme_constant_override("shadow_offset_x", 1)
	objective.add_theme_constant_override("shadow_offset_y", 1)
	objective.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(objective)
	_fit_briefing_panel_to_text(briefing_panel, street_title, objective, 0.575)

	var reveal := create_tween()
	reveal.tween_property(fade, "color:a", 0.0, 0.55)
	await reveal.finished
	await _run_stage_one_briefing_loading_timer(transition_layer, BRIEFING_DISPLAY_SECONDS)

	var cover := create_tween()
	cover.tween_property(fade, "color:a", 1.0, 0.45)
	await cover.finished

	street_panorama = _normalize_street_panorama(STREET_PANORAMA_IMAGE, "Newleaf Crescent")
	world_end = float(street_panorama.get_width())
	current_street = "NEWLEAF CRESCENT"
	_setup_horror_atmosphere()
	active_slot_area = "Newleaf Crescent"
	# Restore the original Newleaf slingshot pickup on this live street handoff.
	# _build_game() handles direct checkpoint starts; this transition needs the
	# same spawn explicitly because it reuses the existing player and HUD.
	if not has_slingshot:
		_create_slingshot_pickup()
	# Reaching Newleaf from McRae permanently unlocks its map checkpoint.
	active_slot_unlocked_newleaf_checkpoint = true
	_save_slot_progress()
	# Newleaf begins at the far left; David continues right down the street.
	player.position = Vector2(220.0, 475.0)
	player.velocity = Vector2.ZERO
	player.get_child(0).set("facing", 1.0)
	player.get_child(0).set("depth_direction", 0.0)
	player.get_child(0).set("walking", false)

	_clear_street_obstacles()
	_spawn_level_enemies()

	var camera: Camera2D
	# Find the live camera by type instead of assuming its generated node name.
	for child in player.get_children():
		if child is Camera2D:
			camera = child as Camera2D
			break
	if camera != null:
		camera.position.x = _get_stage_one_camera_lookahead_x(get_viewport_rect().size.x, camera.zoom.x)
		camera.limit_left = 0
		camera.limit_right = int(world_end)
		print("Newleaf camera immediately after bounds assignment: ", camera.limit_right, " expected=", int(world_end))
		camera.reset_smoothing()

	_update_location()
	queue_redraw()
	var reveal_leaside := create_tween()
	reveal_leaside.tween_property(fade, "color:a", 0.0, 0.65)
	await reveal_leaside.finished
	# Reapply the extended world boundary after the transition has completed,
	# so the active camera cannot retain McRae's shorter 2048px limit.
	if camera != null:
		camera.limit_right = int(world_end)
		print("Newleaf camera after reveal: ", camera.limit_right, " expected=", int(world_end))
		camera.reset_smoothing()
	transition_layer.queue_free()
	street_transition_active = false

func _make_woodlawn_playground_panorama() -> Texture2D:
	# Keep the new playground panorama separate from the existing park section.
	# Normalize its height to the same 512px street canvas without cropping.
	var panorama := WOODLAWN_PLAYGROUND_IMAGE.get_image()
	if panorama == null or panorama.is_empty() or panorama.get_height() <= 0:
		push_error("The supplied Woodlawn playground panorama could not be loaded.")
		return WOODLAWN_PLAYGROUND_IMAGE
	var target_width := int(round(float(panorama.get_width()) * 512.0 / float(panorama.get_height())))
	panorama.resize(target_width, 512, Image.INTERPOLATE_LANCZOS)
	return ImageTexture.create_from_image(panorama)


func _begin_woodlawn_park_transition() -> void:
	if street_transition_active or current_street != "NEWLEAF CRESCENT":
		return
	_clear_touch_directions()
	street_transition_active = true
	player.velocity = Vector2.ZERO
	player.get_child(0).set("walking", false)

	var transition_layer := CanvasLayer.new()
	transition_layer.layer = 100
	add_child(transition_layer)

	var fade := ColorRect.new()
	fade.color = Color(0.0, 0.0, 0.0, 0.0)
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	transition_layer.add_child(fade)

	var fade_to_black := create_tween()
	fade_to_black.tween_property(fade, "color:a", 1.0, 0.38)
	await fade_to_black.finished

	var forward_view := TextureRect.new()
	forward_view.texture = WOODLAWN_BRIEFING_IMAGE
	forward_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	forward_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	forward_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	forward_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	forward_view.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material()
	transition_layer.add_child(forward_view)

	# Reusable street-entry briefing: consistent with the game's navy HUD,
	# warm gold trim, and cream typography. Only the heading/objective change
	# when later streets are added.
	var briefing_panel := PanelContainer.new()
	briefing_panel.anchor_left = 0.10
	briefing_panel.anchor_right = 0.90
	briefing_panel.anchor_top = 0.70
	briefing_panel.anchor_bottom = 0.94
	briefing_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var briefing_style := StyleBoxFlat.new()
	briefing_style.bg_color = Color("#08070c")
	briefing_style.border_color = Color("#b10e2d")
	briefing_style.set_border_width_all(2)
	briefing_style.set_corner_radius_all(4)
	briefing_style.shadow_color = Color(0.72, 0.0, 0.10, 0.62)
	briefing_style.shadow_size = 14
	briefing_panel.add_theme_stylebox_override("panel", briefing_style)
	transition_layer.add_child(briefing_panel)

	var briefing_margin := MarginContainer.new()
	briefing_margin.add_theme_constant_override("margin_left", 18)
	briefing_margin.add_theme_constant_override("margin_right", 18)
	briefing_margin.add_theme_constant_override("margin_top", 10)
	briefing_margin.add_theme_constant_override("margin_bottom", 10)
	briefing_panel.add_child(briefing_margin)

	var briefing_content := VBoxContainer.new()
	briefing_content.add_theme_constant_override("separation", 6)
	briefing_margin.add_child(briefing_content)

	var street_title := Label.new()
	street_title.text = "SECRET SHORTCUT PATH TO LEASIDE DRIVE"
	street_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	street_title.add_theme_font_size_override("font_size", 25)
	street_title.add_theme_color_override("font_color", Color("#f2c879"))
	street_title.add_theme_color_override("font_shadow_color", Color("#142332"))
	street_title.add_theme_constant_override("shadow_offset_x", 2)
	street_title.add_theme_constant_override("shadow_offset_y", 2)
	street_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(street_title)

	var objective := Label.new()
	objective.text = "Make your way to Woodlawn Park."
	objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective.add_theme_font_size_override("font_size", 18)
	objective.add_theme_color_override("font_color", Color("#fff4d5"))
	objective.add_theme_color_override("font_shadow_color", Color("#142332"))
	objective.add_theme_constant_override("shadow_offset_x", 1)
	objective.add_theme_constant_override("shadow_offset_y", 1)
	objective.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(objective)
	_fit_briefing_panel_to_text(briefing_panel, street_title, objective, 0.575)

	var reveal := create_tween()
	reveal.tween_property(fade, "color:a", 0.0, 0.55)
	await reveal.finished
	await _run_stage_one_briefing_loading_timer(transition_layer, BRIEFING_DISPLAY_SECONDS)

	var cover := create_tween()
	cover.tween_property(fade, "color:a", 1.0, 0.45)
	await cover.finished

	# After Davy Jones's secret path, load the specifically designated Leaside Part 2 street.
	street_panorama = _normalize_street_panorama(LEASIDE_PANORAMA_IMAGE, "Leaside Part 2")
	world_end = float(street_panorama.get_width())
	current_street = "WOODLAWN PARK"
	_setup_horror_atmosphere()
	active_slot_area = "Woodlawn Park"
	# Reaching the Road to Woodlawn checkpoint is a progression milestone.
	# Persist it only after the secret-path transition has reached this street.
	active_slot_unlocked_woodlawn_checkpoint = true
	_save_slot_progress()
	# Woodlawn Park begins at the far right; David faces left into the park.
	player.position = Vector2(world_end - 320.0, 475.0)
	player.velocity = Vector2.ZERO
	player.get_child(0).set("facing", -1.0)
	var park_visual := player.get_child(0) as Sprite2D
	park_visual.set("depth_direction", 0.0)
	park_visual.set("walking", false)
	park_visual.set("action_kind", "")
	park_visual.set("action_timer", 0.0)
	park_visual.modulate = Color.WHITE
	park_visual.show()

	_clear_street_obstacles()
	_spawn_level_enemies()

	# Earlier handoffs can leave more than one Camera2D attached: the
	# McRae transition replaces the active camera, while Newleaf historically
	# selected the first camera child. Remove every camera on this player so
	# Woodlawn cannot inherit an inactive/stale camera or its shorter limits.
	for child in player.get_children():
		if child is Camera2D:
			var old_camera := child as Camera2D
			old_camera.enabled = false
			player.remove_child(old_camera)
			old_camera.free()

	var camera := Camera2D.new()
	camera.position = Vector2(0.0, 256.0 - player.position.y)
	camera.zoom = Vector2(1.0546875, 1.0546875)
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.limit_left = 0
	camera.limit_right = int(world_end)
	camera.limit_top = 0
	camera.limit_bottom = 512
	player.add_child(camera)
	await get_tree().process_frame

	# get_viewport_rect() is already expressed in the canvas/viewport
	# coordinate space used by Camera2D. Do not divide it by the viewport
	# stretch transform: that transform is a screen-scaling transform, not
	# an additional world-space zoom. With Aspect=Expand this rect grows
	# horizontally on wide phones, so the right edge remains on the panorama.
	var visible_half_width := camera.get_viewport_rect().size.x / (2.0 * camera.zoom.x)
	var min_camera_center := float(camera.limit_left) + visible_half_width
	var max_camera_center := float(camera.limit_right) - visible_half_width
	var camera_center_x := clampf(player.global_position.x, min_camera_center, max_camera_center)
	camera.position = Vector2(camera_center_x - player.global_position.x, 256.0 - player.position.y)
	camera.make_current()
	camera.reset_smoothing()
	camera.force_update_scroll()

	_update_location()
	queue_redraw()
	var reveal_woodlawn := create_tween()
	reveal_woodlawn.tween_property(fade, "color:a", 0.0, 0.65)
	await reveal_woodlawn.finished
	transition_layer.queue_free()
	street_transition_active = false


func _create_mattijuana_waiting() -> void:
	if current_street != "WOODLAWN PARK PLAYGROUND":
		return
	# Every entry into this playground segment starts a fresh encounter. Place
	# Matt-ijuana back at his original upper-left waiting point; the final clown
	# defeat remains the only trigger for his entrance walk.
	_clear_mattijuana_encounter(true)
	mattijuana_boss = Node2D.new()
	mattijuana_boss.light_mask = 1
	mattijuana_boss.use_parent_material = false
	mattijuana_boss.name = "MattijuanaFinalBoss"
	mattijuana_boss.position = Vector2(110.0, 360.0)
	mattijuana_boss.z_index = 360
	mattijuana_boss_visual = Sprite2D.new()
	mattijuana_boss_visual.light_mask = 1
	mattijuana_boss_visual.use_parent_material = false
	mattijuana_boss_visual.set_script(MATTIJUANA_VISUAL)
	mattijuana_boss_visual.position = Vector2(0.0, -105.0 + 128.0 * (MATTIJUANA_HUMAN_FIGHT_SCALE - MATTIJUANA_ENTRANCE_START_SCALE))
	mattijuana_boss_visual.scale = Vector2(MATTIJUANA_ENTRANCE_START_SCALE, MATTIJUANA_ENTRANCE_START_SCALE)
	mattijuana_boss.add_child(mattijuana_boss_visual)
	# Match Davy Jones exactly: a fixed screen-space HUD at the top, shown only
	# once the spoken introduction ends and combat begins.
	var boss_hud_layer := CanvasLayer.new()
	boss_hud_layer.name = "MattijuanaBossHUDLayer"
	boss_hud_layer.layer = 40
	boss_hud_layer.visible = false
	add_child(boss_hud_layer)
	mattijuana_boss_hud_layer = boss_hud_layer
	var health_bar := Node2D.new()
	health_bar.name = "MattijuanaBossHealthHUD"
	health_bar.set_script(MATTIJUANA_HEALTH_BAR)
	health_bar.set("davy_hud_style", true)
	health_bar.set("boss_name", "MATTIJUANA")
	boss_hud_layer.add_child(health_bar)
	mattijuana_health_bar = health_bar
	health_bar.call("update_health", 10, 1, 10)
	add_child(mattijuana_boss)
	mattijuana_boss_active = false
	mattijuana_boss_state = "waiting"
	mattijuana_health = 10
	mattijuana_phase = 1
	mattijuana_attack_cooldown = 1.4


func _maybe_begin_mattijuana_entrance() -> void:
	if current_street != "WOODLAWN PARK PLAYGROUND":
		return
	if mattijuana_boss_state != "waiting" or not rivals.is_empty():
		return
	_begin_mattijuana_entrance()


func _begin_mattijuana_entrance() -> void:
	if mattijuana_boss_state != "waiting" or not is_instance_valid(mattijuana_boss):
		return
	mattijuana_boss_active = true
	mattijuana_boss_state = "entrance"
	# Clear any notice left over from the final regular enemy before the boss arrives.
	if is_instance_valid(notice_label):
		notice_label.text = ""
	notice_timer = 0.0
	_clear_touch_directions()
	player.velocity = Vector2.ZERO
	if is_instance_valid(music_player):
		music_player.stop()
		music_player.stream = MATTIJUANA_BOSS_MUSIC
		music_player.volume_db = -10.0
		music_player.play()
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.set("walking", true)
		mattijuana_boss_visual.set("frame_rate", 4.0)
		# Start small in the upper-left distance, then grow toward the exact
		# human-combat scale while keeping the sprite's feet on the same ground line.
		mattijuana_boss_visual.scale = Vector2(MATTIJUANA_ENTRANCE_START_SCALE, MATTIJUANA_ENTRANCE_START_SCALE)
		mattijuana_boss_visual.position.y = -105.0 + 128.0 * (MATTIJUANA_HUMAN_FIGHT_SCALE - MATTIJUANA_ENTRANCE_START_SCALE)
	var target := Vector2(
		clampf(player.position.x - 105.0, 90.0, world_end - 130.0),
		clampf(player.position.y - 34.0, PLAYER_DEPTH_MIN + 5.0, PLAYER_DEPTH_MAX - 5.0)
	)
	var distance := mattijuana_boss.position.distance_to(target)
	var duration := maxf(2.0, distance / 72.0)
	var approach := create_tween().bind_node(mattijuana_boss)
	approach.set_trans(Tween.TRANS_SINE)
	approach.set_ease(Tween.EASE_OUT)
	approach.tween_property(mattijuana_boss, "position", target, duration)
	if is_instance_valid(mattijuana_boss_visual):
		approach.parallel().tween_property(mattijuana_boss_visual, "scale", Vector2(MATTIJUANA_HUMAN_FIGHT_SCALE, MATTIJUANA_HUMAN_FIGHT_SCALE), duration)
		approach.parallel().tween_property(mattijuana_boss_visual, "position:y", -105.0, duration)
	await approach.finished
	if not is_instance_valid(mattijuana_boss):
		return
	mattijuana_boss.position = target
	mattijuana_boss.z_index = clampi(roundi(target.y), 0, 1024)
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.set("walking", false)
	mattijuana_boss_state = "dialogue"
	_show_mattijuana_intro()
	# Keep the intro panel and ducked boss music tied to the actual voice playback.
	if is_instance_valid(mattijuana_voice_player):
		await mattijuana_voice_player.finished
	if is_instance_valid(mattijuana_dialogue_layer):
		mattijuana_dialogue_layer.queue_free()
		mattijuana_dialogue_layer = null
	if is_instance_valid(music_player) and music_player.playing:
		music_player.volume_db = -10.0
	mattijuana_boss_state = "human_fight"
	mattijuana_boss_active = true
	mattijuana_health = 10
	mattijuana_phase = 1
	if is_instance_valid(mattijuana_health_bar):
		mattijuana_health_bar.call("update_health", mattijuana_health, mattijuana_phase, 10)
	if is_instance_valid(mattijuana_boss_hud_layer):
		mattijuana_boss_hud_layer.visible = true
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.queue_free()
	mattijuana_boss_visual = Sprite2D.new()
	mattijuana_boss_visual.light_mask = 1
	mattijuana_boss_visual.set_script(MATTIJUANA_HUMAN_VISUAL)
	mattijuana_boss_visual.position = Vector2(0.0, -105.0)
	mattijuana_boss_visual.scale = Vector2(0.62, 0.62)
	mattijuana_boss.add_child(mattijuana_boss_visual)


func _transition_mattijuana_to_joint() -> void:
	# Keep the defeated human visible briefly, then play all five supplied
	# transformation poses slowly enough to read clearly (3 frames/second).
	await get_tree().create_timer(0.45).timeout
	if not is_instance_valid(mattijuana_boss) or mattijuana_boss_state != "phase2_pending":
		return
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.queue_free()
	mattijuana_boss_visual = Sprite2D.new()
	mattijuana_boss_visual.light_mask = 1
	mattijuana_boss_visual.set_script(MATTIJUANA_TRANSFORM_VISUAL)
	mattijuana_boss_visual.position = Vector2(0.0, -105.0)
	mattijuana_boss_visual.scale = Vector2(0.78, 0.78)
	mattijuana_boss.add_child(mattijuana_boss_visual)
	var joint_transform_audio := _start_mattijuana_sequence_audio(MATTIJUANA_JOINT_TRANSFORM_AUDIO)
	mattijuana_boss_visual.call("play_animation", "transform", 3.0, false)
	while (is_instance_valid(mattijuana_boss_visual) and not bool(mattijuana_boss_visual.call("is_animation_finished"))) or (is_instance_valid(joint_transform_audio) and joint_transform_audio.playing):
		await get_tree().process_frame
	if is_instance_valid(joint_transform_audio):
		joint_transform_audio.queue_free()
	if not is_instance_valid(mattijuana_boss) or mattijuana_boss_state != "phase2_pending":
		return
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.queue_free()
	mattijuana_boss_visual = Sprite2D.new()
	mattijuana_boss_visual.light_mask = 1
	mattijuana_boss_visual.set_script(MATTIJUANA_JOINT_VISUAL)
	mattijuana_boss_visual.position = Vector2(0.0, -105.0)
	mattijuana_boss_visual.scale = Vector2(0.82, 0.82)
	mattijuana_boss.add_child(mattijuana_boss_visual)
	mattijuana_phase = 2
	mattijuana_health = 10
	if is_instance_valid(mattijuana_health_bar):
		mattijuana_health_bar.set("maximum_health", 10)
		mattijuana_health_bar.call("update_health", mattijuana_health, mattijuana_phase, 10)
	mattijuana_attack_cooldown = 1.5
	mattijuana_boss_state = "joint_fight"
	mattijuana_boss_active = true


func _transition_mattijuana_to_monster() -> void:
	await get_tree().create_timer(1.25).timeout
	if not is_instance_valid(mattijuana_boss) or mattijuana_boss_state != "phase3_pending":
		return
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.queue_free()
	# Play the supplied wrapping sequence before revealing the final monster form.
	mattijuana_boss_visual = Sprite2D.new()
	mattijuana_boss_visual.light_mask = 1
	mattijuana_boss_visual.set_script(MATTIJUANA_MONSTER_TRANSFORM_VISUAL)
	mattijuana_boss_visual.position = Vector2(0.0, -100.0)
	mattijuana_boss_visual.scale = Vector2(0.656, 0.656)
	mattijuana_boss.add_child(mattijuana_boss_visual)
	var demon_transform_audio := _start_mattijuana_sequence_audio(MATTIJUANA_DEMON_TRANSFORM_AUDIO)
	mattijuana_boss_visual.call("play_animation", "transform", 3.0, false)
	while (is_instance_valid(mattijuana_boss_visual) and not bool(mattijuana_boss_visual.call("is_animation_finished"))) or (is_instance_valid(demon_transform_audio) and demon_transform_audio.playing):
		await get_tree().process_frame
	if is_instance_valid(demon_transform_audio):
		demon_transform_audio.queue_free()
	if not is_instance_valid(mattijuana_boss) or mattijuana_boss_state != "phase3_pending":
		return
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.queue_free()
	mattijuana_boss_visual = Sprite2D.new()
	mattijuana_boss_visual.light_mask = 1
	mattijuana_boss_visual.set_script(MATTIJUANA_MONSTER_VISUAL)
	mattijuana_boss_visual.position = Vector2(0.0, -108.0)
	mattijuana_boss_visual.scale = Vector2(0.704, 0.704)
	mattijuana_boss.add_child(mattijuana_boss_visual)
	mattijuana_phase = 3
	mattijuana_health = 10
	if is_instance_valid(mattijuana_health_bar):
		mattijuana_health_bar.set("maximum_health", 10)
		mattijuana_health_bar.call("update_health", mattijuana_health, mattijuana_phase, 10)
	mattijuana_attack_cooldown = 1.0
	mattijuana_fire_cooldown = 2.4
	mattijuana_boss_state = "monster_fight"
	mattijuana_boss_active = true


func _show_mattijuana_fire_breath(direction: float) -> void:
	if not is_instance_valid(mattijuana_boss_visual):
		return
	# Fire breath is authored as full-body poses in Matty Demon.png.
	mattijuana_boss_visual.flip_h = direction < 0.0
	mattijuana_boss_visual.call("play_animation", "fire", 7.0, false)


func _update_mattijuana_boss(delta: float) -> void:
	if not mattijuana_boss_active or mattijuana_boss_state not in ["human_fight", "joint_fight", "monster_fight"] or not is_instance_valid(mattijuana_boss) or not is_instance_valid(player):
		return
	mattijuana_attack_cooldown = maxf(0.0, mattijuana_attack_cooldown - delta)
	mattijuana_fire_cooldown = maxf(0.0, mattijuana_fire_cooldown - delta)
	var dx := player.position.x - mattijuana_boss.position.x
	var dy := player.position.y - mattijuana_boss.position.y
	var visual := mattijuana_boss_visual
	# Let a committed attack/fire animation finish before movement logic can
	# replace it with walk/idle on the next physics tick. Otherwise a single
	# attack pose can flash and the authored sequence is cut short.
	if is_instance_valid(visual):
		var active_animation := String(visual.get("animation_name"))
		if active_animation in ["attack", "fire"] and not bool(visual.call("is_animation_finished")):
			return
	# The authored fire-breath pose is the attack animation; do not start the
	# generic claw strip immediately before replacing it with the fire strip.
	# Damage is confined to the actual forward breath lane, not the old 235px
	# proximity radius (which let the boss hit Johnny from across the arena).
	const MONSTER_FIRE_MIN_RANGE := 72.0
	const MONSTER_FIRE_MAX_RANGE := 110.0
	const MONSTER_FIRE_DEPTH_RANGE := 18.0
	if mattijuana_boss_state == "monster_fight" and absf(dx) >= MONSTER_FIRE_MIN_RANGE and absf(dx) <= MONSTER_FIRE_MAX_RANGE and absf(dy) <= MONSTER_FIRE_DEPTH_RANGE and mattijuana_fire_cooldown <= 0.0 and player_invulnerable <= 0.0 and not player_recovery_active:
		mattijuana_fire_cooldown = 3.1
		_show_mattijuana_fire_breath(signf(dx))
		_hurt_player(mattijuana_boss)
		return
	var preferred_distance := 76.0
	if absf(dx) > preferred_distance or absf(dy) > 18.0:
		var direction := Vector2(signf(dx), signf(dy) * 0.55).normalized()
		var speed := 30.0 if mattijuana_phase == 1 else (23.0 if mattijuana_phase == 2 else 20.0)
		mattijuana_boss.position += direction * speed * delta
		if is_instance_valid(visual):
			visual.flip_h = dx < 0.0
			visual.call("play_animation", "walk", 7.0 if mattijuana_phase == 1 else 5.0, true)
		mattijuana_boss.z_index = clampi(roundi(mattijuana_boss.position.y), 0, 1024)
		return
	if mattijuana_attack_cooldown <= 0.0 and player_invulnerable <= 0.0 and not player_recovery_active and (mattijuana_phase < 3 or absf(dx) <= 82.0):
		mattijuana_attack_cooldown = 1.65
		if is_instance_valid(visual):
			visual.flip_h = dx < 0.0
			visual.call("play_animation", "attack", 8.0 if mattijuana_phase == 1 else 5.0, false)
		_hurt_player(mattijuana_boss)
	elif is_instance_valid(visual) and mattijuana_phase >= 2 and bool(visual.call("is_animation_finished")):
		visual.call("play_animation", "idle", 4.0, true)


func _finish_mattijuana_encounter() -> void:
	if mattijuana_boss_state == "defeated":
		return
	mattijuana_boss_state = "defeated"
	mattijuana_boss_active = false
	if is_instance_valid(mattijuana_boss_hud_layer):
		mattijuana_boss_hud_layer.visible = false
	mattijuana_defeated = true
	if active_stage_id != "stage_two":
		stage_one_kill_count += 1
	active_slot_unlocked_stage2 = true
	if active_save_slot >= 0:
		_save_slot_progress()

	# Keep the final monster visible and motionless in combat logic while his
	# authored backward-fall frames play. These are the last two poses in the
	# existing three-frame monster recovery strip.
	# Double the previously tested playback rate and double its amplitude (+6 dB over the prior +4 dB setting).
	var demon_death_audio := _start_mattijuana_sequence_audio(MATTIJUANA_DEMON_DEATH_AUDIO, 2.24, 10.0)
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.call("play_animation", "fall", 2.0, false)
		while is_instance_valid(mattijuana_boss_visual) and not bool(mattijuana_boss_visual.call("is_animation_finished")):
			await get_tree().process_frame
	# Keep the final fall pose visible until the complete death cue has finished;
	# the existing victory fade and cutscene must not begin before this point.
	if is_instance_valid(demon_death_audio) and demon_death_audio.playing:
		await demon_death_audio.finished
	if is_instance_valid(demon_death_audio):
		demon_death_audio.queue_free()
	if not is_inside_tree() or not game_started:
		return
	await get_tree().create_timer(0.25).timeout
	if not is_inside_tree() or not game_started:
		return

	# The final source pose shows him trying to push himself up. Begin the
	# full-screen fade at the same time and let it cover the recovery pose.
	if is_instance_valid(mattijuana_boss_visual):
		mattijuana_boss_visual.call("play_animation", "recovery", 1.0, false)
	var fade_layer := CanvasLayer.new()
	fade_layer.name = "MattijuanaDefeatFade"
	fade_layer.layer = 105
	fade_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(fade_layer)
	var fade_overlay := ColorRect.new()
	fade_overlay.name = "MattijuanaDefeatFadeOverlay"
	fade_overlay.color = Color(0.0, 0.0, 0.0, 0.0)
	fade_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade_layer.add_child(fade_overlay)
	var fade_tween := create_tween()
	fade_tween.tween_property(fade_overlay, "color:a", 1.0, 1.25)

	if is_instance_valid(mattijuana_boss_visual):
		while is_instance_valid(mattijuana_boss_visual) and not bool(mattijuana_boss_visual.call("is_animation_finished")):
			await get_tree().process_frame
	await fade_tween.finished
	if not is_inside_tree() or not game_started:
		return

	if is_instance_valid(music_player):
		music_player.stop()
	if is_instance_valid(mattijuana_boss):
		mattijuana_boss.queue_free()
	mattijuana_boss = null
	mattijuana_boss_visual = null
	mattijuana_health_bar = null

	# Reveal the existing victory scene through the fade, then retain its
	# original spoken taunt and the unchanged post-boss phone conversation.
	await _show_mattijuana_victory_cutscene(fade_layer)
	if not is_inside_tree() or not game_started:
		return
	await _play_post_boss_phone_cinematic()
	if is_inside_tree() and game_started:
		# Stage Clear identity belongs to this completed run, never saved unlock progress.
		stage_clear_stage_number = 1
		_show_stage_one_clear_screen()


func _make_stage_clear_label(caption: String, font_size: int, color: Color = Color("#fffaf6")) -> Label:
	var label := Label.new()
	label.text = caption
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_font_override("font", _make_stage_select_font())
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color("#1a090e"))
	label.add_theme_constant_override("outline_size", 3)
	label.add_theme_color_override("font_shadow_color", Color(0.86, 0.025, 0.09, 0.95))
	label.add_theme_constant_override("shadow_offset_x", 3)
	label.add_theme_constant_override("shadow_offset_y", 4)
	label.add_theme_constant_override("shadow_outline_size", 8)
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return label


func _show_stage_one_clear_screen() -> void:
	if is_instance_valid(stage_clear_layer):
		return
	var stage_number := stage_clear_stage_number
	stage_clear_kill_total = stage_one_kill_count if stage_number == 1 else stage_two_clown_kill_count
	stage_clear_tally_finished = false
	stage_clear_sequence_complete = false
	stage_clear_skip_tally = false
	stage_clear_transition_started = false
	stage_clear_layer = CanvasLayer.new()
	stage_clear_layer.name = "StageOneClearLayer" if stage_number == 1 else "StageTwoClearLayer"
	stage_clear_layer.layer = 120
	stage_clear_layer.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(stage_clear_layer)

	var viewport_size := get_viewport_rect().size
	var center_x := viewport_size.x * 0.5
	var artwork := TextureRect.new()
	artwork.name = "StageClearArtwork"
	artwork.texture = STAGE_CLEAR_IMAGE
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	artwork.pivot_offset = viewport_size * 0.5
	artwork.scale = Vector2(1.025, 1.025)
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_clear_layer.add_child(artwork)
	var settle := create_tween()
	settle.set_trans(Tween.TRANS_SINE)
	settle.set_ease(Tween.EASE_OUT)
	settle.tween_property(artwork, "scale", Vector2.ONE, 1.35)

	# A feathered, translucent corridor keeps the center-road typography legible
	# while leaving the clowns and Gil visible at the edges of the supplied art.
	var corridor := ColorRect.new()
	corridor.name = "StageClearCenterCorridor"
	corridor.position = Vector2(viewport_size.x * 0.245, viewport_size.y * 0.035)
	corridor.size = Vector2(viewport_size.x * 0.51, viewport_size.y * 0.91)
	corridor.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var corridor_shader := Shader.new()
	corridor_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
void fragment() {
	float edge = min(UV.x, 1.0 - UV.x);
	float side_fade = smoothstep(0.0, 0.18, edge);
	float vertical_fade = smoothstep(0.0, 0.08, UV.y) * (1.0 - smoothstep(0.92, 1.0, UV.y));
	float alpha = side_fade * vertical_fade * 0.54;
	COLOR = vec4(0.012, 0.008, 0.018, alpha);
}
"""
	var corridor_material := ShaderMaterial.new()
	corridor_material.shader = corridor_shader
	corridor.material = corridor_material
	stage_clear_layer.add_child(corridor)

	# Catch taps anywhere during the count-up; after the sequence this same
	# surface becomes the continue interaction.
	var tap_surface := Button.new()
	tap_surface.name = "StageClearTapSurface"
	tap_surface.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	tap_surface.focus_mode = Control.FOCUS_NONE
	tap_surface.text = ""
	tap_surface.mouse_filter = Control.MOUSE_FILTER_STOP
	var transparent_style := StyleBoxFlat.new()
	transparent_style.bg_color = Color(0, 0, 0, 0)
	transparent_style.border_color = Color(0, 0, 0, 0)
	tap_surface.add_theme_stylebox_override("normal", transparent_style)
	tap_surface.add_theme_stylebox_override("hover", transparent_style)
	tap_surface.add_theme_stylebox_override("pressed", transparent_style)
	tap_surface.pressed.connect(_on_stage_clear_screen_tapped)
	stage_clear_layer.add_child(tap_surface)

	var heading_text := "STAGE ONE CLEARED" if stage_number == 1 else "STAGE TWO CLEARED"
	var heading := _make_stage_clear_label(heading_text, clampi(int(viewport_size.y * 0.085), 34, 66))
	heading.name = "StageClearHeading"
	heading.position = Vector2(0, viewport_size.y * 0.045)
	heading.size = Vector2(viewport_size.x, viewport_size.y * 0.105)
	heading.scale = Vector2(0.72, 0.72)
	heading.pivot_offset = heading.size * 0.5
	stage_clear_layer.add_child(heading)
	var title_settle := create_tween()
	title_settle.set_trans(Tween.TRANS_BACK)
	title_settle.set_ease(Tween.EASE_OUT)
	title_settle.tween_property(heading, "scale", Vector2.ONE, 0.62)

	var body_caption := _make_stage_clear_label("BODY COUNT:", clampi(int(viewport_size.y * 0.052), 22, 38))
	body_caption.name = "StageClearBodyCountCaption"
	body_caption.position = Vector2(center_x - 230.0, viewport_size.y * 0.235)
	body_caption.size = Vector2(250.0, 56.0)
	stage_clear_layer.add_child(body_caption)
	var tally_label := _make_stage_clear_label("0", clampi(int(viewport_size.y * 0.065), 28, 46))
	tally_label.name = "StageClearKillTally"
	tally_label.position = Vector2(center_x + 15.0, viewport_size.y * 0.235)
	tally_label.size = Vector2(100.0, 56.0)
	stage_clear_layer.add_child(tally_label)
	var pig_caption := _make_stage_clear_label("PIGS", clampi(int(viewport_size.y * 0.052), 22, 38))
	pig_caption.name = "StageClearPigCountCaption"
	pig_caption.position = Vector2(center_x - 230.0, viewport_size.y * 0.315)
	pig_caption.size = Vector2(250.0, 56.0)
	pig_caption.visible = stage_number == 2
	stage_clear_layer.add_child(pig_caption)
	var pig_tally_label := _make_stage_clear_label("0", clampi(int(viewport_size.y * 0.065), 28, 46))
	pig_tally_label.name = "StageClearPigTally"
	pig_tally_label.position = Vector2(center_x + 15.0, viewport_size.y * 0.315)
	pig_tally_label.size = Vector2(100.0, 56.0)
	pig_tally_label.visible = stage_number == 2
	stage_clear_layer.add_child(pig_tally_label)
	var pig_skull := TextureRect.new()
	pig_skull.name = "StageClearPigSkullCrosshair"
	pig_skull.texture = STAGE_CLEAR_SKULL
	pig_skull.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	pig_skull.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	pig_skull.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	pig_skull.position = Vector2(center_x + 118.0, viewport_size.y * 0.315 + 2.0)
	pig_skull.size = Vector2(54.0, 54.0)
	pig_skull.visible = stage_number == 2
	pig_skull.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_clear_layer.add_child(pig_skull)

	var skull := TextureRect.new()
	skull.name = "StageClearSkullCrosshair"
	skull.texture = STAGE_CLEAR_SKULL
	skull.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	skull.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	skull.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	skull.position = Vector2(center_x + 118.0, viewport_size.y * 0.235 + 2.0)
	skull.size = Vector2(54.0, 54.0)
	skull.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_clear_layer.add_child(skull)

	var bosses_heading := _make_stage_clear_label("BOSSES DEFEATED" if stage_number == 1 else "STAGE TWO COMPLETE", clampi(int(viewport_size.y * 0.052), 22, 38), Color("#ffd36a"))
	bosses_heading.name = "StageClearBossesHeading"
	bosses_heading.position = Vector2(0, viewport_size.y * 0.405)
	bosses_heading.size = Vector2(viewport_size.x, 44.0)
	bosses_heading.visible = false
	stage_clear_layer.add_child(bosses_heading)
	var davy_line := _make_stage_clear_label("✓ DAVY JONES", clampi(int(viewport_size.y * 0.046), 20, 32), Color("#75ff9a"))
	davy_line.name = "StageClearDavyJones"
	davy_line.position = Vector2(0, viewport_size.y * 0.485)
	davy_line.size = Vector2(viewport_size.x, 38.0)
	davy_line.visible = false
	stage_clear_layer.add_child(davy_line)
	var matt_line := _make_stage_clear_label("✓ MATTIJUANA", clampi(int(viewport_size.y * 0.046), 20, 32), Color("#75ff9a"))
	matt_line.name = "StageClearMattijuana"
	matt_line.position = Vector2(0, viewport_size.y * 0.555)
	matt_line.size = Vector2(viewport_size.x, 38.0)
	matt_line.visible = false
	stage_clear_layer.add_child(matt_line)

	var reward_label := _make_stage_clear_label("YOU'VE EARNED A BRICK OF COCAINE", clampi(int(viewport_size.y * 0.042), 18, 30))
	reward_label.name = "StageClearBrickRewardText"
	reward_label.position = Vector2(center_x - 310.0, viewport_size.y * 0.675)
	reward_label.size = Vector2(520.0, 88.0)
	reward_label.visible = false
	stage_clear_layer.add_child(reward_label)
	var brick_glow := ColorRect.new()
	brick_glow.name = "StageClearBrickGlow"
	brick_glow.position = Vector2(center_x + 188.0, viewport_size.y * 0.645)
	brick_glow.size = Vector2(148.0, 128.0)
	brick_glow.visible = false
	brick_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var brick_glow_shader := Shader.new()
	brick_glow_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
	vec2 p = (UV - vec2(0.5)) * 2.0;
	float glow = exp(-dot(p, p) * 3.2) * 0.52;
	COLOR = vec4(1.0, 0.48, 0.08, glow);
}
"""
	var brick_glow_material := ShaderMaterial.new()
	brick_glow_material.shader = brick_glow_shader
	brick_glow.material = brick_glow_material
	stage_clear_layer.add_child(brick_glow)
	var brick := TextureRect.new()
	brick.name = "StageClearBrickOneUp"
	brick.texture = STAGE_CLEAR_BRICK
	brick.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	brick.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT
	brick.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	brick.position = Vector2(center_x + 210.0, viewport_size.y * 0.655)
	brick.size = Vector2(104.0, 104.0)
	brick.modulate = Color(1.0, 0.94, 0.72, 1.0)
	brick.scale = Vector2(0.45, 0.45)
	brick.pivot_offset = brick.size * 0.5
	brick.visible = false
	brick.mouse_filter = Control.MOUSE_FILTER_IGNORE
	stage_clear_layer.add_child(brick)

	var continue_button := Button.new()
	continue_button.name = "StageClearContinuePrompt"
	continue_button.text = "Click here to continue"
	continue_button.position = Vector2(viewport_size.x * 0.12, viewport_size.y * 0.855)
	continue_button.size = Vector2(viewport_size.x * 0.76, 58.0)
	continue_button.visible = false
	continue_button.focus_mode = Control.FOCUS_NONE
	continue_button.mouse_filter = Control.MOUSE_FILTER_STOP
	continue_button.add_theme_font_override("font", _make_stage_select_font())
	continue_button.add_theme_font_size_override("font_size", clampi(int(viewport_size.y * 0.043), 20, 30))
	continue_button.add_theme_color_override("font_color", Color("#fffaf6"))
	continue_button.add_theme_color_override("font_hover_color", Color("#ffd36a"))
	continue_button.add_theme_color_override("font_pressed_color", Color("#75ff9a"))
	var continue_style := StyleBoxFlat.new()
	continue_style.bg_color = Color(0.055, 0.012, 0.025, 0.78)
	continue_style.border_color = Color("#d94b58")
	continue_style.set_border_width_all(2)
	continue_style.set_corner_radius_all(10)
	continue_button.add_theme_stylebox_override("normal", continue_style)
	continue_button.add_theme_stylebox_override("hover", continue_style)
	continue_button.add_theme_stylebox_override("pressed", continue_style)
	continue_button.pressed.connect(_on_stage_clear_screen_tapped)
	stage_clear_layer.add_child(continue_button)

	stage_clear_music_player = AudioStreamPlayer.new()
	stage_clear_music_player.name = "StageClearThemePlayer"
	stage_clear_music_player.stream = STAGE_CLEAR_THEME
	stage_clear_music_player.volume_db = -7.0
	stage_clear_layer.add_child(stage_clear_music_player)
	stage_clear_music_player.play()
	if is_instance_valid(music_player):
		music_player.stop()

	call_deferred("_run_stage_clear_sequence", tally_label, pig_tally_label, bosses_heading, davy_line, matt_line, reward_label, brick_glow, brick, continue_button, stage_number)


func _run_stage_clear_sequence(tally_label: Label, pig_tally_label: Label, bosses_heading: Label, davy_line: Label, matt_line: Label, reward_label: Label, brick_glow: ColorRect, brick: TextureRect, continue_button: Button, stage_number: int) -> void:
	if not is_instance_valid(stage_clear_layer):
		return
	var count_audio: AudioStreamPlayer
	var counter_stream := _make_stage_clear_counter_sound()
	if counter_stream != null and is_instance_valid(stage_clear_layer):
		count_audio = AudioStreamPlayer.new()
		count_audio.name = "StageClearProceduralCounterAudio"
		count_audio.stream = counter_stream
		count_audio.volume_db = -3.0
		stage_clear_layer.add_child(count_audio)
		count_audio.play()

	# The tally is time-driven, never gated by AudioStreamPlayer.finished.
	# Some Android audio backends can omit that signal when playback is
	# interrupted or the stream is unavailable.
	var duration := 1.45
	var steps := 42
	for step in range(steps + 1):
		if not is_instance_valid(stage_clear_layer):
			return
		var progress := float(step) / float(steps)
		tally_label.text = str(roundi(float(stage_clear_kill_total) * progress))
		if stage_number == 2 and is_instance_valid(pig_tally_label):
			pig_tally_label.text = str(roundi(float(stage_two_pig_kill_count) * progress))
		if stage_clear_skip_tally:
			break
		await get_tree().create_timer(duration / float(steps), true).timeout
	tally_label.text = str(stage_clear_kill_total)
	if stage_number == 2 and is_instance_valid(pig_tally_label):
		pig_tally_label.text = str(stage_two_pig_kill_count)
	stage_clear_tally_finished = true
	if is_instance_valid(count_audio):
		count_audio.stop()
		count_audio.queue_free()
	if stage_clear_skip_tally:
		_finish_stage_clear_reveal()
		return
	_play_stage_clear_reward_chime(1760.0)
	if not is_instance_valid(stage_clear_layer):
		return

	if stage_number == 1 and is_instance_valid(bosses_heading):
		bosses_heading.visible = true
		bosses_heading.scale = Vector2(0.78, 0.78)
		var bosses_pop := create_tween()
		bosses_pop.set_trans(Tween.TRANS_BACK)
		bosses_pop.set_ease(Tween.EASE_OUT)
		bosses_pop.tween_property(bosses_heading, "scale", Vector2.ONE, 0.28)
	await get_tree().create_timer(0.30, true).timeout
	if stage_clear_skip_tally:
		_finish_stage_clear_reveal()
		return
	if stage_number == 1:
		if is_instance_valid(davy_line):
			davy_line.visible = true
			davy_line.scale = Vector2(0.72, 0.72)
			var davy_pop := create_tween()
			davy_pop.set_trans(Tween.TRANS_BACK)
			davy_pop.set_ease(Tween.EASE_OUT)
			davy_pop.tween_property(davy_line, "scale", Vector2.ONE, 0.22)
		_play_stage_clear_reward_chime(880.0)
		await get_tree().create_timer(0.24, true).timeout
		if stage_clear_skip_tally:
			_finish_stage_clear_reveal()
			return
		await get_tree().create_timer(0.22, true).timeout
		if is_instance_valid(matt_line):
			matt_line.visible = true
			matt_line.scale = Vector2(0.72, 0.72)
			var matt_pop := create_tween()
			matt_pop.set_trans(Tween.TRANS_BACK)
			matt_pop.set_ease(Tween.EASE_OUT)
			matt_pop.tween_property(matt_line, "scale", Vector2.ONE, 0.22)
		_play_stage_clear_reward_chime(1046.5)
		await get_tree().create_timer(0.24, true).timeout
		if stage_clear_skip_tally:
			_finish_stage_clear_reveal()
			return
		await get_tree().create_timer(0.28, true).timeout
	else:
		# Stage Two has no Stage One boss labels; keep the shared reveal pacing.
		await get_tree().create_timer(0.45, true).timeout

	if is_instance_valid(reward_label):
		reward_label.visible = true
		reward_label.modulate.a = 0.0
	if is_instance_valid(brick_glow):
		brick_glow.visible = true
		brick_glow.modulate.a = 0.0
	if is_instance_valid(brick):
		brick.visible = true
		brick.modulate.a = 0.0
		brick.scale = Vector2(0.45, 0.45)
	var reward_pop := create_tween()
	reward_pop.set_parallel(true)
	reward_pop.set_trans(Tween.TRANS_BACK)
	reward_pop.set_ease(Tween.EASE_OUT)
	if is_instance_valid(reward_label):
		reward_pop.tween_property(reward_label, "modulate:a", 1.0, 0.28)
	if is_instance_valid(brick_glow):
		reward_pop.tween_property(brick_glow, "modulate:a", 0.85, 0.38)
	if is_instance_valid(brick):
		reward_pop.tween_property(brick, "modulate:a", 1.0, 0.28)
		reward_pop.tween_property(brick, "scale", Vector2.ONE, 0.48)
	if not stage_clear_reward_claimed:
		stage_clear_reward_claimed = true
		player_lives = mini(player_lives + 1, 99)
		_update_health_display()
		_save_slot_progress()
	_play_stage_clear_reward_chime(1318.5)
	await get_tree().create_timer(0.50, true).timeout
	if not is_instance_valid(stage_clear_layer):
		return
	if stage_clear_skip_tally:
		_finish_stage_clear_reveal()
		return
	if is_instance_valid(continue_button):
		continue_button.visible = true
		stage_clear_prompt_pulse = create_tween().bind_node(continue_button).set_loops()
		stage_clear_prompt_pulse.tween_property(continue_button, "modulate", Color(1.0, 0.76, 0.72, 1.0), 0.72)
		stage_clear_prompt_pulse.tween_property(continue_button, "modulate", Color.WHITE, 0.72)
	stage_clear_sequence_complete = true


func _finish_stage_clear_reveal() -> void:
	if not is_instance_valid(stage_clear_layer):
		return
	stage_clear_tally_finished = true
	var tally := stage_clear_layer.get_node_or_null("StageClearKillTally") as Label
	if is_instance_valid(tally):
		tally.text = str(stage_clear_kill_total)
	var pig_tally := stage_clear_layer.get_node_or_null("StageClearPigTally") as Label
	if is_instance_valid(pig_tally):
		pig_tally.text = str(stage_two_pig_kill_count)
	for node_name in ["StageClearBossesHeading", "StageClearDavyJones", "StageClearMattijuana", "StageClearBrickRewardText", "StageClearBrickGlow", "StageClearBrickOneUp", "StageClearContinuePrompt"]:
		var section := stage_clear_layer.get_node_or_null(node_name) as CanvasItem
		if is_instance_valid(section):
			section.visible = true
			section.modulate = Color.WHITE
	if stage_clear_stage_number == 2:
		for node_name in ["StageClearDavyJones", "StageClearMattijuana", "StageClearBossesHeading"]:
			var stage_one_only := stage_clear_layer.get_node_or_null(node_name) as CanvasItem
			if is_instance_valid(stage_one_only):
				stage_one_only.visible = false
	var brick := stage_clear_layer.get_node_or_null("StageClearBrickOneUp") as Control
	if is_instance_valid(brick):
		brick.scale = Vector2.ONE
	if not stage_clear_reward_claimed:
		stage_clear_reward_claimed = true
		player_lives = mini(player_lives + 1, 99)
		_update_health_display()
		_save_slot_progress()
	stage_clear_sequence_complete = true


func _on_stage_clear_screen_tapped() -> void:
	if not stage_clear_tally_finished:
		stage_clear_skip_tally = true
		return
	if not stage_clear_sequence_complete:
		stage_clear_skip_tally = true
		_finish_stage_clear_reveal()
		return
	_continue_from_stage_clear()


func _continue_from_stage_clear() -> void:
	if not stage_clear_sequence_complete or not game_started or stage_clear_transition_started:
		return
	stage_clear_transition_started = true
	_play_title_click()
	if is_instance_valid(stage_clear_music_player) and stage_clear_music_player.playing:
		var fade_music := create_tween()
		fade_music.tween_property(stage_clear_music_player, "volume_db", -48.0, 0.85)
		await get_tree().create_timer(0.9, true).timeout
		if is_instance_valid(stage_clear_music_player):
			stage_clear_music_player.stop()
	_complete_game_return("stage_select")


func _make_stage_clear_counter_sound() -> AudioStreamWAV:
	var duration := 1.72
	var sample_rate := MUSIC_RATE
	var sample_count := int(duration * sample_rate)
	var pcm := PackedByteArray()
	pcm.resize(sample_count * 2)
	for i in range(sample_count):
		var time := float(i) / float(sample_rate)
		var sample := 0.0
		var tick_index := int(time / 0.045)
		var tick_time := fposmod(time, 0.045)
		if tick_time < 0.007:
			var tick_envelope := exp(-tick_time * 620.0)
			sample += sin(TAU * (1850.0 + float(tick_index % 4) * 115.0) * tick_time) * tick_envelope * 0.22
		if time >= 1.48:
			var chime_time := time - 1.48
			for note in [880.0, 1320.0, 1760.0]:
				sample += sin(TAU * note * chime_time) * exp(-chime_time * 5.2) * 0.12
		pcm.encode_s16(i * 2, int(clampf(sample, -0.9, 0.9) * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = sample_rate
	wav.stereo = false
	wav.data = pcm
	return wav


func _play_stage_clear_reward_chime(frequency: float) -> void:
	if not is_instance_valid(stage_clear_layer):
		return
	var duration := 0.42
	var sample_rate := MUSIC_RATE
	var sample_count := int(duration * sample_rate)
	var pcm := PackedByteArray()
	pcm.resize(sample_count * 2)
	for i in range(sample_count):
		var time := float(i) / float(sample_rate)
		var envelope := minf(1.0, time * 45.0) * exp(-time * 6.0)
		var tone := sin(TAU * frequency * time) + sin(TAU * frequency * 2.01 * time) * 0.22
		pcm.encode_s16(i * 2, int(clampf(tone * envelope * 0.22, -0.9, 0.9) * 32767.0))
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = sample_rate
	wav.stereo = false
	wav.data = pcm
	var chime := AudioStreamPlayer.new()
	chime.stream = wav
	chime.volume_db = -4.0
	stage_clear_layer.add_child(chime)
	chime.play()
	chime.finished.connect(chime.queue_free)


func _show_mattijuana_victory_cutscene(fade_layer: CanvasLayer = null) -> void:
	var viewport_size := get_viewport_rect().size
	var victory_layer := CanvasLayer.new()
	victory_layer.name = "MattijuanaVictoryCutscene"
	victory_layer.layer = 110
	add_child(victory_layer)
	var victory_root := Control.new()
	victory_root.name = "MattijuanaVictoryRoot"
	victory_root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	if is_instance_valid(fade_layer):
		victory_root.modulate.a = 0.0
	victory_layer.add_child(victory_root)

	# Display the original victory image edge-to-edge, without a duplicate
	# backdrop or aspect-cover crop. This fills the viewport exactly.
	var artwork := TextureRect.new()
	artwork.name = "MattijuanaVictoryArtwork"
	artwork.texture = MATTIJUANA_VICTORY_IMAGE
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	victory_root.add_child(artwork)

	# Night grading is a separate translucent layer; the source artwork is untouched.
	var night_grade := ColorRect.new()
	night_grade.name = "VictoryNightGrade"
	night_grade.color = Color(0.018, 0.030, 0.072, 0.42)
	night_grade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	night_grade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	victory_root.add_child(night_grade)

	# A distinct shader layer adds slow, soft, low-lying cool fog without blurring the art.
	var fog_overlay := ColorRect.new()
	fog_overlay.name = "VictoryDriftingFog"
	fog_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fog_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var fog_shader := Shader.new()
	fog_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
void fragment() {
	float t = TIME * 0.012;
	float wave_a = sin(UV.x * 8.2 + t + sin(UV.y * 2.1 - t * 0.22) * 0.72);
	float wave_b = sin(UV.x * 13.4 - t * 0.68 + sin(UV.y * 1.8 + t * 0.17) * 0.61);
	float cloud = 0.54 + (wave_a * 0.62 + wave_b * 0.38) * 0.23;
	float center = 0.78 + sin(UV.x * 2.0 + t * 0.27) * 0.035;
	float lower_edge = smoothstep(0.48, 0.64, UV.y);
	float upper_edge = 1.0 - smoothstep(center, center + 0.20, UV.y);
	float fog_alpha = lower_edge * upper_edge * mix(0.025, 0.16, smoothstep(0.20, 0.86, cloud));
	COLOR = vec4(0.39, 0.47, 0.62, fog_alpha);
}
"""
	var fog_material := ShaderMaterial.new()
	fog_material.shader = fog_shader
	fog_overlay.material = fog_material
	victory_root.add_child(fog_overlay)

	# Separate ember and smoke particle layers sit in front of the fallen boss artwork.
	var soft_particle := _make_title_particle_texture()
	var ember_ramp := _make_title_particle_ramp(
		Color(1.0, 0.82, 0.42, 0.92),
		Color(1.0, 0.30, 0.045, 0.70),
		Color(0.72, 0.08, 0.01, 0.0)
	)
	var embers := CPUParticles2D.new()
	embers.name = "VictoryRisingEmbers"
	embers.amount = 48
	embers.lifetime = 3.4
	embers.preprocess = 2.0
	embers.emitting = true
	embers.local_coords = false
	embers.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	embers.emission_rect_extents = Vector2(viewport_size.x * 0.40, viewport_size.y * 0.10)
	embers.direction = Vector2(-0.10, -1.0)
	embers.spread = 34.0
	embers.gravity = Vector2(2.0, -8.0)
	embers.initial_velocity_min = 10.0
	embers.initial_velocity_max = 30.0
	embers.angular_velocity_min = -34.0
	embers.angular_velocity_max = 34.0
	embers.scale_amount_min = 0.20
	embers.scale_amount_max = 0.72
	embers.color = Color(1.0, 0.60, 0.20, 1.0)
	embers.color_ramp = ember_ramp
	embers.texture = soft_particle
	embers.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	embers.position = Vector2(viewport_size.x * 0.50, viewport_size.y * 0.82)
	embers.z_index = 20
	victory_root.add_child(embers)

	var smoke := CPUParticles2D.new()
	smoke.name = "VictoryGroundSmoke"
	smoke.amount = 18
	smoke.lifetime = 7.0
	smoke.preprocess = 2.5
	smoke.emitting = true
	smoke.local_coords = false
	smoke.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	smoke.emission_rect_extents = Vector2(viewport_size.x * 0.43, viewport_size.y * 0.08)
	smoke.direction = Vector2(1.0, -0.10)
	smoke.spread = 22.0
	smoke.gravity = Vector2(3.0, -1.2)
	smoke.initial_velocity_min = 2.5
	smoke.initial_velocity_max = 7.0
	smoke.scale_amount_min = 0.85
	smoke.scale_amount_max = 1.8
	smoke.color = Color(0.48, 0.56, 0.70, 0.17)
	smoke.texture = soft_particle
	smoke.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	smoke.position = Vector2(viewport_size.x * 0.50, viewport_size.y * 0.87)
	smoke.z_index = 18
	victory_root.add_child(smoke)

	# Keep the victory screen artwork clean; the existing spoken dialogue plays without an on-screen transcript.
	var victory_voice := AudioStreamPlayer.new()
	victory_voice.name = "MattijuanaVictoryVoice"
	victory_voice.stream = MATTIJUANA_VICTORY_AUDIO
	victory_voice.volume_db = 0.0
	victory_root.add_child(victory_voice)
	victory_voice.play()
	if is_instance_valid(fade_layer):
		var reveal_tween := create_tween()
		reveal_tween.tween_property(victory_root, "modulate:a", 1.0, 0.9)
		await reveal_tween.finished
		if is_instance_valid(fade_layer):
			fade_layer.queue_free()
	await victory_voice.finished
	# Keep the clean victory artwork covering gameplay until the phone scene
	# has faded fully to black. This prevents Woodlawn Park/Johnny flashing back.
	if is_instance_valid(victory_layer):
		victory_layer.layer = 39



func _play_post_boss_phone_cinematic() -> void:
	if post_boss_phone_cinematic_active:
		return
	post_boss_phone_cinematic_active = true
	post_boss_phone_cinematic_layer = CanvasLayer.new()
	post_boss_phone_cinematic_layer.name = "PostBossJohnGilPhoneCinematic"
	post_boss_phone_cinematic_layer.layer = 40
	add_child(post_boss_phone_cinematic_layer)

	# Fade the actual victory image to black before revealing the new scene.
	var fade := ColorRect.new()
	fade.name = "PhoneCinematicFade"
	fade.color = Color(0.0, 0.0, 0.0, 0.0)
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade.z_index = 100
	post_boss_phone_cinematic_layer.add_child(fade)
	await _fade_phone_cinematic(fade, 1.0, 0.65)

	# The phone cinematic is now fully black and sits above the victory layer.
	# Remove the victory artwork only after this cover is established.
	var completed_victory_layer := get_node_or_null("MattijuanaVictoryCutscene")
	if is_instance_valid(completed_victory_layer):
		completed_victory_layer.queue_free()

	var artwork := TextureRect.new()
	artwork.name = "PhoneCinematicArtwork"
	artwork.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	artwork.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	artwork.texture = POST_BOSS_PHONE_SCENE_JOHNNY
	post_boss_phone_cinematic_layer.add_child(artwork)

	# Atmosphere stays on independent layers so the supplied illustrations
	# remain untouched. Johnny's carnival embers are present on both scenes.
	var ember_texture := _make_phone_cinematic_particle_texture()
	var carnival_embers := _make_phone_cinematic_particles(
		"JohnnyCarnivalEmbers", ember_texture, Vector2(720.0, 560.0),
		Vector2(250.0, 300.0), 22, Color(1.0, 0.36, 0.08, 0.72),
		18.0, 42.0, 0.55, 1.05, 6.5
	)
	post_boss_phone_cinematic_layer.add_child(carnival_embers)

	# Animated, low-lying rolling fog on Johnny's solo carnival shot. The shader
	# is an independent translucent layer; the original illustration stays crisp.
	var carnival_fog := ColorRect.new()
	carnival_fog.name = "JohnnyCarnivalRollingFog"
	carnival_fog.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	carnival_fog.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var carnival_fog_shader := Shader.new()
	carnival_fog_shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_mix;
void fragment() {
	float t = TIME * 0.018;
	float a = sin(UV.x * 7.4 + t + sin(UV.y * 2.0 - t * 0.3) * 0.8);
	float b = sin(UV.x * 12.6 - t * 0.7 + sin(UV.y * 1.5 + t * 0.2) * 0.65);
	float turbulence = 0.5 + (a * 0.58 + b * 0.42) * 0.25;
	float ground = smoothstep(0.52, 0.72, UV.y);
	float rolling_edge = 0.78 + sin(UV.x * 3.0 - t * 0.22) * 0.045;
	float height_mask = 1.0 - smoothstep(rolling_edge, rolling_edge + 0.17, UV.y);
	float alpha = ground * height_mask * mix(0.035, 0.19, smoothstep(0.18, 0.82, turbulence));
	COLOR = vec4(0.42, 0.48, 0.60, alpha);
}
"""
	var carnival_fog_material := ShaderMaterial.new()
	carnival_fog_material.shader = carnival_fog_shader
	carnival_fog.material = carnival_fog_material
	carnival_fog.z_index = 15
	post_boss_phone_cinematic_layer.add_child(carnival_fog)
	await _fade_phone_cinematic(fade, 0.0, 0.8)

	# The first supplied image stays on screen for the complete ringing track.
	await _play_post_boss_phone_audio(POST_BOSS_PHONE_RING, "PhoneRinging")
	if not is_instance_valid(post_boss_phone_cinematic_layer):
		return

	# Fade fully through black before changing to the supplied split-screen art.
	await _fade_phone_cinematic(fade, 1.0, 0.45)
	artwork.texture = POST_BOSS_PHONE_SCENE_SPLIT

	var gil_smoke := _make_phone_cinematic_particles(
		"GilBedroomSmoke", ember_texture, Vector2(240.0, 560.0),
		Vector2(220.0, 300.0), 20, Color(0.72, 0.76, 0.78, 0.28),
		7.0, 20.0, 1.0, 2.0, 8.0
	)
	post_boss_phone_cinematic_layer.add_child(gil_smoke)

	var left_dim := ColorRect.new()
	left_dim.name = "GilInactiveSpeakerDim"
	left_dim.anchor_left = 0.0
	left_dim.anchor_top = 0.0
	left_dim.anchor_right = 0.5
	left_dim.anchor_bottom = 1.0
	left_dim.color = Color(0.0, 0.0, 0.0, 1.0)
	left_dim.modulate.a = 0.0
	left_dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	post_boss_phone_cinematic_layer.add_child(left_dim)

	var right_dim := ColorRect.new()
	right_dim.name = "JohnnyInactiveSpeakerDim"
	right_dim.anchor_left = 0.5
	right_dim.anchor_top = 0.0
	right_dim.anchor_right = 1.0
	right_dim.anchor_bottom = 1.0
	right_dim.color = Color(0.0, 0.0, 0.0, 1.0)
	right_dim.modulate.a = 0.48
	right_dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	post_boss_phone_cinematic_layer.add_child(right_dim)

	await _fade_phone_cinematic(fade, 0.0, 0.45)
	# Gil answers first: emphasize the left half without blurring either
	# character. Then smoothly hand focus to Johnny and back to Gil.
	await _play_post_boss_phone_audio(POST_BOSS_PHONE_GIL_ANSWER, "GilAnswersPhone")
	await _set_phone_speaker_focus(left_dim, right_dim, false)
	await _play_post_boss_phone_audio(POST_BOSS_PHONE_JOHNNY_LINE, "JohnnyPhoneDialogue")
	await _set_phone_speaker_focus(left_dim, right_dim, true)
	await _play_post_boss_phone_audio(POST_BOSS_PHONE_GIL_REPLY, "GilPhoneReply")

	await _fade_phone_cinematic(fade, 1.0, 0.8)
	if is_instance_valid(post_boss_phone_cinematic_layer):
		post_boss_phone_cinematic_layer.queue_free()
	post_boss_phone_cinematic_layer = null
	post_boss_phone_audio_player = null
	post_boss_phone_cinematic_active = false


func _play_post_boss_phone_audio(stream: AudioStream, player_name: String) -> void:
	if not is_instance_valid(post_boss_phone_cinematic_layer):
		return
	post_boss_phone_audio_player = AudioStreamPlayer.new()
	post_boss_phone_audio_player.name = player_name
	post_boss_phone_audio_player.stream = stream
	post_boss_phone_audio_player.volume_db = 0.0
	post_boss_phone_cinematic_layer.add_child(post_boss_phone_audio_player)
	post_boss_phone_audio_player.play()
	await post_boss_phone_audio_player.finished
	if is_instance_valid(post_boss_phone_audio_player):
		post_boss_phone_audio_player.queue_free()
	post_boss_phone_audio_player = null


func _fade_phone_cinematic(fade: ColorRect, target_alpha: float, duration: float) -> void:
	if not is_instance_valid(fade):
		return
	var tween := create_tween()
	tween.tween_property(fade, "color:a", target_alpha, duration)
	await tween.finished


func _set_phone_speaker_focus(left_dim: ColorRect, right_dim: ColorRect, gil_active: bool) -> void:
	if not is_instance_valid(left_dim) or not is_instance_valid(right_dim):
		return
	var target_left := 0.0 if gil_active else 0.52
	var target_right := 0.52 if gil_active else 0.0
	var tween := create_tween()
	tween.set_parallel(true)
	tween.tween_property(left_dim, "modulate:a", target_left, 0.55)
	tween.tween_property(right_dim, "modulate:a", target_right, 0.55)
	await tween.finished


func _make_phone_cinematic_particle_texture() -> Texture2D:
	var image := Image.create(32, 32, false, Image.FORMAT_RGBA8)
	for y in range(32):
		for x in range(32):
			var distance := Vector2(x - 15.5, y - 15.5).length() / 15.5
			var alpha := pow(maxf(0.0, 1.0 - distance), 2.2)
			image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
	return ImageTexture.create_from_image(image)


func _make_phone_cinematic_particles(
	particle_name: String,
	particle_texture: Texture2D,
	emitter_position: Vector2,
	emitter_extents: Vector2,
	particle_amount: int,
	particle_color: Color,
	velocity_min: float,
	velocity_max: float,
	scale_min: float,
	scale_max: float,
	particle_lifetime: float
) -> CPUParticles2D:
	var particles := CPUParticles2D.new()
	particles.name = particle_name
	particles.position = emitter_position
	particles.amount = particle_amount
	particles.lifetime = particle_lifetime
	particles.emitting = true
	particles.texture = particle_texture
	particles.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	particles.emission_rect_extents = emitter_extents
	particles.direction = Vector2(-0.12, -1.0)
	particles.spread = 22.0
	particles.gravity = Vector2(0.0, -13.0)
	particles.initial_velocity_min = velocity_min
	particles.initial_velocity_max = velocity_max
	particles.scale_amount_min = scale_min
	particles.scale_amount_max = scale_max
	particles.color = particle_color
	particles.z_index = 8
	return particles


func _show_mattijuana_intro() -> void:
	# Keep the authored voice line and music ducking, but never create an
	# on-screen dialogue panel or instructional text during this boss encounter.
	if is_instance_valid(mattijuana_dialogue_layer):
		mattijuana_dialogue_layer.queue_free()
	mattijuana_dialogue_layer = CanvasLayer.new()
	mattijuana_dialogue_layer.layer = 30
	add_child(mattijuana_dialogue_layer)
	if is_instance_valid(music_player) and music_player.playing:
		music_player.volume_db = DAVY_DIALOGUE_MUSIC_VOLUME_DB
	mattijuana_voice_player = AudioStreamPlayer.new()
	mattijuana_voice_player.stream = MATTIJUANA_INTRO_VOICE
	mattijuana_voice_player.volume_db = 0.0
	mattijuana_dialogue_layer.add_child(mattijuana_voice_player)
	mattijuana_voice_player.play()

func _begin_woodlawn_playground_transition() -> void:
	if street_transition_active or current_street != "WOODLAWN PARK":
		return
	_clear_touch_directions()
	street_transition_active = true
	player.velocity = Vector2.ZERO
	player.get_child(0).set("walking", false)

	var transition_layer := CanvasLayer.new()
	transition_layer.layer = 100
	add_child(transition_layer)

	var fade := ColorRect.new()
	fade.color = Color(0.0, 0.0, 0.0, 0.0)
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	transition_layer.add_child(fade)

	var fade_to_black := create_tween()
	fade_to_black.tween_property(fade, "color:a", 1.0, 0.38)
	await fade_to_black.finished

	var forward_view := TextureRect.new()
	forward_view.texture = WOODLAWN_PLAYGROUND_BRIEFING_IMAGE
	forward_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	forward_view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	forward_view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	forward_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	forward_view.material = ENVIRONMENTAL_ATMOSPHERE.create_cutscene_atmosphere_material()
	transition_layer.add_child(forward_view)

	# Match the established navy-and-gold street briefing template.
	var briefing_panel := PanelContainer.new()
	briefing_panel.anchor_left = 0.10
	briefing_panel.anchor_right = 0.90
	briefing_panel.anchor_top = 0.70
	briefing_panel.anchor_bottom = 0.94
	briefing_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var briefing_style := StyleBoxFlat.new()
	briefing_style.bg_color = Color("#08070c")
	briefing_style.border_color = Color("#b10e2d")
	briefing_style.set_border_width_all(2)
	briefing_style.set_corner_radius_all(4)
	briefing_style.shadow_color = Color(0.72, 0.0, 0.10, 0.62)
	briefing_style.shadow_size = 14
	briefing_panel.add_theme_stylebox_override("panel", briefing_style)
	transition_layer.add_child(briefing_panel)

	var briefing_margin := MarginContainer.new()
	briefing_margin.add_theme_constant_override("margin_left", 18)
	briefing_margin.add_theme_constant_override("margin_right", 18)
	briefing_margin.add_theme_constant_override("margin_top", 10)
	briefing_margin.add_theme_constant_override("margin_bottom", 10)
	briefing_panel.add_child(briefing_margin)

	var briefing_content := VBoxContainer.new()
	briefing_content.add_theme_constant_override("separation", 6)
	briefing_margin.add_child(briefing_content)

	var street_title := Label.new()
	street_title.text = "Now entering Woodlawn Park."
	street_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	street_title.add_theme_font_size_override("font_size", 25)
	street_title.add_theme_color_override("font_color", Color("#f2c879"))
	street_title.add_theme_color_override("font_shadow_color", Color("#142332"))
	street_title.add_theme_constant_override("shadow_offset_x", 2)
	street_title.add_theme_constant_override("shadow_offset_y", 2)
	street_title.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(street_title)

	var objective := Label.new()
	objective.text = "Make your way through the park to the playground."
	objective.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	objective.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective.add_theme_font_size_override("font_size", 18)
	objective.add_theme_color_override("font_color", Color("#fff4d5"))
	objective.add_theme_color_override("font_shadow_color", Color("#142332"))
	objective.add_theme_constant_override("shadow_offset_x", 1)
	objective.add_theme_constant_override("shadow_offset_y", 1)
	objective.mouse_filter = Control.MOUSE_FILTER_IGNORE
	briefing_content.add_child(objective)

	var reveal := create_tween()
	reveal.tween_property(fade, "color:a", 0.0, 0.55)
	await reveal.finished
	await _run_stage_one_briefing_loading_timer(transition_layer, BRIEFING_DISPLAY_SECONDS)

	var cover := create_tween()
	cover.tween_property(fade, "color:a", 1.0, 0.45)
	await cover.finished

	street_panorama = _normalize_street_panorama(WOODLAWN_PLAYGROUND_IMAGE, "Woodlawn Playground")
	world_end = float(street_panorama.get_width())
	current_street = "WOODLAWN PARK PLAYGROUND"
	# This is a separate panorama: give it its own complete atmosphere coverage.
	_setup_horror_atmosphere()
	active_slot_area = "Woodlawn Park Playground"
	# The separate park checkpoint unlocks only when the player reaches the
	# actual park/playground section, not when entering Leaside Drive B.
	active_slot_unlocked_woodlawn_park_checkpoint = true
	_save_slot_progress()
	# The second section starts at the far-right end, facing left.
	player.position = Vector2(world_end - 320.0, 475.0)
	player.velocity = Vector2.ZERO
	var park_visual := player.get_child(0) as Sprite2D
	park_visual.set("facing", -1.0)
	park_visual.set("depth_direction", 0.0)
	park_visual.set("walking", false)
	park_visual.set("action_kind", "")
	park_visual.set("action_timer", 0.0)
	park_visual.modulate = Color.WHITE
	park_visual.show()

	_clear_street_obstacles()
	_spawn_level_enemies()
	_create_mattijuana_waiting()

	# Reset the camera for this independent panorama, retaining the proven
	# Woodlawn framing approach and preventing stale camera limits.
	for child in player.get_children():
		if child is Camera2D:
			var old_camera := child as Camera2D
			old_camera.enabled = false
			player.remove_child(old_camera)
			old_camera.free()

	var camera := Camera2D.new()
	camera.position = Vector2(0.0, 256.0 - player.position.y)
	camera.zoom = Vector2(1.0546875, 1.0546875)
	camera.position_smoothing_enabled = true
	camera.position_smoothing_speed = 5.0
	camera.limit_left = 0
	camera.limit_right = int(world_end)
	camera.limit_top = 0
	camera.limit_bottom = 512
	player.add_child(camera)
	await get_tree().process_frame

	var visible_half_width := camera.get_viewport_rect().size.x / (2.0 * camera.zoom.x)
	var min_camera_center := float(camera.limit_left) + visible_half_width
	var max_camera_center := float(camera.limit_right) - visible_half_width
	var camera_center_x := clampf(player.global_position.x, min_camera_center, max_camera_center)
	camera.position = Vector2(camera_center_x - player.global_position.x, 256.0 - player.position.y)
	camera.make_current()
	camera.reset_smoothing()
	camera.force_update_scroll()

	_update_location()
	queue_redraw()
	var reveal_playground := create_tween()
	reveal_playground.tween_property(fade, "color:a", 0.0, 0.65)
	await reveal_playground.finished
	transition_layer.queue_free()
	street_transition_active = false


func _update_location() -> void:
	if location_label == null:
		return
	var x := player.position.x
	if current_street == "McRAE DRIVE":
		location_label.text = "McCRAE DRIVE"
		return
	if current_street == "LEASIDE DRIVE":
		location_label.text = "LEASIDE DRIVE"
		return
	if current_street == "WOODLAWN PARK" or current_street == "WOODLAWN PARK PLAYGROUND":
		location_label.text = "WOODLAWN PARK"
		return
	var distance_from_home := world_end - x
	if distance_from_home < 1500.0:
		location_label.text = "NEWLEAF CRESCENT"
	elif distance_from_home < 2500.0:
		location_label.text = "McCRAE DRIVE"
	elif distance_from_home < 3500.0:
		location_label.text = "LEASIDE DRIVE"
	else:
		location_label.text = "WOODLAWN PARK  •  FOREST TRAIL"

func _show_notice(message: String) -> void:
	# No transient gameplay notices are allowed during any part of the
	# Matt-ijuana encounter. Keep the fight UI limited to the boss name/health.
	if mattijuana_boss_state not in ["inactive", "waiting"]:
		if is_instance_valid(notice_label):
			notice_label.text = ""
		notice_timer = 0.0
		return
	notice_label.text = message
	notice_timer = 2.3

func _make_keyed_pickup_texture(source_texture: Texture2D) -> Texture2D:
	var image := source_texture.get_image()
	if image == null or image.is_empty():
		return source_texture
	image.convert(Image.FORMAT_RGBA8)
	# The supplied notice artwork has an OK button baked into the image. Replace
	# only that button area with nearby clean parchment so the original frame,
	# congratulations message, and overall panel design remain unchanged.
	var parchment_patch := image.get_region(Rect2i(680, 495, 300, 60))
	image.blit_rect(parchment_patch, Rect2i(0, 0, 300, 60), Vector2i(680, 555))
	image.blit_rect(parchment_patch, Rect2i(0, 0, 300, 60), Vector2i(680, 615))
	var width := image.get_width()
	var height := image.get_height()
	var visited := PackedByteArray()
	visited.resize(width * height)
	var queue := PackedInt32Array()
	for x in range(width):
		_queue_pickup_background(image, x, 0, visited, queue, width)
		_queue_pickup_background(image, x, height - 1, visited, queue, width)
	for y in range(height):
		_queue_pickup_background(image, 0, y, visited, queue, width)
		_queue_pickup_background(image, width - 1, y, visited, queue, width)
	var cursor := 0
	while cursor < queue.size():
		var index: int = queue[cursor]
		cursor += 1
		var px := index % width
		var py := int(index / width)
		image.set_pixel(px, py, Color(0, 0, 0, 0))
		_queue_pickup_background(image, px - 1, py, visited, queue, width)
		_queue_pickup_background(image, px + 1, py, visited, queue, width)
		_queue_pickup_background(image, px, py - 1, visited, queue, width)
		_queue_pickup_background(image, px, py + 1, visited, queue, width)
	return ImageTexture.create_from_image(image)

func _queue_pickup_background(image: Image, x: int, y: int, visited: PackedByteArray, queue: PackedInt32Array, width: int) -> void:
	if x < 0 or y < 0 or x >= image.get_width() or y >= image.get_height():
		return
	var index := y * width + x
	if visited[index] != 0:
		return
	var pixel := image.get_pixel(x, y)
	if pixel.r < 0.82 or pixel.g < 0.82 or pixel.b < 0.82:
		return
	visited[index] = 1
	queue.append(index)

func _make_baggy_pickup_texture(source_texture: Texture2D) -> Texture2D:
	var image := source_texture.get_image()
	if image == null or image.is_empty():
		return source_texture
	image.convert(Image.FORMAT_RGBA8)
	# Remove only the edge-connected near-black studio background. The bag's
	# enclosed transparent areas, white contents, red strip and horizontal lines
	# remain intact. Crop to the original bag bounds without enlarging it.
	var width := image.get_width()
	var height := image.get_height()
	var visited := PackedByteArray()
	visited.resize(width * height)
	var queue := PackedInt32Array()
	for x in range(width):
		_queue_baggy_background(image, x, 0, visited, queue, width)
		_queue_baggy_background(image, x, height - 1, visited, queue, width)
	for y in range(height):
		_queue_baggy_background(image, 0, y, visited, queue, width)
		_queue_baggy_background(image, width - 1, y, visited, queue, width)
	var cursor := 0
	while cursor < queue.size():
		var index: int = queue[cursor]
		cursor += 1
		var px := index % width
		var py := int(index / width)
		image.set_pixel(px, py, Color(0, 0, 0, 0))
		_queue_baggy_background(image, px - 1, py, visited, queue, width)
		_queue_baggy_background(image, px + 1, py, visited, queue, width)
		_queue_baggy_background(image, px, py - 1, visited, queue, width)
		_queue_baggy_background(image, px, py + 1, visited, queue, width)
	# The source photo also has black printed/shadowed regions trapped inside the clear bag.
	# Remove those near-black pixels everywhere, not just the edge-connected background.
	_clear_baggy_dark_pixels(image)
	var min_x := width
	var min_y := height
	var max_x := -1
	var max_y := -1
	for y in range(height):
		for x in range(width):
			if image.get_pixel(x, y).a > 0.02:
				min_x = mini(min_x, x)
				min_y = mini(min_y, y)
				max_x = maxi(max_x, x)
				max_y = maxi(max_y, y)
	if max_x < min_x or max_y < min_y:
		return source_texture
	var crop_left := maxi(0, min_x - 2)
	var crop_top := maxi(0, min_y - 2)
	var crop_right := mini(width - 1, max_x + 2)
	var crop_bottom := mini(height - 1, max_y + 2)
	return ImageTexture.create_from_image(image.get_region(Rect2i(crop_left, crop_top, crop_right - crop_left + 1, crop_bottom - crop_top + 1)))

func _clear_baggy_dark_pixels(image: Image) -> void:
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			var pixel := image.get_pixel(x, y)
			if maxf(maxf(pixel.r, pixel.g), pixel.b) <= 0.18:
				image.set_pixel(x, y, Color(0, 0, 0, 0))

func _queue_baggy_background(image: Image, x: int, y: int, visited: PackedByteArray, queue: PackedInt32Array, width: int) -> void:
	if x < 0 or y < 0 or x >= image.get_width() or y >= image.get_height():
		return
	var index := y * width + x
	if visited[index] != 0:
		return
	var pixel := image.get_pixel(x, y)
	if maxf(maxf(pixel.r, pixel.g), pixel.b) > 0.18:
		return
	visited[index] = 1
	queue.append(index)

func _create_baggy_pickup() -> void:
	if is_instance_valid(baggy_pickup):
		baggy_pickup.queue_free()
	var enemies_ahead: Array[float] = []
	for rival in rivals:
		if is_instance_valid(rival) and rival.position.x > player.position.x:
			enemies_ahead.append(rival.position.x)
	enemies_ahead.sort()
	var pickup_x := world_end * 0.40
	if enemies_ahead.size() >= 2:
		var second_enemy_x := enemies_ahead[1]
		var next_enemy_x := enemies_ahead[2] if enemies_ahead.size() >= 3 else world_end - 45.0
		var safe_offset := minf(150.0, maxf(80.0, (next_enemy_x - second_enemy_x) * 0.35))
		pickup_x = minf(second_enemy_x + safe_offset, next_enemy_x - 80.0)
	baggy_pickup = Sprite2D.new()
	baggy_pickup.name = "LeasideBaggyHealthPickup"
	baggy_pickup.texture = _make_baggy_pickup_texture(BAGGY_PICKUP_IMAGE)
	baggy_pickup.position = Vector2(pickup_x, 475.0)
	baggy_pickup.scale = Vector2(0.12, 0.12)
	baggy_pickup.z_index = 460
	baggy_pickup.use_parent_material = false
	add_child(baggy_pickup)

func _create_brick_stash_pickup() -> void:
	if is_instance_valid(brick_stash_pickup):
		brick_stash_pickup.queue_free()
	var enemies_ahead: Array[float] = []
	for rival in rivals:
		if is_instance_valid(rival) and rival.position.x > player.position.x:
			enemies_ahead.append(rival.position.x)
	enemies_ahead.sort()
	# Place the six-brick pickup in the later stretch of Leaside, between
	# the fourth and fifth enemies so it is clearly beyond the Coke Baggie.
	var pickup_x := world_end * 0.82
	if enemies_ahead.size() >= 5:
		pickup_x = lerpf(enemies_ahead[3], enemies_ahead[4], 0.5)
	elif enemies_ahead.size() >= 4:
		pickup_x = minf(enemies_ahead[3] + 80.0, world_end - 90.0)
	brick_stash_pickup = Sprite2D.new()
	brick_stash_pickup.name = "LeasideSixBrickPickup"
	brick_stash_pickup.texture = _make_brick_stash_pickup_texture(SIX_BRICK_PICKUP_IMAGE, 0.99, false)
	brick_stash_pickup.position = Vector2(pickup_x, 475.0)
	# The source cutout is wider than the baggy, so this scale makes its
	# on-road footprint roughly 2–3 times the baggy's visible size.
	brick_stash_pickup.scale = Vector2(0.09, 0.09)
	brick_stash_pickup.z_index = 460
	brick_stash_pickup.use_parent_material = false
	add_child(brick_stash_pickup)


func _make_brick_stash_pickup_texture(source_texture: Texture2D, matte_threshold: float = 0.95, include_diagonals: bool = true) -> Texture2D:
	var image := source_texture.get_image()
	if image == null or image.is_empty():
		return source_texture
	image.convert(Image.FORMAT_RGBA8)
	var width := image.get_width()
	var height := image.get_height()
	var visited := PackedByteArray()
	visited.resize(width * height)
	var queue := PackedInt32Array()
	for x in range(width):
		_queue_brick_stash_background(image, x, 0, visited, queue, width, matte_threshold)
		_queue_brick_stash_background(image, x, height - 1, visited, queue, width, matte_threshold)
	for y in range(height):
		_queue_brick_stash_background(image, 0, y, visited, queue, width, matte_threshold)
		_queue_brick_stash_background(image, width - 1, y, visited, queue, width, matte_threshold)
	var cursor := 0
	while cursor < queue.size():
		var index: int = queue[cursor]
		cursor += 1
		var px := index % width
		var py := int(index / width)
		image.set_pixel(px, py, Color(0, 0, 0, 0))
		_queue_brick_stash_background(image, px - 1, py, visited, queue, width, matte_threshold)
		_queue_brick_stash_background(image, px + 1, py, visited, queue, width, matte_threshold)
		_queue_brick_stash_background(image, px, py - 1, visited, queue, width, matte_threshold)
		_queue_brick_stash_background(image, px, py + 1, visited, queue, width, matte_threshold)
		if include_diagonals:
			_queue_brick_stash_background(image, px - 1, py - 1, visited, queue, width, matte_threshold)
			_queue_brick_stash_background(image, px + 1, py - 1, visited, queue, width, matte_threshold)
			_queue_brick_stash_background(image, px - 1, py + 1, visited, queue, width, matte_threshold)
			_queue_brick_stash_background(image, px + 1, py + 1, visited, queue, width, matte_threshold)
	var min_x := width
	var min_y := height
	var max_x := -1
	var max_y := -1
	for y in range(height):
		for x in range(width):
			if image.get_pixel(x, y).a > 0.02:
				min_x = mini(min_x, x)
				min_y = mini(min_y, y)
				max_x = maxi(max_x, x)
				max_y = maxi(max_y, y)
	if max_x < min_x or max_y < min_y:
		return source_texture
	var crop_left := maxi(0, min_x - 2)
	var crop_top := maxi(0, min_y - 2)
	var crop_right := mini(width - 1, max_x + 2)
	var crop_bottom := mini(height - 1, max_y + 2)
	return ImageTexture.create_from_image(image.get_region(Rect2i(crop_left, crop_top, crop_right - crop_left + 1, crop_bottom - crop_top + 1)))


func _queue_brick_stash_background(image: Image, x: int, y: int, visited: PackedByteArray, queue: PackedInt32Array, width: int, matte_threshold: float) -> void:
	if x < 0 or y < 0 or x >= image.get_width() or y >= image.get_height():
		return
	var index := y * width + x
	if visited[index] != 0:
		return
	var pixel := image.get_pixel(x, y)
	# Remove the slightly off-white JPEG matte as well as pure white. Restrict
	# removal to edge-connected neutral pixels so enclosed highlights on the brick survive.
	if pixel.r < matte_threshold or pixel.g < matte_threshold or pixel.b < matte_threshold:
		return
	if absf(pixel.r - pixel.g) > 0.08 or absf(pixel.g - pixel.b) > 0.08:
		return
	visited[index] = 1
	queue.append(index)


func _update_baggy_pickup() -> void:
	if not is_instance_valid(baggy_pickup) or player == null:
		return
	if absf(player.position.x - baggy_pickup.position.x) <= 34.0 and absf(player.position.y - baggy_pickup.position.y) <= 38.0:
		_apply_baggy_powerup_effect()
		baggy_pickup.queue_free()
		baggy_pickup = null
		if sfx_player != null:
			sfx_player.stream = ITEM_COLLECTED_SOUND
			sfx_player.volume_db = -3.0
			sfx_player.play()
		_save_game()
		_show_baggy_notification()

func _update_brick_coke_pickup() -> void:
	if not is_instance_valid(brick_stash_pickup) or player == null:
		return
	if absf(player.position.x - brick_stash_pickup.position.x) <= 54.0 and absf(player.position.y - brick_stash_pickup.position.y) <= 58.0:
		# A Brick of Coke awards one extra continue/life, not an additional heart.
		player_lives = mini(player_lives + 1, 99)
		_update_health_display()
		brick_stash_pickup.queue_free()
		brick_stash_pickup = null
		if sfx_player != null:
			sfx_player.stream = ITEM_COLLECTED_SOUND
			sfx_player.volume_db = -3.0
			sfx_player.play()
		_show_brick_coke_notification()
		_save_game()

func _show_baggy_notification() -> void:
	if hud == null or not is_instance_valid(hud) or is_instance_valid(baggy_notice):
		return
	var popup := Control.new()
	popup.name = "BaggyPickupNotification"
	popup.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	popup.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.process_mode = Node.PROCESS_MODE_ALWAYS
	popup.z_index = 500
	hud.add_child(popup)
	baggy_notice = popup

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.0, 0.0, 0.0, 0.62)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.add_child(shade)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(330.0, 0.0)
	var metal := StyleBoxFlat.new()
	metal.bg_color = Color("#08070c")
	metal.border_color = Color("#b10e2d")
	metal.set_border_width_all(3)
	metal.set_corner_radius_all(8)
	metal.shadow_color = Color(0.78, 0.0, 0.12, 0.58)
	metal.shadow_size = 16
	metal.content_margin_left = 11.0
	metal.content_margin_right = 11.0
	metal.content_margin_top = 9.0
	metal.content_margin_bottom = 8.0
	panel.add_theme_stylebox_override("panel", metal)
	center.add_child(panel)

	var contents := VBoxContainer.new()
	contents.add_theme_constant_override("separation", 6)
	panel.add_child(contents)

	var heading := Label.new()
	heading.text = "COKE BAGGIE"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 21)
	heading.add_theme_color_override("font_color", Color("#ffffff"))
	heading.add_theme_color_override("font_shadow_color", Color("#080b0d"))
	heading.add_theme_constant_override("shadow_offset_x", 2)
	heading.add_theme_constant_override("shadow_offset_y", 2)
	contents.add_child(heading)

	var divider := HSeparator.new()
	divider.add_theme_color_override("separator", Color("#8f1028"))
	contents.add_child(divider)

	var artwork := TextureRect.new()
	artwork.texture = BAGGY_NOTICE_IMAGE
	artwork.custom_minimum_size = Vector2(280.0, 190.0)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	contents.add_child(artwork)

	var description := Label.new()
	description.text = "Snorting a rockstar line restores your energy!"
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description.custom_minimum_size = Vector2(290.0, 36.0)
	description.add_theme_font_size_override("font_size", 15)
	description.add_theme_color_override("font_color", Color("#f4f0e8"))
	contents.add_child(description)

	var footer := HBoxContainer.new()
	footer.alignment = BoxContainer.ALIGNMENT_END
	footer.add_theme_constant_override("separation", 9)
	contents.add_child(footer)
	var close_hint := Label.new()
	close_hint.text = "CLICK HERE TO CLOSE"
	close_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	close_hint.add_theme_font_size_override("font_size", 10)
	close_hint.add_theme_color_override("font_color", Color("#e8edf0"))
	footer.add_child(close_hint)
	var close_button := Button.new()
	close_button.text = "X"
	close_button.custom_minimum_size = Vector2(32.0, 30.0)
	close_button.focus_mode = Control.FOCUS_NONE
	close_button.add_theme_font_size_override("font_size", 18)
	close_button.add_theme_color_override("font_color", Color.WHITE)
	var close_style := StyleBoxFlat.new()
	close_style.bg_color = Color("#10080d")
	close_style.border_color = Color("#c51637")
	close_style.set_border_width_all(2)
	close_style.set_corner_radius_all(4)
	close_button.add_theme_stylebox_override("normal", close_style)
	var close_hover: StyleBoxFlat = close_style.duplicate() as StyleBoxFlat
	close_hover.bg_color = Color("#4a0d1b")
	close_hover.border_color = Color("#ff3154")
	close_button.add_theme_stylebox_override("hover", close_hover)
	footer.add_child(close_button)
	close_button.pressed.connect(_dismiss_baggy_notification)

	# Keep background music running while the game world is paused. Restore the
	# music player's normal pause behavior as soon as the notification closes.
	if is_instance_valid(music_player):
		music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true

func _dismiss_baggy_notification() -> void:
	if not is_instance_valid(baggy_notice):
		return
	baggy_notice.queue_free()
	baggy_notice = null
	# Keep gameplay paused and hold the background music until the close sound ends.
	if is_instance_valid(music_player):
		music_player.process_mode = Node.PROCESS_MODE_ALWAYS
		baggy_saved_music_volume_db = music_player.volume_db
		baggy_music_volume_saved = true
		music_player.volume_db = -80.0
	if is_instance_valid(baggy_close_player):
		baggy_close_sound_active = true
		baggy_close_player.play()
	else:
		_on_baggy_close_sound_finished()

func _on_baggy_close_sound_finished() -> void:
	baggy_close_sound_active = false
	get_tree().paused = false
	if is_instance_valid(music_player):
		if baggy_music_volume_saved:
			music_player.volume_db = baggy_saved_music_volume_db
			baggy_music_volume_saved = false
		music_player.process_mode = Node.PROCESS_MODE_INHERIT

func _show_brick_coke_notification() -> void:
	if hud == null or not is_instance_valid(hud) or is_instance_valid(brick_coke_notice):
		return
	var popup := Control.new()
	popup.name = "BrickCokePickupNotification"
	popup.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	popup.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.process_mode = Node.PROCESS_MODE_ALWAYS
	popup.z_index = 500
	hud.add_child(popup)
	brick_coke_notice = popup

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.0, 0.0, 0.0, 0.62)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.add_child(shade)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(330.0, 0.0)
	var metal := StyleBoxFlat.new()
	metal.bg_color = Color("#08070c")
	metal.border_color = Color("#b10e2d")
	metal.set_border_width_all(3)
	metal.set_corner_radius_all(4)
	metal.shadow_color = Color(0.78, 0.0, 0.12, 0.58)
	metal.shadow_size = 16
	metal.content_margin_left = 11.0
	metal.content_margin_right = 11.0
	metal.content_margin_top = 9.0
	metal.content_margin_bottom = 8.0
	panel.add_theme_stylebox_override("panel", metal)
	center.add_child(panel)

	var contents := VBoxContainer.new()
	contents.add_theme_constant_override("separation", 6)
	panel.add_child(contents)

	var heading := Label.new()
	heading.text = "BRICK OF COKE"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 21)
	heading.add_theme_color_override("font_color", Color("#ffffff"))
	heading.add_theme_color_override("font_shadow_color", Color("#080b0d"))
	heading.add_theme_constant_override("shadow_offset_x", 2)
	heading.add_theme_constant_override("shadow_offset_y", 2)
	contents.add_child(heading)

	var divider := HSeparator.new()
	divider.add_theme_color_override("separator", Color("#69777e"))
	contents.add_child(divider)

	var artwork := TextureRect.new()
	artwork.texture = brick_coke_notice_texture if brick_coke_notice_texture != null else BRICK_COKE_NOTICE_IMAGE
	artwork.custom_minimum_size = Vector2(280.0, 190.0)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	contents.add_child(artwork)

	var description := Label.new()
	description.text = "Collecting bricks of coke increases your street credit."
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description.custom_minimum_size = Vector2(290.0, 36.0)
	description.add_theme_font_size_override("font_size", 15)
	description.add_theme_color_override("font_color", Color("#f4f0e8"))
	contents.add_child(description)

	var one_up := Label.new()
	one_up.text = "(1-UP)"
	one_up.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	one_up.add_theme_font_size_override("font_size", 17)
	one_up.add_theme_color_override("font_color", Color("#ff294b"))
	contents.add_child(one_up)

	var footer := HBoxContainer.new()
	footer.alignment = BoxContainer.ALIGNMENT_END
	footer.add_theme_constant_override("separation", 9)
	contents.add_child(footer)
	var close_hint := Label.new()
	close_hint.text = "CLICK HERE TO CLOSE"
	close_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	close_hint.add_theme_font_size_override("font_size", 10)
	close_hint.add_theme_color_override("font_color", Color("#e8edf0"))
	footer.add_child(close_hint)
	var close_button := Button.new()
	close_button.text = "X"
	close_button.custom_minimum_size = Vector2(32.0, 30.0)
	close_button.focus_mode = Control.FOCUS_NONE
	close_button.add_theme_font_size_override("font_size", 18)
	close_button.add_theme_color_override("font_color", Color.WHITE)
	var close_style := StyleBoxFlat.new()
	close_style.bg_color = Color("#10080d")
	close_style.border_color = Color("#c51637")
	close_style.set_border_width_all(2)
	close_style.set_corner_radius_all(4)
	close_button.add_theme_stylebox_override("normal", close_style)
	var close_hover: StyleBoxFlat = close_style.duplicate() as StyleBoxFlat
	close_hover.bg_color = Color("#4a0d1b")
	close_hover.border_color = Color("#ff3154")
	close_button.add_theme_stylebox_override("hover", close_hover)
	footer.add_child(close_button)
	close_button.pressed.connect(_dismiss_brick_coke_notification)

	# Keep background music running while the game world is paused. Restore the
	# music player's normal pause behavior as soon as the notification closes.
	if is_instance_valid(music_player):
		music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true

func _dismiss_brick_coke_notification() -> void:
	if not is_instance_valid(brick_coke_notice):
		return
	brick_coke_notice.queue_free()
	brick_coke_notice = null
	get_tree().paused = false
	if is_instance_valid(music_player):
		music_player.process_mode = Node.PROCESS_MODE_INHERIT

func _create_slingshot_pickup() -> void:
	if is_instance_valid(slingshot_pickup):
		slingshot_pickup.queue_free()
	slingshot_pickup = Sprite2D.new()
	slingshot_pickup.texture = _make_keyed_pickup_texture(SLINGSHOT_PICKUP_IMAGE)
	slingshot_pickup.position = Vector2(1190.0, 475.0)
	slingshot_pickup.scale = Vector2(0.12, 0.12)
	slingshot_pickup.z_index = 0
	slingshot_pickup.use_parent_material = false
	add_child(slingshot_pickup)

func _update_slingshot_pickup() -> void:
	if has_slingshot or not is_instance_valid(slingshot_pickup) or player == null:
		return
	if absf(player.position.x - slingshot_pickup.position.x) <= 46.0 and absf(player.position.y - slingshot_pickup.position.y) <= 52.0:
		has_slingshot = true
		if is_instance_valid(slingshot_shoot_button):
			slingshot_shoot_button.visible = true
		slingshot_pickup.queue_free()
		slingshot_pickup = null
		# Present the pickup feedback immediately. Save only after this frame
		# has been rendered so a slow storage write cannot delay the popup.
		_show_slingshot_notification()
		sfx_player.stream = ITEM_COLLECTED_SOUND
		sfx_player.volume_db = -3.0
		sfx_player.play()
		_save_slingshot_pickup_after_visible_frame()

func _show_slingshot_notification() -> void:
	if hud == null or not is_instance_valid(hud) or is_instance_valid(slingshot_notice):
		return
	var popup := Control.new()
	popup.name = "SlingshotPickupNotification"
	popup.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	popup.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.process_mode = Node.PROCESS_MODE_ALWAYS
	popup.z_index = 500
	hud.add_child(popup)
	slingshot_notice = popup

	var shade := ColorRect.new()
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	shade.color = Color(0.0, 0.0, 0.0, 0.68)
	shade.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.add_child(shade)

	var center := CenterContainer.new()
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	center.mouse_filter = Control.MOUSE_FILTER_STOP
	popup.add_child(center)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(330.0, 0.0)
	var metal := StyleBoxFlat.new()
	metal.bg_color = Color("#08070c")
	metal.border_color = Color("#b10e2d")
	metal.set_border_width_all(3)
	metal.set_corner_radius_all(8)
	metal.shadow_color = Color(0.78, 0.0, 0.12, 0.62)
	metal.shadow_size = 18
	metal.content_margin_left = 11.0
	metal.content_margin_right = 11.0
	metal.content_margin_top = 9.0
	metal.content_margin_bottom = 8.0
	panel.add_theme_stylebox_override("panel", metal)
	center.add_child(panel)

	var contents := VBoxContainer.new()
	contents.add_theme_constant_override("separation", 6)
	panel.add_child(contents)

	var heading := Label.new()
	heading.text = "SLINGSHOT ACQUIRED"
	heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	heading.add_theme_font_size_override("font_size", 21)
	heading.add_theme_color_override("font_color", Color("#ffffff"))
	heading.add_theme_color_override("font_shadow_color", Color("#080b0d"))
	heading.add_theme_constant_override("shadow_offset_x", 2)
	heading.add_theme_constant_override("shadow_offset_y", 2)
	contents.add_child(heading)

	var divider := HSeparator.new()
	divider.add_theme_color_override("separator", Color("#8f1028"))
	contents.add_child(divider)

	var artwork := TextureRect.new()
	# Reuse the original slingshot item artwork already used by the world pickup.
	# The obsolete composite notice image is no longer displayed.
	artwork.texture = SLINGSHOT_PICKUP_IMAGE
	# The source JPG has a gray/white checkerboard baked into its background.
	# Key out only bright, low-saturation pixels so the popup's black panel shows
	# through while preserving the wooden slingshot and its dark bands.
	var slingshot_key_shader := Shader.new()
	slingshot_key_shader.code = """
shader_type canvas_item;
void fragment() {
	vec4 texel = texture(TEXTURE, UV);
	float hi = max(max(texel.r, texel.g), texel.b);
	float lo = min(min(texel.r, texel.g), texel.b);
	float saturation = hi - lo;
	float luminance = dot(texel.rgb, vec3(0.299, 0.587, 0.114));
	float checkerboard = smoothstep(0.56, 0.78, luminance)
		* (1.0 - smoothstep(0.07, 0.17, saturation));
	COLOR = vec4(texel.rgb, texel.a * (1.0 - checkerboard));
}
"""
	var slingshot_key_material := ShaderMaterial.new()
	slingshot_key_material.shader = slingshot_key_shader
	artwork.material = slingshot_key_material
	artwork.custom_minimum_size = Vector2(280.0, 170.0)
	artwork.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	artwork.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	artwork.mouse_filter = Control.MOUSE_FILTER_IGNORE
	contents.add_child(artwork)

	var description := Label.new()
	description.text = "You found a slingshot. Use SHOOT to fire at enemies."
	description.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	description.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description.custom_minimum_size = Vector2(290.0, 36.0)
	description.add_theme_font_size_override("font_size", 15)
	description.add_theme_color_override("font_color", Color("#f4f0e8"))
	contents.add_child(description)

	var footer := HBoxContainer.new()
	footer.alignment = BoxContainer.ALIGNMENT_END
	footer.add_theme_constant_override("separation", 9)
	contents.add_child(footer)
	var close_hint := Label.new()
	close_hint.text = "CLICK HERE TO CLOSE"
	close_hint.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	close_hint.add_theme_font_size_override("font_size", 10)
	close_hint.add_theme_color_override("font_color", Color("#e8edf0"))
	footer.add_child(close_hint)
	var close_button := Button.new()
	close_button.text = "X"
	close_button.custom_minimum_size = Vector2(32.0, 30.0)
	close_button.focus_mode = Control.FOCUS_NONE
	close_button.add_theme_font_size_override("font_size", 18)
	close_button.add_theme_color_override("font_color", Color.WHITE)
	var close_style := StyleBoxFlat.new()
	close_style.bg_color = Color("#10080d")
	close_style.border_color = Color("#c51637")
	close_style.set_border_width_all(2)
	close_style.set_corner_radius_all(4)
	close_button.add_theme_stylebox_override("normal", close_style)
	var close_hover: StyleBoxFlat = close_style.duplicate() as StyleBoxFlat
	close_hover.bg_color = Color("#4a0d1b")
	close_hover.border_color = Color("#ff3154")
	close_button.add_theme_stylebox_override("hover", close_hover)
	footer.add_child(close_button)
	close_button.pressed.connect(_dismiss_slingshot_notification)

	# Match the Brick of Coke pickup: keep the notification interactive while
	# pausing gameplay and allowing the background music to continue.
	if is_instance_valid(music_player):
		music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true


func _dismiss_slingshot_notification() -> void:
	if not is_instance_valid(slingshot_notice):
		return
	slingshot_notice.queue_free()
	slingshot_notice = null
	get_tree().paused = false
	if is_instance_valid(music_player):
		music_player.process_mode = Node.PROCESS_MODE_INHERIT

func _save_slingshot_pickup_after_visible_frame() -> void:
	await RenderingServer.frame_post_draw
	_save_game()

func _dismiss_slingshot_notice_on_action() -> void:
	_dismiss_slingshot_notification()

func _try_fire_slingshot() -> void:
	# Dismiss the pickup prompt from the same action handler used by both
	# keyboard and touch SHOOT controls; simulated Input events are not used
	# by the direct touch-button connection.
	_dismiss_slingshot_notice_on_action()
	if not has_slingshot or slingshot_cooldown > 0.0 or player == null:
		return
	slingshot_cooldown = 0.55
	var player_visual := player.get_child(0)
	if player.velocity.length() > 1.0:
		player_visual.call("play_walk_slingshot")
	else:
		player_visual.call("play_slingshot")
	sfx_player.stream = SLINGSHOT_FIRE_SOUND
	sfx_player.volume_db = -4.0
	sfx_player.play()
	var direction := float(player.get_child(0).get("facing"))
	var projectile := Node2D.new()
	projectile.position = player.position + Vector2(direction * 40.0, -58.0)
	projectile.z_index = 20
	var stone := Polygon2D.new()
	var points := PackedVector2Array()
	for i in range(10):
		var angle := TAU * float(i) / 10.0
		points.append(Vector2(cos(angle) * 5.5, sin(angle) * 4.0))
	stone.polygon = points
	stone.color = Color("#9a9992")
	projectile.add_child(stone)
	add_child(projectile)
	slingshot_projectiles.append({"node": projectile, "velocity": direction * 340.0, "life": 1.25})

func _update_slingshot_projectiles(delta: float) -> void:
	slingshot_cooldown = maxf(0.0, slingshot_cooldown - delta)
	for i in range(slingshot_projectiles.size() - 1, -1, -1):
		var shot: Dictionary = slingshot_projectiles[i]
		var projectile: Node2D = shot["node"]
		if not is_instance_valid(projectile):
			slingshot_projectiles.remove_at(i)
			continue
		projectile.position.x += float(shot["velocity"]) * delta
		shot["life"] = float(shot["life"]) - delta
		var hit := false
		for rival in rivals:
			if is_instance_valid(rival) and absf(rival.position.x - projectile.position.x) < 28.0 and absf(rival.position.y - (projectile.position.y + 58.0)) < 34.0:
				var knockback := signf(float(shot["velocity"]))
				rival.call("receive_hit", Vector2(knockback * 190.0, 0.0))
				rival.get_child(0).call("play_hurt")
				var hp := int(rival.get_meta("health", 2)) - 1
				rival.set_meta("health", hp)
				if hp <= 0:
					_defeat_regular_rival(rival)
				hit = true
				break
		if hit or float(shot["life"]) <= 0.0 or projectile.position.x < 0.0 or projectile.position.x > world_end:
			projectile.queue_free()
			slingshot_projectiles.remove_at(i)
		else:
			slingshot_projectiles[i] = shot

func _save_slot_progress() -> bool:
	if active_save_slot < 0 or active_save_slot > 2:
		push_error("Cannot save progress without a valid active save slot.")
		return false
	var cfg := ConfigFile.new()
	var load_result := cfg.load(SAVE_PATH)
	if load_result != OK and load_result != ERR_FILE_NOT_FOUND:
		push_error("Could not read the existing save file; refusing to overwrite other save slots.")
		return false
	var section := _slot_section(active_save_slot)
	cfg.set_value(section, "available", true)
	cfg.set_value(section, "unlocked_leaside", active_slot_unlocked_leaside)
	cfg.set_value(section, "unlocked_mcrae", active_slot_unlocked_mcrae)
	cfg.set_value(section, "unlocked_newleaf_checkpoint", active_slot_unlocked_newleaf_checkpoint)
	cfg.set_value(section, "unlocked_woodlawn_checkpoint", active_slot_unlocked_woodlawn_checkpoint)
	cfg.set_value(section, "unlocked_woodlawn_park_checkpoint", active_slot_unlocked_woodlawn_park_checkpoint)
	cfg.set_value(section, "unlocked_stage2", active_slot_unlocked_stage2)
	cfg.set_value(section, "unlocked_stage2_mission_two", active_slot_unlocked_stage2_mission_two)
	cfg.set_value(section, "unlocked_stage2_mission_three", active_slot_unlocked_stage2_mission_three)
	cfg.set_value(section, "progress_label", active_slot_progress_label)
	cfg.set_value(section, "area", active_slot_area)
	cfg.set_value(section, "has_slingshot", has_slingshot)
	cfg.set_value(section, "lives", clampi(player_lives, 0, 99))
	if player != null:
		cfg.set_value(section, "player_x", player.position.x)
		cfg.set_value(section, "player_y", player.position.y)
	var save_result := cfg.save(SAVE_PATH)
	if save_result != OK:
		push_error("Could not write the active save slot to disk.")
		return false
	return true

func _save_game() -> void:
	if player == null:
		return
	_save_slot_progress()

func _draw() -> void:
	if not game_started:
		_draw_title_backdrop()
	else:
		_draw_world()

func _draw_title_backdrop() -> void:
	# The title artwork is the only title-screen image; no world art behind it.
	draw_rect(Rect2(Vector2.ZERO, get_viewport_rect().size), Color.BLACK)

func _generate_neighborhood() -> void:
	# Seeded layouts give the street a lived-in, varied look while keeping each
	# house consistent between frames and across play sessions.
	neighborhood_houses.clear()
	for i in range(6):
		var rng := RandomNumberGenerator.new()
		rng.seed = 1947 + i * 7919
		var widths := [390.0, 430.0, 410.0, 455.0, 400.0, 440.0]
		var wall_colors := ["#9d7157", "#b58b69", "#8f806e", "#b7a18a", "#a66f60", "#c0a17b"]
		var roof_colors := ["#594b45", "#6b5147", "#514c49", "#765348", "#55494a", "#66584b"]
		var wall_index := rng.randi_range(0, wall_colors.size() - 1)
		neighborhood_houses.append({
			"x": 65.0 + float(i) * 570.0,
			"width": widths[i],
			"wall": Color(wall_colors[wall_index]),
			"roof": Color(roof_colors[rng.randi_range(0, roof_colors.size() - 1)]),
			"door": Color(["#d8d3c2", "#6c4938", "#a9b8b5", "#eee2c9"][rng.randi_range(0, 3)]),
			"window_count": rng.randi_range(2, 3),
			"porch": rng.randf() > 0.42,
			"garage": rng.randf() > 0.68,
			"tree_side": -1 if rng.randf() > 0.5 else 1,
			"bush_count": rng.randi_range(2, 4)
		})

func _build_street_panorama() -> void:
	# The panorama is ordered intersection-to-home from left to right.
	# David starts at the right end and follows the street leftward toward the intersection.
	street_panorama = _normalize_street_panorama(STREET_PANORAMA_IMAGE, "Newleaf Crescent")
	world_end = float(street_panorama.get_width())


func _draw_world() -> void:
	if stage2_driving_active:
		_draw_stage2_driving()
		return
	# The actual Street View captures provide the route scenery and road.
	# Never draw generated houses, trees, sidewalks or pavement over them.
	if street_panorama == null:
		return
	# Native normalized dimensions preserve the full panorama as the camera scrolls.
	draw_texture_rect(street_panorama, Rect2(0.0, 0.0, float(street_panorama.get_width()), float(street_panorama.get_height())), false)
	# All supplied street and house views are part of the panorama itself.
	# Do not add a second house image or decorative scenery over the roadway.

func _draw_pixel_cloud(x: float, y: float) -> void:
	var c := Color("#e8f0ec")
	draw_rect(Rect2(x, y, 104, 17), c)
	draw_rect(Rect2(x + 18, y - 12, 38, 29), c)
	draw_rect(Rect2(x + 48, y - 20, 36, 37), c)
	draw_rect(Rect2(x + 78, y - 9, 31, 26), c)

func _draw_neighborhood_house(data: Dictionary) -> void:
	var x: float = data["x"]
	var w: float = data["width"]
	var wall: Color = data["wall"]
	var roof: Color = data["roof"]
	var door: Color = data["door"]
	var base_y := 350.0
	var left := x
	var right := x + w
	# Front lawn and the concrete path leading from the sidewalk.
	draw_rect(Rect2(left - 35, 350, w + 80, 96), Color("#739b55"))
	draw_rect(Rect2(left + w * 0.43, 374, 48, 73), Color("#c3b69b"))
	draw_rect(Rect2(left + w * 0.43 + 5, 374, 38, 73), Color("#d9cdb1"))
	# House shadow, brick walls and foundation.
	draw_rect(Rect2(left - 12, base_y - 4, w + 24, 13), Color("#506c4c"))
	draw_rect(Rect2(left, 220, w, 150), wall)
	draw_rect(Rect2(left + 7, 227, w - 14, 136), wall.lightened(0.08))
	draw_rect(Rect2(left - 12, 359, w + 24, 13), Color("#6b5545"))
	draw_rect(Rect2(left - 12, 368, w + 24, 5), Color("#c2ad8c"))
	# Pixel brick courses and occasional darker brick details.
	for row in range(0, 7):
		var by := 238 + row * 17
		draw_line(Vector2(left + 5, by), Vector2(right - 5, by), wall.darkened(0.12), 2.0)
		for col in range(0, int(w / 54.0)):
			var bx := left + 18 + col * 54 + (26 if row % 2 == 0 else 0)
			draw_rect(Rect2(bx, by + 4, 13, 3), wall.darkened(0.08))
	# Broad dark shingle roof, stepped eaves and highlight courses.
	draw_colored_polygon(PackedVector2Array([
		Vector2(left - 28, 232), Vector2(left + w * 0.48, 165),
		Vector2(right + 28, 232), Vector2(right + 18, 244),
		Vector2(left - 18, 244)
	]), roof)
	draw_line(Vector2(left - 28, 232), Vector2(right + 28, 232), roof.darkened(0.35), 8.0)
	for r in range(3):
		var ry := 190 + r * 13
		draw_line(Vector2(left + 55 + r * 12, ry), Vector2(right - 48 - r * 12, ry), roof.lightened(0.13), 3.0)
	# Roof fascia and downspouts.
	draw_rect(Rect2(left - 24, 231, w + 48, 8), Color("#3e3835"))
	draw_rect(Rect2(right + 12, 234, 5, 132), Color("#716b5e"))
	# Front windows with cream frames, mullions and reflected sky.
	var count: int = data["window_count"]
	var window_y := 256.0
	for i in range(count):
		var wx := left + 38 + float(i) * ((w - 100) / float(count))
		if wx > left + w * 0.68:
			continue
		draw_rect(Rect2(wx - 5, window_y - 5, 77, 75), Color("#51463d"))
		draw_rect(Rect2(wx, window_y, 67, 65), Color("#e2d8bd"))
		draw_rect(Rect2(wx + 6, window_y + 6, 55, 53), Color("#789da4"))
		draw_rect(Rect2(wx + 10, window_y + 9, 19, 18), Color("#a9c5c5"))
		draw_rect(Rect2(wx + 34, window_y + 9, 22, 18), Color("#9bbabb"))
		draw_rect(Rect2(wx + 10, window_y + 34, 19, 16), Color("#91b0b3"))
		draw_rect(Rect2(wx + 34, window_y + 34, 22, 16), Color("#a7c3c0"))
		draw_rect(Rect2(wx + 32, window_y + 3, 4, 58), Color("#eee6d3"))
		draw_rect(Rect2(wx + 3, window_y + 30, 61, 4), Color("#eee6d3"))
		draw_rect(Rect2(wx - 9, window_y - 8, 5, 82), Color("#4e3b34"))
		draw_rect(Rect2(wx + 72, window_y - 8, 5, 82), Color("#4e3b34"))
	# Main entrance and small porch/step.
	var dx := left + w * 0.73
	draw_rect(Rect2(dx - 7, 250, 76, 121), Color("#51463d"))
	draw_rect(Rect2(dx, 257, 62, 113), door)
	draw_rect(Rect2(dx + 9, 266, 44, 58), Color("#9db5b3"))
	draw_rect(Rect2(dx + 13, 270, 35, 50), Color("#bed0c9"))
	draw_rect(Rect2(dx + 13, 270, 35, 4), Color("#eee6d3"))
	draw_rect(Rect2(dx + 30, 270, 4, 50), Color("#eee6d3"))
	draw_rect(Rect2(dx + 49, 333, 5, 5), Color("#d7b56b"))
	draw_rect(Rect2(dx - 12, 370, 87, 8), Color("#8d7960"))
	draw_rect(Rect2(dx - 19, 378, 102, 6), Color("#b7a183"))
	# Optional garage wing, with sectional door.
	if bool(data["garage"]):
		var gx := left - 4.0
		draw_rect(Rect2(gx, 268, 104, 101), wall.darkened(0.05))
		draw_rect(Rect2(gx + 9, 288, 84, 78), Color("#d2c9b5"))
		for gy in range(298, 364, 15):
			draw_line(Vector2(gx + 10, gy), Vector2(gx + 92, gy), Color("#8d877a"), 2.0)
	# Front shrubs and flowers.
	for b in range(int(data["bush_count"])):
		var bx := left + 20 + b * ((w - 70) / float(maxi(1, int(data["bush_count"]) - 1)))
		var by := 374.0 + float((b % 2) * 4)
		draw_rect(Rect2(bx, by - 17, 35, 17), Color("#386d43"))
		draw_rect(Rect2(bx + 6, by - 26, 26, 15), Color("#4e8750"))
		draw_rect(Rect2(bx + 13, by - 31, 11, 8), Color("#6c9d59"))
		draw_rect(Rect2(bx + 9, by - 21, 4, 4), Color("#a2bf75"))
		draw_rect(Rect2(bx + 26, by - 18, 4, 4), Color("#d6c27c"))
	# House number plaque and warm porch light.
	draw_rect(Rect2(right - 44, 246, 26, 12), Color("#5d5546"))
	draw_rect(Rect2(right - 40, 249, 18, 5), Color("#d8cba7"))
	draw_rect(Rect2(dx - 19, 248, 9, 15), Color("#54483c"))
	draw_rect(Rect2(dx - 17, 250, 5, 9), Color("#e7d39b"))

func _draw_neighborhood_trees() -> void:
	for i in range(6):
		var x := 475.0 + float(i) * 570.0
		_draw_pixel_tree(x, 365, 1.0 if i % 2 == 0 else 0.85)

func _draw_pixel_tree(x: float, base_y: float, scale: float) -> void:
	var trunk_w := 18.0 * scale
	draw_rect(Rect2(x - trunk_w * 0.5, base_y - 115 * scale, trunk_w, 122 * scale), Color("#765039"))
	draw_rect(Rect2(x - 4 * scale, base_y - 108 * scale, 5 * scale, 102 * scale), Color("#9a6d48"))
	# Blocky layered foliage, matching the chunky pixel clusters in the house art.
	var leaves := [Vector2(-42, -126), Vector2(-12, -151), Vector2(22, -143), Vector2(48, -116), Vector2(-20, -104)]
	for i in range(leaves.size()):
		var p: Vector2 = leaves[i] * scale + Vector2(x, base_y)
		var sizes := [Vector2(58, 45), Vector2(62, 53), Vector2(65, 51), Vector2(53, 42), Vector2(67, 40)]
		var colors := [Color("#477d4a"), Color("#5c914e"), Color("#3d7546"), Color("#4e8750"), Color("#6b9b55")]
		draw_rect(Rect2(p, sizes[i] * scale), colors[i])
	draw_rect(Rect2(x - 28 * scale, base_y - 155 * scale, 17 * scale, 9 * scale), Color("#a3bd70"))
	draw_rect(Rect2(x + 12 * scale, base_y - 138 * scale, 14 * scale, 8 * scale), Color("#a3bd70"))

func _draw_house(x: float, y: float, wall: Color, roof: Color) -> void:
	draw_rect(Rect2(x, y, 118, 105), wall)
	draw_colored_polygon(PackedVector2Array([Vector2(x - 10, y + 8), Vector2(x + 58, y - 42), Vector2(x + 128, y + 8)]), roof)
	draw_rect(Rect2(x + 48, y + 53, 27, 52), Color("#765039"))
	draw_rect(Rect2(x + 12, y + 25, 27, 27), Color("#9fd3df"))
	draw_rect(Rect2(x + 82, y + 25, 25, 27), Color("#9fd3df"))
	draw_line(Vector2(x + 25, y + 25), Vector2(x + 25, y + 52), Color("#fff4d5"), 2.0)
	draw_line(Vector2(x + 12, y + 38), Vector2(x + 39, y + 38), Color("#fff4d5"), 2.0)
	draw_rect(Rect2(x + 5, y + 100, 110, 5), Color("#947d5e"))

func _draw_tree(x: float, y: float, scale: float) -> void:
	draw_rect(Rect2(x - 7.0 * scale, y - 5.0 * scale, 14.0 * scale, 65.0 * scale), Color("#765039"))
	draw_circle(Vector2(x, y - 42.0 * scale), 37.0 * scale, Color("#326d4a"))
	draw_circle(Vector2(x - 21.0 * scale, y - 28.0 * scale), 25.0 * scale, Color("#47865a"))
	draw_circle(Vector2(x + 20.0 * scale, y - 25.0 * scale), 24.0 * scale, Color("#3d7b50"))
	draw_circle(Vector2(x - 10.0 * scale, y - 56.0 * scale), 15.0 * scale, Color("#6a9d5f"))

func _draw_street_sign(x: float, text: String) -> void:
	draw_rect(Rect2(x, 255, 6, 135), Color("#665b48"))
	draw_rect(Rect2(x - 42, 250, 150, 35), Color("#285a48"))
	draw_rect(Rect2(x - 42, 250, 150, 35), Color("#e7d39c"), false, 2.0)
	draw_string(ThemeDB.fallback_font, Vector2(x - 34, 273), text, HORIZONTAL_ALIGNMENT_LEFT, 140, 13, Color("#fff8df"))