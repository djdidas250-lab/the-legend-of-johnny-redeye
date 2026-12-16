extends Control
## Lightweight, artwork-aligned Golden Variety environmental effects.
## Draws in the 1536x645 source-art coordinate space and applies the same
## aspect-cover transform as the cutscene image. One CanvasItem only.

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
	# Actual Golden Variety sign face in the supplied 1536x645 artwork.
	var sign_center := Vector2(367.0, 185.0)
	var sign_rect := Rect2(254.0, 103.0, 226.0, 165.0)
	var slow_wave := 0.5 + 0.5 * sin(elapsed * 2.4)
	var irregular_flicker := 1.0
	if fposmod(elapsed, 5.9) > 5.58:
		irregular_flicker = 0.42
	elif fposmod(elapsed, 3.7) > 3.54:
		irregular_flicker = 0.68
	var sign_pulse := (0.78 + 0.34 * slow_wave) * irregular_flicker
	draw_circle(sign_center, 166.0, Color(1.0, 0.43, 0.08, 0.105 * sign_pulse))
	draw_circle(sign_center, 112.0, Color(1.0, 0.56, 0.12, 0.135 * sign_pulse))
	draw_circle(sign_center, 70.0, Color(1.0, 0.69, 0.22, 0.105 * sign_pulse))
	draw_rect(sign_rect, Color(1.0, 0.60, 0.16, 0.075 * sign_pulse), true)

	# Independent letter cells receive small electrical dips.
	var letter_cells: Array[Rect2] = [
		Rect2(275.0, 124.0, 30.0, 50.0), Rect2(307.0, 124.0, 30.0, 50.0),
		Rect2(339.0, 124.0, 30.0, 50.0), Rect2(371.0, 124.0, 30.0, 50.0),
		Rect2(403.0, 124.0, 30.0, 50.0), Rect2(435.0, 124.0, 30.0, 50.0),
		Rect2(276.0, 183.0, 30.0, 54.0), Rect2(308.0, 183.0, 30.0, 54.0),
		Rect2(340.0, 183.0, 30.0, 54.0), Rect2(372.0, 183.0, 30.0, 54.0),
		Rect2(404.0, 183.0, 30.0, 54.0), Rect2(436.0, 183.0, 30.0, 54.0)
	]
	for index in range(letter_cells.size()):
		var phase := elapsed * (3.1 + float(index % 3) * 0.55) + float(index) * 1.73
		var letter_level := 0.5 + 0.5 * sin(phase)
		var dropout := 0.0
		if fposmod(elapsed * 0.72 + float(index) * 0.137, 4.6) > 4.48:
			dropout = 0.34
		var dim_alpha := clampf((0.08 + letter_level * 0.17 + dropout) * sign_pulse, 0.0, 0.42)
		draw_rect(letter_cells[index], Color(0.10, 0.055, 0.018, dim_alpha), true)
		var letter_glow := 0.035 + letter_level * 0.105
		draw_circle(letter_cells[index].get_center(), 15.0, Color(1.0, 0.68, 0.22, letter_glow * sign_pulse))

	var interior_pulse := 0.78 + 0.30 * (0.5 + 0.5 * sin(elapsed * 1.8 + 0.7))
	for window in [
		Rect2(0.0, 260.0, 130.0, 139.0),
		Rect2(226.0, 273.0, 224.0, 130.0),
		Rect2(320.0, 273.0, 64.0, 130.0)
	]:
		var window_center: Vector2 = window.get_center()
		draw_circle(window_center, 76.0, Color(1.0, 0.52, 0.16, 0.040 * interior_pulse))
		draw_rect(window, Color(1.0, 0.66, 0.29, 0.075 * interior_pulse), true)

	# OPEN neon aligned to the actual window at x~234..300.
	var neon_pulse := 0.62 + 0.48 * (0.5 + 0.5 * sin(elapsed * 3.2 + 0.4))
	if fposmod(elapsed, 7.4) > 7.08:
		neon_pulse *= 0.48
	var open_center := Vector2(267.0, 328.0)
	var open_rect := Rect2(233.0, 309.0, 67.0, 39.0)
	draw_circle(open_center, 86.0, Color(0.42, 0.08, 1.0, 0.085 * neon_pulse))
	draw_circle(open_center, 56.0, Color(0.56, 0.16, 1.0, 0.135 * neon_pulse))
	draw_circle(open_center, 31.0, Color(0.70, 0.30, 1.0, 0.17 * neon_pulse))
	draw_rect(open_rect.grow(4.0), Color(0.52, 0.12, 1.0, 0.12 * neon_pulse), true)
	draw_rect(open_rect.grow(1.0), Color(0.80, 0.52, 1.0, 0.22 * neon_pulse), false, 2.0)


func _draw_headlights() -> void:
	var pulse := 0.72 + 0.38 * (0.5 + 0.5 * sin(elapsed * 4.1))
	if fposmod(elapsed, 6.2) > 6.02:
		pulse *= 0.78
	var beam_color := Color(1.0, 0.80, 0.48, 0.105 * pulse)
	var beam_color_soft := Color(1.0, 0.85, 0.62, 0.060 * pulse)
	draw_colored_polygon(PackedVector2Array([
		Vector2(1268.0, 365.0), Vector2(1536.0, 398.0),
		Vector2(1536.0, 510.0), Vector2(1268.0, 391.0)
	]), beam_color_soft)
	draw_colored_polygon(PackedVector2Array([
		Vector2(1401.0, 366.0), Vector2(1536.0, 415.0),
		Vector2(1536.0, 500.0), Vector2(1401.0, 386.0)
	]), beam_color_soft)
	draw_colored_polygon(PackedVector2Array([
		Vector2(1268.0, 369.0), Vector2(1536.0, 428.0),
		Vector2(1536.0, 467.0), Vector2(1268.0, 378.0)
	]), beam_color)

	for lamp in [Vector2(1268.0, 382.0), Vector2(1401.0, 375.0)]:
		draw_circle(lamp, 38.0, Color(1.0, 0.66, 0.28, 0.075 * pulse))
		draw_circle(lamp, 25.0, Color(1.0, 0.75, 0.40, 0.13 * pulse))
		draw_circle(lamp, 14.0, Color(1.0, 0.87, 0.60, 0.20 * pulse))
		draw_circle(lamp, 7.0, Color(1.0, 0.96, 0.80, 0.25 * pulse))
	draw_circle(Vector2(1480.0, 535.0), 126.0, Color(1.0, 0.67, 0.30, 0.065 * pulse))
	draw_circle(Vector2(1480.0, 535.0), 72.0, Color(1.0, 0.77, 0.44, 0.085 * pulse))


func _draw_wheel_motion() -> void:
	# Centres and radii measured from the user's native-resolution reference.
	_draw_spinning_wheel(Vector2(638.0, 488.0), 38.0, 1.0)
	_draw_spinning_wheel(Vector2(1144.0, 507.0), 49.0, 1.12)


func _draw_spinning_wheel(center: Vector2, radius: float, speed: float) -> void:
	var angle_offset := elapsed * 19.0 * speed
	for spoke in range(6):
		var angle := angle_offset + float(spoke) * TAU / 6.0
		var inner := center + Vector2(cos(angle), sin(angle)) * (radius * 0.22)
		var outer := center + Vector2(cos(angle), sin(angle)) * (radius * 0.88)
		draw_line(inner, outer, Color(0.90, 0.91, 0.88, 0.42), 2.2, true)
	draw_arc(center, radius * 0.94, angle_offset, angle_offset + 1.35, 20, Color(0.96, 0.96, 0.91, 0.44), 2.5, true)
	draw_arc(center, radius * 0.70, -angle_offset * 0.72, -angle_offset * 0.72 + 1.0, 16, Color(0.72, 0.76, 0.76, 0.30), 1.8, true)


func _draw_tire_smoke() -> void:
	# Fixed-count CanvasItem puffs: larger rear burnout plume and smaller
	# front contact plume, without particles, textures or per-puff nodes.
	for index in range(20):
		var phase := fposmod(elapsed * 0.48 + float(index) / 20.0, 1.0)
		var drift := phase * 218.0
		var puff := Vector2(
			642.0 - drift + sin(elapsed * 1.9 + float(index) * 0.7) * 12.0,
			535.0 - phase * 83.0 + sin(elapsed * 1.5 + float(index)) * 8.0
		)
		var radius := 14.0 + phase * 34.0
		var alpha := (1.0 - phase) * 0.43
		_draw_soft_smoke_puff(puff, radius, alpha)
	for index in range(10):
		var phase := fposmod(elapsed * 0.56 + float(index) / 10.0, 1.0)
		var puff := Vector2(
			1145.0 - phase * 88.0 + sin(elapsed * 1.7 + float(index)) * 7.0,
			588.0 - phase * 34.0 + sin(elapsed * 1.4 + float(index) * 0.8) * 5.0
		)
		_draw_soft_smoke_puff(puff, 12.0 + phase * 23.0, (1.0 - phase) * 0.32)


func _draw_soft_smoke_puff(center: Vector2, radius: float, alpha: float) -> void:
	draw_circle(center, radius, Color(0.72, 0.73, 0.72, alpha * 0.42))
	draw_circle(center + Vector2(-radius * 0.22, -radius * 0.16), radius * 0.70, Color(0.86, 0.86, 0.83, alpha * 0.48))
	draw_circle(center + Vector2(radius * 0.24, radius * 0.12), radius * 0.42, Color(0.96, 0.95, 0.90, alpha * 0.38))
