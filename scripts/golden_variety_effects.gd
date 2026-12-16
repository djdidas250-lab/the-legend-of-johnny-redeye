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
	# Coordinates are measured in the supplied 1536x645 artwork space. The
	# original pass used guessed offsets, which placed square outlines beside
	# the actual sign and OPEN window. Broad radial spill avoids panel-like edges.
	var slow_wave := 0.5 + 0.5 * sin(elapsed * 2.7)
	var irregular_flicker := 1.0
	if fposmod(elapsed, 6.8) > 6.48:
		irregular_flicker = 0.62
	var sign_flicker := (0.78 + 0.22 * slow_wave) * irregular_flicker
	var sign_center := Vector2(475.0, 135.0)
	var sign_rect := Rect2(389.0, 76.0, 171.0, 118.0)
	draw_circle(sign_center, 116.0, Color(1.0, 0.56, 0.12, 0.020 * sign_flicker))
	draw_circle(sign_center, 82.0, Color(1.0, 0.66, 0.20, 0.030 * sign_flicker))
	draw_circle(sign_center, 48.0, Color(1.0, 0.78, 0.34, 0.035 * sign_flicker))
	draw_rect(sign_rect, Color(1.0, 0.68, 0.20, 0.045 * sign_flicker), true)

	# Warm light is confined to the actual storefront glass, preserving detail.
	var interior_pulse := 0.82 + 0.18 * (0.5 + 0.5 * sin(elapsed * 1.9 + 0.7))
	for window in [
		Rect2(194.0, 202.0, 169.0, 130.0),
		Rect2(365.0, 202.0, 157.0, 130.0),
		Rect2(520.0, 208.0, 48.0, 123.0)
	]:
		var window_center: Vector2 = window.get_center()
		draw_circle(window_center, 78.0, Color(1.0, 0.57, 0.20, 0.014 * interior_pulse))
		draw_rect(window, Color(1.0, 0.66, 0.29, 0.060 * interior_pulse), true)

	# Purple neon spill follows the actual OPEN sign window, not a misplaced box.
	var neon_pulse := 0.68 + 0.32 * (0.5 + 0.5 * sin(elapsed * 3.0))
	if fposmod(elapsed, 8.1) > 7.82:
		neon_pulse *= 0.58
	var open_center := Vector2(398.0, 242.0)
	var open_rect := Rect2(370.0, 226.0, 54.0, 31.0)
	draw_circle(open_center, 66.0, Color(0.48, 0.12, 1.0, 0.025 * neon_pulse))
	draw_circle(open_center, 43.0, Color(0.62, 0.20, 1.0, 0.045 * neon_pulse))
	draw_circle(open_center, 25.0, Color(0.72, 0.30, 1.0, 0.055 * neon_pulse))
	draw_rect(open_rect.grow(2.0), Color(0.60, 0.18, 1.0, 0.075 * neon_pulse), true)
	draw_rect(open_rect.grow(1.0), Color(0.82, 0.48, 1.0, 0.12 * neon_pulse), false, 2.0)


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
	# Centres calibrated against the visible wheel hubs in the 1536x645 source
	# artwork after accounting for the full-rect aspect-cover crop.
	_draw_spinning_wheel(Vector2(675.0, 373.0), 25.0, 1.0)
	_draw_spinning_wheel(Vector2(1056.0, 385.0), 30.0, 1.18)


func _draw_spinning_wheel(center: Vector2, radius: float, speed: float) -> void:
	var angle_offset := elapsed * 19.0 * speed
	for spoke in range(5):
		var angle := angle_offset + float(spoke) * TAU / 5.0
		var inner := center + Vector2(cos(angle), sin(angle)) * (radius * 0.28)
		var outer := center + Vector2(cos(angle), sin(angle)) * radius
		draw_line(inner, outer, Color(0.83, 0.84, 0.82, 0.32), 2.0, true)
	draw_arc(center, radius + 8.0, angle_offset, angle_offset + 1.15, 16, Color(0.88, 0.88, 0.84, 0.25), 2.0, true)


func _draw_tire_smoke() -> void:
	# A fixed number of deterministic puffs keeps the effect inexpensive while
	# increasing its footprint and anchoring each plume at the tire contact.
	for index in range(12):
		var phase := fposmod(elapsed * 0.62 + float(index) / 12.0, 1.0)
		var drift := phase * 126.0
		var puff := Vector2(
			678.0 - drift + sin(elapsed * 2.1 + float(index)) * 8.0,
			426.0 - phase * 57.0 + sin(elapsed * 1.7 + float(index) * 0.8) * 6.0
		)
		var radius := 10.0 + phase * 29.0
		var alpha := (1.0 - phase) * 0.21
		_draw_soft_smoke_puff(puff, radius, alpha)
	for index in range(6):
		var phase := fposmod(elapsed * 0.48 + float(index) / 6.0, 1.0)
		var puff := Vector2(
			1056.0 - phase * 64.0 + sin(elapsed * 1.8 + float(index)) * 5.0,
			442.0 - phase * 25.0
		)
		_draw_soft_smoke_puff(puff, 8.0 + phase * 18.0, (1.0 - phase) * 0.16)


func _draw_soft_smoke_puff(center: Vector2, radius: float, alpha: float) -> void:
	draw_circle(center, radius, Color(0.70, 0.70, 0.68, alpha * 0.28))
	draw_circle(center + Vector2(-radius * 0.22, -radius * 0.16), radius * 0.70, Color(0.82, 0.82, 0.79, alpha * 0.36))
	draw_circle(center + Vector2(radius * 0.24, radius * 0.12), radius * 0.42, Color(0.91, 0.90, 0.86, alpha * 0.26))
