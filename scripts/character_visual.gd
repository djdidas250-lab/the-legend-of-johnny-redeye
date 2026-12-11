extends Sprite2D

# John’s complete player animation set is rebuilt from the three supplied
# reference images by tools/prepare_john_animations.py.
const FRAME_SIZE := Vector2i(512, 184)
const JOHN_WALK := preload("res://images/sprites/john_walk.png")
const JOHN_WALK_AWAY := preload("res://images/sprites/john_walk_away.png")
const JOHN_WALK_TOWARD := preload("res://images/sprites/john_walk_toward.png")
const JOHN_PUNCH := preload("res://images/sprites/john_punch.png")
const JOHN_WALK_ATTACK := preload("res://images/sprites/john_walk_attack.png")
const JOHN_HURT_RECOVERY := preload("res://images/sprites/john_hurt_recovery.png")
const JOHN_SLINGSHOT := preload("res://images/sprites/john_slingshot.png")
const ENEMY_UPDATED_SHEET := preload("res://images/sprites/enemy_updated.png")
const CLOWN_IDLE := [
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_01.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_02.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_03.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_04.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_05.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_06.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_07.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_08.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_09.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_10.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_11.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_idle_12.png")
]
const CLOWN_WALK := [
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_01.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_02.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_03.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_04.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_05.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_06.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_07.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_08.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_09.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_10.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_11.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_walk_12.png")
]
const CLOWN_ATTACKS := [
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_01.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_02.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_03.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_04.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_05.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_06.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_07.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_08.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_09.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_10.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_11.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_12.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_13.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_14.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_attacks_15.png")
]
const CLOWN_HIT := [
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_01.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_02.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_03.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_04.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_05.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_06.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_07.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_08.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_09.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_10.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_hit_11.png")
]
const CLOWN_DEATH := [
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_01.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_02.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_03.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_04.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_05.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_06.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_07.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_08.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_09.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_10.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_death_11.png")
]
const CLOWN_TRUCK_IMPACT := [
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_01.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_02.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_03.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_04.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_05.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_06.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_07.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_08.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_09.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_10.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_11.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_12.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_13.png"),
	preload("res://images/sprites/clown_enemy/clown_enemy_animation_assets/clown_truck_impact_14.png")
]
const SIDE_WALK_FRAME_COUNT := 14
const SIDE_WALK_FPS := 10.0
# At the player's 76 px/s walk speed, one six-frame cycle spans 0.6 seconds.
# Drive the side cycle from actual travel so feet do not animate while blocked.
const DEPTH_WALK_FRAME_COUNT := 3
const DEPTH_WALK_FPS := 9.0
const PUNCH_FRAME_COUNT := 14
const HURT_FRAME_COUNT := 14
const DEATH_FALL_FRAME_COUNT := 4
const DEATH_FALL_LANDED_FRAME := 3
const SLINGSHOT_FRAME_COUNT := 14

var is_rival := false
var rival_display_scale := 0.5
var rival_variant := 0
var facing := 1.0
var depth_direction := 0.0
var walking := false
var frame_timer := 0.0
var side_walk_phase := 0.0
var side_walk_frame_index := 0
var side_walk_active := false
var action_timer := 0.0
var action_duration := 0.26
var action_frame_start := 0
var action_frame_count := 14
var action_kind := ""
var current_frame_key := ""
var frame_cache: Dictionary = {}
var clown_idle_elapsed := 0.0
var base_position := Vector2.ZERO

func _ready() -> void:
	centered = true
	base_position = position
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	region_filter_clip_enabled = true
	if is_rival:
		scale *= 0.5
	_update_pose()

func _frame_texture(sheet: Texture2D, frame_index: int) -> Texture2D:
	var key := "%s:%d" % [sheet.resource_path, frame_index]
	if frame_cache.has(key):
		return frame_cache[key]
	var source := sheet.get_image()
	var rect := Rect2i(frame_index * FRAME_SIZE.x, 0, FRAME_SIZE.x, FRAME_SIZE.y)
	var result := ImageTexture.create_from_image(source.get_region(rect))
	frame_cache[key] = result
	return result

func _apply_frame(sheet: Texture2D, frame_index: int, key_prefix: String, flip: bool = true) -> void:
	var count := int(sheet.get_width() / FRAME_SIZE.x)
	var safe_index := clampi(frame_index, 0, count - 1)
	var key := "%s:%s:%d:%s" % [key_prefix, sheet.resource_path, safe_index, str(facing < 0.0)]
	if current_frame_key == key:
		return
	texture = _frame_texture(sheet, safe_index)
	current_frame_key = key
	region_enabled = false
	flip_h = flip and facing < 0.0
	scale = Vector2(0.5, 0.5)

func _apply_clown_frame(frames: Array, frame_index: int, key_prefix: String) -> void:
	if frames.is_empty():
		return
	var safe_index := clampi(frame_index, 0, frames.size() - 1)
	var frame_texture := frames[safe_index] as Texture2D
	var key := "%s:%d:%s" % [key_prefix, safe_index, str(facing < 0.0)]
	if current_frame_key == key:
		return
	texture = frame_texture
	current_frame_key = key
	region_enabled = false
	flip_h = facing < 0.0
	scale = Vector2(rival_display_scale, rival_display_scale) if is_rival else Vector2(0.5, 0.5)

func set_side_walk_motion(_distance: float, _delta: float, moving_side: bool) -> void:
	if not moving_side:
		side_walk_active = false
		side_walk_phase = 0.0
		side_walk_frame_index = 0
		# A vertical walk still uses frame_timer for its front/back cycle.
		# Reset only when truly idle, never on every depth-movement physics tick.
		if not walking:
			frame_timer = 0.0
		return
	if not side_walk_active:
		side_walk_active = true
		side_walk_phase = 0.0
		frame_timer = 0.0
	# Accumulate distance actually travelled, not elapsed wall-clock time. This
	# keeps the stride phase locked to movement and prevents foot sliding when
	# collisions, touch input, or frame pacing alter the player's displacement.
	var cycle_distance := 76.0 / SIDE_WALK_FPS * SIDE_WALK_FRAME_COUNT
	side_walk_phase = fposmod(side_walk_phase + maxf(_distance, 0.0), cycle_distance)
	# Keep frame_timer as the canonical cycle clock (seconds), but derive it
	# from travelled distance so playback stays foot-locked to movement.
	frame_timer = side_walk_phase / 76.0

func _process(delta: float) -> void:
	if action_timer > 0.0:
		action_timer = maxf(0.0, action_timer - delta)
		if action_timer <= 0.0:
			action_kind = "death_fall_hold" if action_kind == "death_fall" else ("death_hold" if action_kind == "death" else ("truck_impact_hold" if action_kind == "truck_impact" else ""))
	if walking and not side_walk_active:
		# Depth walking advances on elapsed time. Side walking is advanced only
		# by measured horizontal travel in set_side_walk_motion(), never both.
		frame_timer += delta
	if is_rival and action_kind == "" and not walking:
		clown_idle_elapsed += delta
	if walking:
		side_walk_frame_index = posmod(int(floor(frame_timer * SIDE_WALK_FPS)), SIDE_WALK_FRAME_COUNT)
	position = base_position
	rotation = 0.0
	_update_pose()

func _update_locomotion_pose() -> void:
	if absf(depth_direction) > 0.25:
		var sheet := JOHN_WALK_TOWARD if depth_direction > 0.0 else JOHN_WALK_AWAY
		var frame := int(floor(frame_timer * DEPTH_WALK_FPS)) % DEPTH_WALK_FRAME_COUNT if walking else 1
		_apply_frame(sheet, frame, "john_depth", false)
	elif walking:
		_apply_frame(JOHN_WALK, side_walk_frame_index, "john_side")
	else:
		_apply_frame(JOHN_WALK, 0, "john_idle")

func _update_pose() -> void:
	if is_rival:
		if action_kind == "attack":
			var attack_progress := 1.0 - action_timer / maxf(action_duration, 0.001)
			var attack_frame := clampi(int(attack_progress * CLOWN_ATTACKS.size()), 0, CLOWN_ATTACKS.size() - 1)
			_apply_clown_frame(CLOWN_ATTACKS, attack_frame, "clown_attack")
		elif action_kind == "hurt":
			var hit_progress := 1.0 - action_timer / maxf(action_duration, 0.001)
			var hit_frame := clampi(int(hit_progress * CLOWN_HIT.size()), 0, CLOWN_HIT.size() - 1)
			_apply_clown_frame(CLOWN_HIT, hit_frame, "clown_hit")
		elif action_kind == "death" or action_kind == "death_hold":
			var death_frame := CLOWN_DEATH.size() - 1 if action_kind == "death_hold" else clampi(int((1.0 - action_timer / maxf(action_duration, 0.001)) * CLOWN_DEATH.size()), 0, CLOWN_DEATH.size() - 1)
			_apply_clown_frame(CLOWN_DEATH, death_frame, "clown_death")
		elif action_kind == "truck_impact" or action_kind == "truck_impact_hold":
			# The final source cell is the clown straightening back up. Skip it;
			# hold the last knocked-down pose until the driving code removes it.
			var impact_frame_count := maxi(1, CLOWN_TRUCK_IMPACT.size() - 1)
			var impact_frame := impact_frame_count - 1 if action_kind == "truck_impact_hold" else clampi(int((1.0 - action_timer / maxf(action_duration, 0.001)) * impact_frame_count), 0, impact_frame_count - 1)
			_apply_clown_frame(CLOWN_TRUCK_IMPACT, impact_frame, "clown_truck_impact")
		elif walking:
			var walk_frame := posmod(int(floor(frame_timer * 10.5)), CLOWN_WALK.size())
			_apply_clown_frame(CLOWN_WALK, walk_frame, "clown_walk")
		else:
			var idle_frame := posmod(int(floor(clown_idle_elapsed * 4.0)), CLOWN_IDLE.size())
			_apply_clown_frame(CLOWN_IDLE, idle_frame, "clown_idle")
		return

	if action_kind == "attack":
		if walking:
			# Follow the authored bottom-row walk-combat cycle while the player
			# is moving. Its changing leg poses keep the feet animated mid-attack.
			# Stationary attacks continue to use the original punch atlas.
			var walk_attack_frame := posmod(side_walk_frame_index, 7) if side_walk_active else posmod(int(floor(frame_timer * SIDE_WALK_FPS)), 7)
			_apply_frame(JOHN_WALK_ATTACK, walk_attack_frame, "john_walk_attack")
		else:
			var elapsed := action_duration - action_timer
			var local_frame := clampi(int(elapsed / maxf(action_duration, 0.001) * action_frame_count), 0, action_frame_count - 1)
			var frame := action_frame_start + local_frame
			_apply_frame(JOHN_PUNCH, frame, "john_punch")
	elif action_kind == "hurt":
		var elapsed := action_duration - action_timer
		var frame := clampi(int(elapsed / maxf(action_duration, 0.001) * 3.0), 0, 2)
		_apply_frame(JOHN_HURT_RECOVERY, frame, "john_hurt")
	elif action_kind == "death_recovery":
		var elapsed := action_duration - action_timer
		var frame := clampi(int(elapsed / maxf(action_duration, 0.001) * HURT_FRAME_COUNT), 0, HURT_FRAME_COUNT - 1)
		_apply_frame(JOHN_HURT_RECOVERY, frame, "john_recovery")
	elif action_kind == "death_fall" or action_kind == "death_fall_hold":
		# A fatal fall uses only the first four falling/impact poses. The later
		# seated and get-up poses belong to the separate recovery animation.
		var frame := DEATH_FALL_LANDED_FRAME if action_kind == "death_fall_hold" else clampi(
			int((action_duration - action_timer) / maxf(action_duration, 0.001) * DEATH_FALL_FRAME_COUNT),
			0, DEATH_FALL_FRAME_COUNT - 1
		)
		_apply_frame(JOHN_HURT_RECOVERY, frame, "john_death_fall")
	elif action_kind == "slingshot" or action_kind == "walk_slingshot":
		var elapsed := action_duration - action_timer
		var frame := clampi(int(elapsed / maxf(action_duration, 0.001) * SLINGSHOT_FRAME_COUNT), 0, SLINGSHOT_FRAME_COUNT - 1)
		_apply_frame(JOHN_SLINGSHOT, frame, "john_slingshot")
	else:
		_update_locomotion_pose()

func play_punch(step: int = 1) -> void:
	# The authored sheet is row-major: left punch uses frames 0-2,
	# right punch uses frames 3-6, and the kick uses frames 7-13.
	# A button press plays only its selected section.
	var attack_step := clampi(step, 1, 3)
	action_frame_start = 0 if attack_step == 1 else (3 if attack_step == 2 else 7)
	action_frame_count = 3 if attack_step == 1 else (4 if attack_step == 2 else 7)
	action_duration = 0.40
	action_timer = action_duration
	action_kind = "attack"
	_update_pose()


# Keep the previous method name as a compatibility alias for existing callers.
func play_headbutt() -> void:
	if is_rival:
		action_duration = 0.35
		action_timer = action_duration
		action_kind = "attack"
		_update_pose()
	else:
		play_punch()

func play_death() -> void:
	if not is_rival:
		return
	action_duration = 0.78
	action_timer = action_duration
	action_kind = "death"
	walking = false
	depth_direction = 0.0
	_update_pose()

func play_truck_impact() -> void:
	if not is_rival:
		return
	action_duration = 0.64
	action_timer = action_duration
	action_kind = "truck_impact"
	walking = false
	depth_direction = 0.0
	_update_pose()

func play_hurt() -> void:
	action_duration = 0.18 if is_rival else 0.48
	action_timer = action_duration
	action_kind = "hurt"
	walking = false
	_update_pose()

func play_death_recovery() -> void:
	action_duration = 2.40
	action_timer = action_duration
	action_kind = "death_recovery"
	walking = false
	depth_direction = 0.0
	_update_pose()

func play_death_fall() -> void:
	# Play the four authored falling/impact poses, then hold on the landed pose.
	action_duration = 1.05
	action_timer = action_duration
	action_kind = "death_fall"
	walking = false
	depth_direction = 0.0
	_update_pose()

func play_slingshot() -> void:
	action_duration = 1.40
	action_timer = action_duration
	action_kind = "slingshot"
	_update_pose()

func play_walk_slingshot() -> void:
	action_duration = 1.40
	action_timer = action_duration
	action_kind = "walk_slingshot"
	walking = true
	depth_direction = 0.0
	_update_pose()
