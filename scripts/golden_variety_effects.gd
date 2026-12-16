extends Control
## Reference-calibrated Golden Variety cutscene lighting and wheel effects.
## Coordinates are in 1536x645 source-art space; all geometry stays under the
## aspect-cover transform. One lightweight CanvasItem; no particle nodes.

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
	_draw_storefront_windows()
	_draw_open_neon()
	if scene_index >= 3:
		_draw_headlights()
	if scene_index == 4:
		_draw_wheel_motion()
		_draw_tire_smoke()
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func _draw_storefront_windows() -> void:
	# Warm interior spill only. Golden Variety sign glow and letter flicker
	# were removed entirely at the user's request.
	var pulse := 0.92 + 0.16 * (0.5 + 0.5 * sin(elapsed * 1.8 + 0.7))
	for window in [Rect2(0.0, 260.0, 130.0, 139.0), Rect2(226.0, 273.0, 224.0, 130.0)]:
		var center: Vector2 = window.get_center()
		draw_circle(center, 62.0, Color(1.0, 0.52, 0.16, 0.075 * pulse))
		draw_rect(window, Color(1.0, 0.66, 0.29, 0.095 * pulse), true)

func _draw_open_neon() -> void:
	# Slightly restrained overall brightness, with more frequent irregular
	# electrical flutter instead of the previous rare long-interval dip.
	var wave := 0.5 + 0.5 * sin(elapsed * 3.4 + 0.4)
	var flutter := 0.5 + 0.5 * sin(elapsed * 11.8 + sin(elapsed * 4.7) * 1.6)
	var pulse := 0.68 + 0.19 * wave + 0.09 * flutter
	var flicker_cycle := fposmod(elapsed, 2.35)
	if flicker_cycle < 0.075 or (flicker_cycle > 0.34 and flicker_cycle < 0.39) or (flicker_cycle > 1.42 and flicker_cycle < 1.47):
		pulse *= 0.52
	var center := Vector2(267.0, 328.0)
	var bounds := Rect2(234.0, 310.0, 66.0, 35.0)
	draw_circle(center, 105.0, Color(0.43, 0.08, 1.0, 0.12 * pulse))
	draw_circle(center, 76.0, Color(0.54, 0.12, 1.0, 0.17 * pulse))
	draw_circle(center, 49.0, Color(0.68, 0.22, 1.0, 0.21 * pulse))
	draw_circle(center, 27.0, Color(0.82, 0.42, 1.0, 0.17 * pulse))
	draw_rect(bounds.grow(7.0), Color(0.48, 0.10, 1.0, 0.13 * pulse), true)
	draw_rect(bounds.grow(2.0), Color(0.72, 0.38, 1.0, 0.20 * pulse), false, 3.0)

func _draw_headlights() -> void:
	var pulse := 0.88 + 0.42 * (0.5 + 0.5 * sin(elapsed * 4.0))
	_draw_headlight_lens(Vector2(1275.0, 386.0), pulse, 1.0)
	_draw_headlight_lens(Vector2(1428.0, 375.0), pulse, 0.72)
	draw_colored_polygon(PackedVector2Array([
		Vector2(1268.0, 388.0), Vector2(1536.0, 415.0),
		Vector2(1536.0, 520.0), Vector2(1268.0, 407.0)
	]), Color(1.0, 0.76, 0.40, 0.13 * pulse))
	draw_colored_polygon(PackedVector2Array([
		Vector2(1408.0, 379.0), Vector2(1536.0, 410.0),
		Vector2(1536.0, 486.0), Vector2(1408.0, 396.0)
	]), Color(1.0, 0.83, 0.54, 0.095 * pulse))
	draw_circle(Vector2(1450.0, 520.0), 105.0, Color(1.0, 0.70, 0.34, 0.11 * pulse))
	draw_circle(Vector2(1450.0, 520.0), 62.0, Color(1.0, 0.80, 0.48, 0.13 * pulse))

func _draw_headlight_lens(center: Vector2, pulse: float, strength: float) -> void:
	draw_circle(center, 58.0, Color(1.0, 0.62, 0.20, 0.14 * pulse * strength))
	draw_circle(center, 40.0, Color(1.0, 0.72, 0.34, 0.20 * pulse * strength))
	draw_circle(center, 25.0, Color(1.0, 0.82, 0.52, 0.28 * pulse * strength))
	draw_circle(center, 13.0, Color(1.0, 0.92, 0.72, 0.34 * pulse * strength))
	draw_circle(center, 6.0, Color(1.0, 0.98, 0.88, 0.42 * pulse * strength))

func _draw_wheel_motion() -> void:
	# Measured metal hubcap centres; elliptical dimensions follow perspective.
	_draw_spinning_wheel(Vector2(634.0, 500.0), 25.0, 40.0, 1.0)
	_draw_spinning_wheel(Vector2(1121.0, 531.0), 37.0, 51.0, 1.08)

func _draw_spinning_wheel(center: Vector2, radius_x: float, radius_y: float, speed: float) -> void:
	var spin := elapsed * 18.0 * speed
	for spoke in range(6):
		var angle := spin + float(spoke) * TAU / 6.0
		var inner := center + Vector2(cos(angle) * radius_x * 0.20, sin(angle) * radius_y * 0.20)
		var outer := center + Vector2(cos(angle) * radius_x * 0.79, sin(angle) * radius_y * 0.79)
		draw_line(inner, outer, Color(0.94, 0.95, 0.91, 0.58), 2.5, true)
	var arc_a := PackedVector2Array()
	var arc_b := PackedVector2Array()
	for point in range(25):
		var a := spin * 0.08 + float(point) / 24.0 * 1.7
		arc_a.append(center + Vector2(cos(a) * radius_x * 0.91, sin(a) * radius_y * 0.91))
		var b := -spin * 0.12 + float(point) / 24.0 * 1.25
		arc_b.append(center + Vector2(cos(b) * radius_x * 0.65, sin(b) * radius_y * 0.65))
	draw_polyline(arc_a, Color(0.98, 0.98, 0.94, 0.62), 2.6, true)
	draw_polyline(arc_b, Color(0.75, 0.79, 0.78, 0.42), 2.0, true)

func _draw_tire_smoke() -> void:
	# Enlarged bright rear burnout plume plus a smaller front-wheel plume.
	for index in range(30):
		var phase := fposmod(elapsed * 0.42 + float(index) / 30.0, 1.0)
		var puff := Vector2(
			635.0 - phase * 248.0 + sin(elapsed * 1.8 + float(index) * 0.71) * 16.0,
			548.0 - phase * 104.0 + sin(elapsed * 1.35 + float(index)) * 11.0
		)
		_draw_smoke_cloud(puff, 17.0 + phase * 35.0, 13.0 + phase * 28.0, (1.0 - phase) * 0.72)
	for index in range(18):
		var phase := fposmod(elapsed * 0.50 + float(index) / 18.0, 1.0)
		var puff := Vector2(
			1120.0 - phase * 108.0 + sin(elapsed * 1.6 + float(index)) * 9.0,
			588.0 - phase * 48.0 + sin(elapsed * 1.25 + float(index) * 0.8) * 7.0
		)
		_draw_smoke_cloud(puff, 12.0 + phase * 24.0, 10.0 + phase * 20.0, (1.0 - phase) * 0.54)

func _draw_smoke_cloud(center: Vector2, radius_x: float, radius_y: float, alpha: float) -> void:
	draw_colored_polygon(_ellipse_points(center, radius_x, radius_y, 20), Color(0.76, 0.78, 0.78, alpha * 0.62))
	draw_colored_polygon(_ellipse_points(center + Vector2(-radius_x * 0.22, -radius_y * 0.16), radius_x * 0.70, radius_y * 0.70, 16), Color(0.90, 0.91, 0.90, alpha * 0.68))
	draw_colored_polygon(_ellipse_points(center + Vector2(radius_x * 0.24, radius_y * 0.12), radius_x * 0.42, radius_y * 0.42, 14), Color(0.98, 0.98, 0.95, alpha * 0.54))

func _ellipse_points(center: Vector2, radius_x: float, radius_y: float, segments: int) -> PackedVector2Array:
	var points := PackedVector2Array()
	for index in range(segments):
		var angle := TAU * float(index) / float(segments)
		points.append(center + Vector2(cos(angle) * radius_x, sin(angle) * radius_y))
	return points
