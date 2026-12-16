extends Control
## Lightweight, artwork-aligned Golden Variety environmental effects.
## All drawing is performed in the source-image coordinate space and scaled
## once to match the TextureRect's KEEP_ASPECT_COVERED crop. No shaders,
## particles, extra textures, viewports, or full-screen render targets are used.

const SOURCE_SIZE := Vector2(1536.0, 645.0)

var scene_index := 1
var elapsed := 0.0

func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	set_process(true)


func set_scene_index(value: int) -> void:
	scene_index = clampi(value, 1, 4)
	elapsed = 0.0
	queue_redraw()


func _process(delta: float) -> void:
	elapsed += delta
	# One lightweight CanvasItem redraw; all effects share this single overlay.
	queue_redraw()


func _draw() -> void:
	if size.x <= 0.0 or size.y <= 0.0:
		return
	var cover_scale := maxf(size.x / SOURCE_SIZE.x, size.y / SOURCE_SIZE.y)
	var draw_offset := (size - SOURCE_SIZE * cover_scale) * 0.5
	draw_set_transform(draw_offset, 0.0, Vector2(cover_scale, cover_scale))

	_draw_store_signs()
	if scene_index >= 3:
		_draw_headlights()
	if scene_index == 4:
		_draw_wheel_motion()
		_draw_tire_smoke()

	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)


func _draw_store_signs() -> void:
	# The awning sign receives a restrained warm halo and occasional small
	# brightness flutter. The original lettering and sign artwork stay intact.
	var slow_wave := 0.5 + 0.5 * sin(elapsed * 3.1)
	var flicker := 0.82 + 0.12 * slow_wave
	if fposmod(elapsed, 7.3) > 7.08:
		flicker *= 0.72
	var awning := Rect2(252.0, 104.0, 260.0, 163.0)
	draw_rect(awning.grow(7.0), Color(1.0, 0.68, 0.20, 0.018 * flicker), true)
	draw_rect(awning.grow(4.0), Color(1.0, 0.74, 0.32, 0.055 * flicker), false, 5.0)
	draw_rect(awning.grow(1.5), Color(1.0, 0.82, 0.48, 0.11 * flicker), false, 2.0)

	# The OPEN tubing pulses more smoothly, with blue outer spill and a warm
	# red inner edge. Only the sign's small window area is affected.
	var neon_pulse := 0.52 + 0.48 * (0.5 + 0.5 * sin(elapsed * 2.45))
	var open_sign := Rect2(232.0, 307.0, 64.0, 43.0)
	draw_rect(open_sign.grow(9.0), Color(0.18, 0.48, 1.0, 0.018 * neon_pulse), false, 12.0)
	draw_rect(open_sign.grow(5.0), Color(0.20, 0.55, 1.0, 0.075 * neon_pulse), false, 6.0)
	draw_rect(open_sign.grow(1.5), Color(1.0, 0.24, 0.24, 0.12 * neon_pulse), false, 3.0)


func _draw_headlights() -> void:
	# Two soft warm beams project forward from the truck's front lamps.
	var beam_color := Color(1.0, 0.79, 0.49, 0.052)
	var beam_color_soft := Color(1.0, 0.84, 0.60, 0.026)
	var left_beam := PackedVector2Array([
		Vector2(1268.0, 365.0), Vector2(1536.0, 405.0),
		Vector2(1536.0, 493.0), Vector2(1268.0, 383.0)
	])
	var right_beam := PackedVector2Array([
		Vector2(1401.0, 366.0), Vector2(1536.0, 415.0),
		Vector2(1536.0, 492.0), Vector2(1401.0, 383.0)
	])
	draw_colored_polygon(left_beam, beam_color_soft)
	draw_colored_polygon(right_beam, beam_color_soft)
	draw_colored_polygon(PackedVector2Array([
		Vector2(1268.0, 369.0), Vector2(1536.0, 428.0),
		Vector2(1536.0, 467.0), Vector2(1268.0, 378.0)
	]), beam_color)

	# Lens bloom and a broad low-opacity pavement pool, rather than a shader
	# or a second fullscreen light pass.
	for lamp in [Vector2(1268.0, 374.0), Vector2(1401.0, 374.0)]:
		draw_circle(lamp, 24.0, Color(1.0, 0.72, 0.36, 0.035))
		draw_circle(lamp, 15.0, Color(1.0, 0.82, 0.53, 0.075))
		draw_circle(lamp, 8.0, Color(1.0, 0.91, 0.69, 0.12))
	draw_circle(Vector2(1480.0, 535.0), 100.0, Color(1.0, 0.73, 0.39, 0.035))
	draw_circle(Vector2(1480.0, 535.0), 58.0, Color(1.0, 0.79, 0.49, 0.035))


func _draw_wheel_motion() -> void:
	# Rotating hubcap spokes provide motion without replacing or rotating the
	# original tire artwork. The rear wheel is intentionally more prominent.
	_draw_spinning_wheel(Vector2(640.0, 480.0), 28.0, 1.0)
	_draw_spinning_wheel(Vector2(1105.0, 501.0), 34.0, 1.18)


func _draw_spinning_wheel(center: Vector2, radius: float, speed: float) -> void:
	var angle_offset := elapsed * 19.0 * speed
	for spoke in range(5):
		var angle := angle_offset + float(spoke) * TAU / 5.0
		var inner := center + Vector2(cos(angle), sin(angle)) * (radius * 0.28)
		var outer := center + Vector2(cos(angle), sin(angle)) * radius
		draw_line(inner, outer, Color(0.83, 0.84, 0.82, 0.32), 2.0, true)
	draw_arc(center, radius + 8.0, angle_offset, angle_offset + 1.15, 16, Color(0.88, 0.88, 0.84, 0.25), 2.0, true)


func _draw_tire_smoke() -> void:
	# A bounded set of 12 deterministic puffs loops around the authored rear
	# tire smoke. Four smaller wisps support the front tire. No GPUParticles2D,
	# per-puff nodes, or unbounded particle allocation is created.
	for index in range(12):
		var phase := fposmod(elapsed * 0.62 + float(index) / 12.0, 1.0)
		var drift := phase * 112.0
		var puff := Vector2(
			625.0 - drift + sin(elapsed * 2.1 + float(index)) * 7.0,
			465.0 - phase * 54.0 + sin(elapsed * 1.7 + float(index) * 0.8) * 5.0
		)
		var radius := 7.0 + phase * 22.0
		var alpha := (1.0 - phase) * 0.19
		_draw_soft_smoke_puff(puff, radius, alpha)
	for index in range(4):
		var phase := fposmod(elapsed * 0.48 + float(index) / 4.0, 1.0)
		var puff := Vector2(
			1092.0 - phase * 48.0 + sin(elapsed * 1.8 + float(index)) * 4.0,
			558.0 - phase * 20.0
		)
		_draw_soft_smoke_puff(puff, 5.0 + phase * 13.0, (1.0 - phase) * 0.13)


func _draw_soft_smoke_puff(center: Vector2, radius: float, alpha: float) -> void:
	draw_circle(center, radius, Color(0.70, 0.70, 0.68, alpha * 0.28))
	draw_circle(center + Vector2(-radius * 0.22, -radius * 0.16), radius * 0.70, Color(0.82, 0.82, 0.79, alpha * 0.36))
	draw_circle(center + Vector2(radius * 0.24, radius * 0.12), radius * 0.42, Color(0.91, 0.90, 0.86, alpha * 0.26))
