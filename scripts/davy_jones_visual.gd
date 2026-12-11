extends Sprite2D
## Single-instance Davy Jones renderer. Every animation frame is cropped from
## one authored cell in the four approved transparent source sheets.
const FRAME_SIZE := Vector2i(320, 384)
const SHEETS := {
	"intro": preload("res://images/sprites/davy_intro.png"),
	"walk": preload("res://images/sprites/davy_walk.png"),
	"attack": preload("res://images/sprites/davy_attack.png"),
	"fall": preload("res://images/sprites/davy_fall.png")
}
const FRAME_COUNTS := {"intro": 16, "walk": 14, "attack": 14, "fall": 16}
var animation_name := "walk"
var frame_index := 0
var frame_timer := 0.0
var frame_rate := 9.0
var looping := true
var finished := false
var base_scale := Vector2.ONE
var base_position := Vector2.ZERO

func _ready() -> void:
	base_scale = scale
	base_position = position
	centered = true
	region_enabled = true
	texture = SHEETS[animation_name]
	_apply_frame()

func set_entrance_depth(progress: float) -> void:
	var t := clampf(progress, 0.0, 1.0)
	var eased := t * t * (3.0 - 2.0 * t)
	var scale_factor := lerpf(0.78, 1.0, eased)
	scale = base_scale * scale_factor
	position = base_position + Vector2(0.0, -FRAME_SIZE.y * base_scale.y * (scale_factor - 1.0) * 0.5)

func play_animation(name: String, fps: float = 9.0, loop: bool = true) -> void:
	if not SHEETS.has(name):
		push_warning("Unknown Davy Jones animation: " + name)
		return
	if animation_name == name and looping == loop and not finished:
		return
	animation_name = name
	frame_index = 0
	frame_timer = 0.0
	frame_rate = maxf(1.0, fps)
	looping = loop
	finished = false
	texture = SHEETS[name]
	modulate = Color.WHITE
	_apply_frame()

func _process(delta: float) -> void:
	if finished:
		return
	frame_timer += delta
	var frame_duration := 1.0 / frame_rate
	while frame_timer >= frame_duration:
		frame_timer -= frame_duration
		frame_index += 1
		var count: int = FRAME_COUNTS[animation_name]
		if frame_index >= count:
			if looping:
				frame_index = 0
			else:
				frame_index = count - 1
				finished = true
		_apply_frame()

func _apply_frame() -> void:
	region_rect = Rect2i(frame_index * FRAME_SIZE.x, 0, FRAME_SIZE.x, FRAME_SIZE.y)

func is_animation_finished() -> bool:
	return finished
