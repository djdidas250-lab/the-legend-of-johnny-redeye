extends Node2D
var health := 20
var maximum_health := 20
var phase := 1
var davy_hud_style := false
var boss_name := "DAVY JONES"

func _ready() -> void:
	set_process(true)
	_update_hud_position()

func _process(_delta: float) -> void:
	_update_hud_position()

func _update_hud_position() -> void:
	var viewport_size := get_viewport_rect().size
	position = Vector2(viewport_size.x * 0.5, 62.0)

func _draw() -> void:
	if davy_hud_style:
		# Wide, screen-centred Davy Jones HUD: charcoal casing, blood-red fill,
		# and a restrained red glow. The label uses the exact same text bounds.
		var width := 320.0
		var height := 18.0
		var left := -width * 0.5
		draw_string(ThemeDB.fallback_font, Vector2(left, -12.0), boss_name, HORIZONTAL_ALIGNMENT_CENTER, width, 18, Color("#fff1e6"))
		draw_rect(Rect2(left - 5.0, -5.0, width + 10.0, height + 10.0), Color(0.48, 0.015, 0.055, 0.16))
		draw_rect(Rect2(left - 2.0, -2.0, width + 4.0, height + 4.0), Color("#17191e"))
		draw_rect(Rect2(left, 0.0, width, height), Color("#34343b"))
		var ratio := clampf(float(health) / float(maximum_health), 0.0, 1.0)
		draw_rect(Rect2(left, 0.0, width * ratio, height), Color("#c51f3a"))
		draw_rect(Rect2(left - 2.0, -2.0, width + 4.0, height + 4.0), Color("#55515a"), false, 2.0)
	else:
		# Preserve the original Matt-ijuana meter appearance.
		var width := 88.0
		var height := 9.0
		draw_rect(Rect2(-width * 0.5 - 1.0, -1.0, width + 2.0, height + 2.0), Color("#142332"))
		draw_rect(Rect2(-width * 0.5, 0.0, width, height), Color("#4b2529"))
		var ratio := clampf(float(health) / float(maximum_health), 0.0, 1.0)
		var fill := Color("#c94848") if phase == 1 else Color("#b65acb")
		draw_rect(Rect2(-width * 0.5, 0.0, width * ratio, height), fill)
		draw_rect(Rect2(-width * 0.5 - 1.0, -1.0, width + 2.0, height + 2.0), Color("#d5b36d"), false, 1.0)

func update_health(value: int, current_phase: int, maximum_value: int = 20) -> void:
	maximum_health = maxi(1, maximum_value)
	health = clampi(value, 0, maximum_health)
	phase = current_phase
	queue_redraw()
