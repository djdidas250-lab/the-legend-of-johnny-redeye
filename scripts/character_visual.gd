extends Sprite2D

signal death_animation_finished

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
const CLOWN_SPRITE_SHEET := preload("res://images/clown_1_new.png")
const CLOWN_WALK_SHEET := preload("res://images/sprites/clown_enemy/clown_walk_14.png")
const CLOWN_WALK_FRAME_COUNT := 14
const CLOWN_WALK_FRAME_SIZE := Vector2i(256, 192)
const CLOWN_SPRITE_COLUMNS := 6
const CLOWN_SPRITE_ROWS := 3
const CLOWN_ANIMATION_FRAME_COUNT := 6
const CLOWN_WALK_DISTANCE_PER_FRAME := 24.0
const CLOWN_WALK_BLEND_SECONDS := 0.020
const CLOWN_WALK_BLEND_ALPHA := 0.20
const CLOWN_ATTACK_FRAME_DURATION := 0.10
const CLOWN_DEATH_FRAME_DURATION := 0.22
const CLOWN_DEATH_GROUND_HOLD := 0.85
const CLOWN_TRUCK_IMPACT_DISPLAY_SCALE := 0.82
const CLOWN_NORMALIZED_FRAME_SIZE := 192
const CLOWN_FRAME_CONTENT_SIZE := 188
const CLOWN_FRAME_GROUND_LINE := 190
const CLOWN_WALK_FIRST_FRAME := 0
const CLOWN_ATTACK_FIRST_FRAME := 6
const CLOWN_DEATH_FIRST_FRAME := 12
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
var clown_sheet_image: Image
var clown_sheet_frame_cache: Dictionary = {}
var clown_walk_sheet_image: Image
var clown_walk_frame_cache: Dictionary = {}
var clown_walk_uniform_scale := -1.0
var clown_walk_blend: Sprite2D
var clown_walk_blend_timer := 0.0
var clown_walk_distance := 0.0
var clown_walk_frame_index := 0
var base_position := Vector2.ZERO

func _ready() -> void:
	centered = true
	base_position = position
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	region_filter_clip_enabled = true
	if is_rival:
		scale *= 0.5
		clown_walk_blend = Sprite2D.new()
		clown_walk_blend.name = "ClownWalkPoseBlend"
		clown_walk_blend.centered = true
		clown_walk_blend.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		clown_walk_blend.z_index = 1
		clown_walk_blend.visible = false
		add_child(clown_walk_blend)
	_update_pose()

func _exit_tree() -> void:
	# Each clown atlas cell is a generated ImageTexture. Release the per-actor
	# GPU textures and source Image as soon as this visual leaves the scene so
	# defeated enemies do not retain renderer resources until application exit.
	set_process(false)
	texture = null
	frame_cache.clear()
	clown_sheet_frame_cache.clear()
	clown_sheet_image = null
	clown_walk_frame_cache.clear()
	clown_walk_sheet_image = null
	if is_instance_valid(clown_walk_blend):
		clown_walk_blend.texture = null
	current_frame_key = ""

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
	if is_rival and key_prefix == "clown_truck_impact":
		scale = Vector2(CLOWN_TRUCK_IMPACT_DISPLAY_SCALE, CLOWN_TRUCK_IMPACT_DISPLAY_SCALE)
	else:
		scale = Vector2(rival_display_scale, rival_display_scale) if is_rival else Vector2(0.5, 0.5)

func _remove_near_white_edge_halo(image: Image) -> void:
	# White-matted antialias pixels are only stripped when they are translucent;
	# fully opaque white costume/face pixels remain untouched.
	for y in range(image.get_height()):
		for x in range(image.get_width()):
			var pixel := image.get_pixel(x, y)
			if pixel.a > 0.0 and pixel.a < 0.98 and pixel.r >= 0.86 and pixel.g >= 0.86 and pixel.b >= 0.86:
				image.set_pixel(x, y, Color(0.0, 0.0, 0.0, 0.0))


func _clown_walk_frame_scale() -> float:
	if clown_walk_uniform_scale > 0.0:
		return clown_walk_uniform_scale
	if clown_sheet_image == null:
		clown_sheet_image = CLOWN_SPRITE_SHEET.get_image()
	if clown_sheet_image == null or clown_sheet_image.is_empty():
		return 1.0
	# All six walk and six attack poses share one source-pixel scale. Per-frame
	# "fit to box" made compact poses grow while wide poses shrank, despite
	# their identical 192x192 output canvas. Measure both rows once and use the
	# same limiting dimensions for every locomotion/lunge frame.
	var max_visible_width := 1
	var max_visible_height := 1
	for frame_index in range(CLOWN_ANIMATION_FRAME_COUNT * 2):
		var column := frame_index % CLOWN_SPRITE_COLUMNS
		var row := int(frame_index / CLOWN_SPRITE_COLUMNS)
		var x0 := int(floor(float(column * clown_sheet_image.get_width()) / float(CLOWN_SPRITE_COLUMNS)))
		var x1 := int(floor(float((column + 1) * clown_sheet_image.get_width()) / float(CLOWN_SPRITE_COLUMNS)))
		var y0 := int(floor(float(row * clown_sheet_image.get_height()) / float(CLOWN_SPRITE_ROWS)))
		var y1 := int(floor(float((row + 1) * clown_sheet_image.get_height()) / float(CLOWN_SPRITE_ROWS)))
		var source_frame := clown_sheet_image.get_region(Rect2i(x0, y0, x1 - x0, y1 - y0))
		_remove_near_white_edge_halo(source_frame)
		var used := source_frame.get_used_rect()
		if used.has_area():
			max_visible_width = maxi(max_visible_width, used.size.x)
			max_visible_height = maxi(max_visible_height, used.size.y)
	clown_walk_uniform_scale = minf(
		float(CLOWN_FRAME_CONTENT_SIZE) / float(max_visible_width),
		float(CLOWN_FRAME_CONTENT_SIZE) / float(max_visible_height)
	)
	return clown_walk_uniform_scale


func _clown_sheet_frame(frame_index: int) -> Texture2D:
	var safe_index := clampi(frame_index, 0, CLOWN_SPRITE_COLUMNS * CLOWN_SPRITE_ROWS - 1)
	if clown_sheet_frame_cache.has(safe_index):
		return clown_sheet_frame_cache[safe_index] as Texture2D
	if clown_sheet_image == null:
		clown_sheet_image = CLOWN_SPRITE_SHEET.get_image()
	if clown_sheet_image == null or clown_sheet_image.is_empty():
		push_error("Clown sprite sheet could not be read.")
		return null
	# Divide by proportional boundaries instead of requiring exact multiples.
	# This preserves every source pixel when the atlas dimensions leave a small
	# remainder (the current 1349x736 sheet has 5 extra columns and 1 extra row).
	var column := safe_index % CLOWN_SPRITE_COLUMNS
	var row := int(safe_index / CLOWN_SPRITE_COLUMNS)
	var x0 := int(floor(float(column * clown_sheet_image.get_width()) / float(CLOWN_SPRITE_COLUMNS)))
	var x1 := int(floor(float((column + 1) * clown_sheet_image.get_width()) / float(CLOWN_SPRITE_COLUMNS)))
	var y0 := int(floor(float(row * clown_sheet_image.get_height()) / float(CLOWN_SPRITE_ROWS)))
	var y1 := int(floor(float((row + 1) * clown_sheet_image.get_height()) / float(CLOWN_SPRITE_ROWS)))
	var cell := Rect2i(x0, y0, x1 - x0, y1 - y0)
	if cell.size.x <= 0 or cell.size.y <= 0 or not Rect2i(Vector2i.ZERO, clown_sheet_image.get_size()).encloses(cell):
		push_error("Clown sprite sheet frame bounds are invalid.")
		return null
	var source_frame := clown_sheet_image.get_region(cell)
	_remove_near_white_edge_halo(source_frame)
	var used := source_frame.get_used_rect()
	# Normalize every proportional atlas cell to the exact 192x192 canvas.
	# Reserve a two-pixel transparent safety border so a faint source matte can
	# never be stretched onto the outer texture edge. Keep nearest-neighbour art,
	# horizontal centering, and a shared near-bottom foot baseline.
	var normalized := Image.create(CLOWN_NORMALIZED_FRAME_SIZE, CLOWN_NORMALIZED_FRAME_SIZE, false, Image.FORMAT_RGBA8)
	normalized.fill(Color(0, 0, 0, 0))
	if used.has_area():
		var visible := source_frame.get_region(used)
		var fit_scale := _clown_walk_frame_scale() if safe_index < CLOWN_ANIMATION_FRAME_COUNT * 2 else minf(
			float(CLOWN_FRAME_CONTENT_SIZE) / float(visible.get_width()),
			float(CLOWN_FRAME_CONTENT_SIZE) / float(visible.get_height())
		)
		var target_width := clampi(int(round(float(visible.get_width()) * fit_scale)), 1, CLOWN_FRAME_CONTENT_SIZE)
		var target_height := clampi(int(round(float(visible.get_height()) * fit_scale)), 1, CLOWN_FRAME_CONTENT_SIZE)
		visible.resize(target_width, target_height, Image.INTERPOLATE_NEAREST)
		var target_x := int((CLOWN_NORMALIZED_FRAME_SIZE - target_width) / 2)
		var target_y := CLOWN_FRAME_GROUND_LINE - target_height
		normalized.blit_rect(visible, Rect2i(Vector2i.ZERO, visible.get_size()), Vector2i(target_x, target_y))
	var frame_texture := ImageTexture.create_from_image(normalized)
	clown_sheet_frame_cache[safe_index] = frame_texture
	return frame_texture


func _clown_walk_sheet_frame(frame_index: int) -> Texture2D:
	var safe_index := posmod(frame_index, CLOWN_WALK_FRAME_COUNT)
	if clown_walk_frame_cache.has(safe_index):
		return clown_walk_frame_cache[safe_index] as Texture2D
	if clown_walk_sheet_image == null:
		clown_walk_sheet_image = CLOWN_WALK_SHEET.get_image()
	if clown_walk_sheet_image == null or clown_walk_sheet_image.is_empty():
		push_error("Dedicated clown walk sheet could not be read.")
		return null
	if clown_walk_sheet_image.get_width() != CLOWN_WALK_FRAME_COUNT * CLOWN_WALK_FRAME_SIZE.x or clown_walk_sheet_image.get_height() != CLOWN_WALK_FRAME_SIZE.y:
		push_error("Dedicated clown walk sheet must be exactly 3584x192.")
		return null
	var frame_image := clown_walk_sheet_image.get_region(Rect2i(safe_index * CLOWN_WALK_FRAME_SIZE.x, 0, CLOWN_WALK_FRAME_SIZE.x, CLOWN_WALK_FRAME_SIZE.y))
	var frame_texture := ImageTexture.create_from_image(frame_image)
	clown_walk_frame_cache[safe_index] = frame_texture
	return frame_texture


func _apply_clown_walk_frame(frame_index: int) -> void:
	var frame_texture := _clown_walk_sheet_frame(frame_index)
	if frame_texture == null:
		return
	var safe_index := posmod(frame_index, CLOWN_WALK_FRAME_COUNT)
	var key := "clown_walk:%d:%s" % [safe_index, str(facing < 0.0)]
	if current_frame_key == key:
		return
	if current_frame_key.begins_with("clown_walk:") and texture != null and is_instance_valid(clown_walk_blend):
		clown_walk_blend.texture = texture
		clown_walk_blend.flip_h = flip_h
		clown_walk_blend.modulate = Color(1.0, 1.0, 1.0, CLOWN_WALK_BLEND_ALPHA)
		clown_walk_blend_timer = CLOWN_WALK_BLEND_SECONDS
		clown_walk_blend.visible = true
	elif is_instance_valid(clown_walk_blend):
		clown_walk_blend.visible = false
		clown_walk_blend.texture = null
		clown_walk_blend_timer = 0.0
	texture = frame_texture
	current_frame_key = key
	region_enabled = false
	flip_h = facing < 0.0
	modulate = Color.WHITE
	scale = Vector2(rival_display_scale, rival_display_scale)


func _apply_clown_sheet_frame(frame_index: int, key_prefix: String) -> void:
	var frame_texture := _clown_sheet_frame(frame_index)
	if frame_texture == null:
		return
	var key := "%s:%d:%s" % [key_prefix, frame_index, str(facing < 0.0)]
	if current_frame_key == key:
		return
	if is_rival and key_prefix == "clown_walk" and current_frame_key.begins_with("clown_walk:") and texture != null and is_instance_valid(clown_walk_blend):
		# Cross-fade the outgoing walk pose over the incoming pose for a few
		# milliseconds. This softens hard atlas-cell snaps without changing the
		# authored stride timing, movement speed, or sprite dimensions.
		clown_walk_blend.texture = texture
		clown_walk_blend.flip_h = flip_h
		clown_walk_blend.modulate = Color(1.0, 1.0, 1.0, CLOWN_WALK_BLEND_ALPHA)
		clown_walk_blend_timer = CLOWN_WALK_BLEND_SECONDS
		clown_walk_blend.visible = true
	elif is_instance_valid(clown_walk_blend):
		clown_walk_blend.visible = false
		clown_walk_blend.texture = null
		clown_walk_blend_timer = 0.0
	texture = frame_texture
	current_frame_key = key
	region_enabled = false
	flip_h = facing < 0.0
	modulate = Color.WHITE
	scale = Vector2(rival_display_scale, rival_display_scale)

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

func advance_clown_walk_distance(distance: float) -> void:
	# The six-frame cycle is locked to the horizontal distance the ground
	# carries the clown, not render/physics time. In Stage 2 this is the
	# street-scroll delta (175 px/s while the truck is driving); in Stage 1
	# the owning movement controller supplies actual ground travel.
	if not is_rival or not walking or action_kind != "" or is_zero_approx(distance):
		return
	var cycle_distance := CLOWN_WALK_DISTANCE_PER_FRAME * float(CLOWN_WALK_FRAME_COUNT)
	clown_walk_distance = fposmod(clown_walk_distance + absf(distance), cycle_distance)
	clown_walk_frame_index = posmod(int(floor(clown_walk_distance / CLOWN_WALK_DISTANCE_PER_FRAME + 0.0001)), CLOWN_WALK_FRAME_COUNT)
	# Apply the distance-derived pose immediately. This keeps the Stage 2
	# scroll-driven stride deterministic even when the visual's next process
	# tick occurs after the driving controller has repositioned the sprite.
	_update_pose()


func get_ground_contact_offset() -> float:
	# Every normalized clown cell places the visible feet on row 189 and the
	# common ground-contact line on row 190. Keep that baseline independent
	# of the selected walk pose and transparent canvas bounds.
	if is_rival and texture != null and texture.get_height() == CLOWN_NORMALIZED_FRAME_SIZE and (texture.get_width() == CLOWN_NORMALIZED_FRAME_SIZE or texture.get_width() == CLOWN_WALK_FRAME_SIZE.x):
		return (float(CLOWN_FRAME_GROUND_LINE) - float(CLOWN_NORMALIZED_FRAME_SIZE) * 0.5) * scale.y
	return float(texture.get_height()) * scale.y * 0.5 if texture != null else 0.0

func _process(delta: float) -> void:
	if is_rival and (not walking or action_kind != ""):
		clown_walk_distance = 0.0
		clown_walk_frame_index = 0
	if action_timer > 0.0:
		action_timer = maxf(0.0, action_timer - delta)
		if action_timer <= 0.0:
			if action_kind == "death":
				# Finish the six-frame fall first, then hold the final grounded
				# pose for its authored duration before notifying the owner.
				action_kind = "death_hold"
				action_duration = CLOWN_DEATH_GROUND_HOLD
				action_timer = CLOWN_DEATH_GROUND_HOLD
			elif action_kind == "death_hold":
				# Keep the final death pose active through the remainder of this
				# process tick. The one-shot listener queues the enemy for removal;
				# clearing action_kind here would flash back to idle before teardown.
				modulate = Color.WHITE
				death_animation_finished.emit()
			else:
				action_kind = "death_fall_hold" if action_kind == "death_fall" else ("truck_impact_hold" if action_kind == "truck_impact" else "")
	if is_instance_valid(clown_walk_blend) and clown_walk_blend.visible:
		clown_walk_blend_timer = maxf(0.0, clown_walk_blend_timer - delta)
		clown_walk_blend.modulate.a = CLOWN_WALK_BLEND_ALPHA * clown_walk_blend_timer / CLOWN_WALK_BLEND_SECONDS
		if clown_walk_blend_timer <= 0.0:
			clown_walk_blend.visible = false
			clown_walk_blend.texture = null
	if walking and not side_walk_active and not is_rival:
		# Player depth walking advances on elapsed time. The clown has its own
		# isolated locomotion clock above so no other gait state can stall it.
		frame_timer += delta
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
			var attack_elapsed := action_duration - action_timer
			var attack_frame := clampi(int(attack_elapsed / CLOWN_ATTACK_FRAME_DURATION), 0, CLOWN_ANIMATION_FRAME_COUNT - 1)
			_apply_clown_sheet_frame(CLOWN_ATTACK_FIRST_FRAME + attack_frame, "clown_attack")
		elif action_kind == "hurt":
			# Non-lethal hits stay on the unified atlas. Use a stable walk pose
			# with a brief red highlight; row 3 remains death-only.
			_apply_clown_sheet_frame(CLOWN_WALK_FIRST_FRAME + 2, "clown_hurt")
			modulate = Color(1.0, 0.58, 0.58, 1.0) if int(action_timer * 24.0) % 2 == 0 else Color.WHITE
		elif action_kind == "death" or action_kind == "death_hold":
			var death_elapsed := action_duration - action_timer
			var death_frame := CLOWN_ANIMATION_FRAME_COUNT - 1 if action_kind == "death_hold" else clampi(int(death_elapsed / CLOWN_DEATH_FRAME_DURATION), 0, CLOWN_ANIMATION_FRAME_COUNT - 1)
			_apply_clown_sheet_frame(CLOWN_DEATH_FIRST_FRAME + death_frame, "clown_death")
			if action_kind == "death_hold":
				# Keep the final grounded pose fully visible for the entire hold;
				# fade-out previously made the last authored frame disappear early.
				modulate = Color.WHITE
		elif action_kind == "truck_impact" or action_kind == "truck_impact_hold":
			# The final source cell is the clown straightening back up. Skip it;
			# hold the last knocked-down pose until the driving code removes it.
			var impact_frame_count := maxi(1, CLOWN_TRUCK_IMPACT.size() - 1)
			var impact_frame := impact_frame_count - 1 if action_kind == "truck_impact_hold" else clampi(int((1.0 - action_timer / maxf(action_duration, 0.001)) * impact_frame_count), 0, impact_frame_count - 1)
			_apply_clown_frame(CLOWN_TRUCK_IMPACT, impact_frame, "clown_truck_impact")
		elif walking:
			# Locomotion exclusively uses the separate 14-pose strip. The
			# original unified atlas remains untouched for attacks, hits and death.
			_apply_clown_walk_frame(clown_walk_frame_index)
		else:
			_apply_clown_sheet_frame(CLOWN_WALK_FIRST_FRAME, "clown_idle")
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
		action_duration = CLOWN_ANIMATION_FRAME_COUNT * CLOWN_ATTACK_FRAME_DURATION
		action_timer = action_duration
		action_kind = "attack"
		_update_pose()
	else:
		play_punch()

func play_death() -> void:
	if not is_rival:
		return
	action_duration = CLOWN_ANIMATION_FRAME_COUNT * CLOWN_DEATH_FRAME_DURATION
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
