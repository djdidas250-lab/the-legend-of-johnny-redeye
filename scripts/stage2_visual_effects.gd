extends Node2D
class_name Stage2VisualEffects

# Lightweight, reusable Stage 2-only lighting and atmosphere. All textures,
# shaders, lights and particle emitters are created during the briefing preload.
const ROAD_SHEEN_SHADER := """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
    vec2 uv = UV;
    float t = TIME * 0.012;
    float streak_a = sin(uv.x * 42.0 + t + sin(uv.y * 8.0) * 0.7);
    float streak_b = sin(uv.x * 71.0 - t * 0.7 + uv.y * 5.0);
    float bands = smoothstep(0.56, 0.94, streak_a * 0.55 + streak_b * 0.25 + 0.20);
    float road_mask = smoothstep(0.12, 0.34, uv.y) * (1.0 - smoothstep(0.72, 1.0, uv.y));
    float alpha = bands * road_mask * 0.095;
    COLOR = vec4(vec3(0.34, 0.43, 0.62), alpha);
}
"""
const HEADLIGHT_SHADER := """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
    vec2 uv = UV;
    float forward = 1.0 - smoothstep(0.0, 0.95, uv.x);
    float half_width = mix(0.055, 0.46, uv.x);
    float lateral = 1.0 - smoothstep(half_width * 0.30, half_width, abs(uv.y - 0.5));
    float falloff = 1.0 - smoothstep(0.58, 1.0, uv.x);
    float alpha = forward * lateral * falloff * 0.22;
    COLOR = vec4(vec3(0.72, 0.78, 0.92), alpha);
}
"""

var _world_width := 960.0
var _viewport_width := 960.0
var _viewport_height := 540.0
var _elapsed := 0.0
var _police_red_light: PointLight2D
var _police_blue_light: PointLight2D
var _truck_red_light: PointLight2D
var _truck_blue_light: PointLight2D
var _wreck_red_light: PointLight2D
var _wreck_blue_light: PointLight2D
var _police_red_pool: Sprite2D
var _police_blue_pool: Sprite2D
var _truck_red_pool: Sprite2D
var _truck_blue_pool: Sprite2D
var _wreck_red_pool: Sprite2D
var _wreck_blue_pool: Sprite2D
var _headlight_beams: Array[Sprite2D] = []
var _police_headlight_beams: Array[Sprite2D] = []
var _wreck_smoke: Array[CPUParticles2D] = []
var _soft_texture: Texture2D

func configure(world_width: float, viewport_height: float = 540.0, viewport_width: float = 960.0) -> void:
    _world_width = maxf(world_width, 1.0)
    _viewport_width = maxf(viewport_width, 1.0)
    _viewport_height = maxf(viewport_height, 1.0)
    # This controller lives in the fixed-screen Stage 2 truck CanvasLayer.
    # Its overlays must use viewport coordinates, never panorama-world width.
    z_index = 0
    _soft_texture = _make_soft_texture(128)
    _build_road_sheen()
    _build_emergency_lighting()
    _build_headlight_beam()
    _build_police_headlight_beams()
    _build_wreck_smoke_pool()

func _make_white_texture() -> Texture2D:
    var image := Image.create(2, 2, false, Image.FORMAT_RGBA8)
    image.fill(Color.WHITE)
    return ImageTexture.create_from_image(image)

func _make_soft_texture(size: int) -> Texture2D:
    var image := Image.create(size, size, false, Image.FORMAT_RGBA8)
    var center := Vector2((size - 1) * 0.5, (size - 1) * 0.5)
    for y in range(size):
        for x in range(size):
            var radius := Vector2(float(x), float(y)).distance_to(center) / (float(size) * 0.5)
            var alpha := pow(1.0 - smoothstep(0.02, 1.0, radius), 2.0)
            image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
    return ImageTexture.create_from_image(image)

func _build_road_sheen() -> void:
    var sheen := Sprite2D.new()
    sheen.name = "Stage2SubtleRoadReflections"
    sheen.texture = _make_white_texture()
    sheen.centered = true
    sheen.position = Vector2(_viewport_width * 0.5, _viewport_height * 0.86)
    sheen.scale = Vector2((_viewport_width + 300.0) * 0.5, _viewport_height * 0.18)
    sheen.z_as_relative = false
    var shader := Shader.new()
    shader.code = ROAD_SHEEN_SHADER
    var material := ShaderMaterial.new()
    material.shader = shader
    sheen.material = material
    sheen.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    sheen.z_index = -990
    add_child(sheen)

func _make_light(color: Color, energy: float, scale: float) -> PointLight2D:
    var light := PointLight2D.new()
    light.texture = _soft_texture
    light.color = color
    light.energy = energy
    light.texture_scale = scale
    light.range_item_cull_mask = 1
    light.shadow_item_cull_mask = 0
    light.shadow_enabled = false
    light.z_as_relative = false
    light.z_index = -930
    light.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    add_child(light)
    return light

func _make_pool(name: String, color: Color, scale: Vector2) -> Sprite2D:
    var pool := Sprite2D.new()
    pool.name = name
    pool.texture = _soft_texture
    pool.centered = true
    pool.scale = scale
    pool.modulate = color
    var blend := CanvasItemMaterial.new()
    blend.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
    pool.material = blend
    pool.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    pool.z_as_relative = false
    pool.z_index = -940
    add_child(pool)
    return pool

func _build_emergency_lighting() -> void:
    _police_red_light = _make_light(Color(1.0, 0.035, 0.025), 0.0, 3.6)
    _police_blue_light = _make_light(Color(0.035, 0.22, 1.0), 0.0, 3.6)
    _truck_red_light = _make_light(Color(1.0, 0.035, 0.025), 0.0, 2.6)
    _truck_blue_light = _make_light(Color(0.035, 0.22, 1.0), 0.0, 2.6)
    _wreck_red_light = _make_light(Color(1.0, 0.035, 0.025), 0.0, 2.8)
    _wreck_blue_light = _make_light(Color(0.035, 0.22, 1.0), 0.0, 2.8)
    _police_red_pool = _make_pool("Stage2PoliceRedRoadSpill", Color(1.0, 0.035, 0.025, 0.0), Vector2(3.6, 1.0))
    _police_blue_pool = _make_pool("Stage2PoliceBlueRoadSpill", Color(0.035, 0.22, 1.0, 0.0), Vector2(3.6, 1.0))
    _truck_red_pool = _make_pool("Stage2TruckRedReflection", Color(1.0, 0.035, 0.025, 0.0), Vector2(2.2, 0.7))
    _truck_blue_pool = _make_pool("Stage2TruckBlueReflection", Color(0.035, 0.22, 1.0, 0.0), Vector2(2.2, 0.7))
    _wreck_red_pool = _make_pool("Stage2WreckRedResidualGlow", Color(1.0, 0.035, 0.025, 0.0), Vector2(2.7, 0.8))
    _wreck_blue_pool = _make_pool("Stage2WreckBlueResidualGlow", Color(0.035, 0.22, 1.0, 0.0), Vector2(2.7, 0.8))

func _build_headlight_beam() -> void:
    var shader := Shader.new()
    shader.code = HEADLIGHT_SHADER
    var material := ShaderMaterial.new()
    material.shader = shader
    for i in range(2):
        var beam := Sprite2D.new()
        beam.name = "Stage2TruckHeadlightBeam_%d" % i
        beam.texture = _make_white_texture()
        beam.centered = true
        beam.scale = Vector2(230.0, 54.0)
        beam.z_as_relative = false
        beam.z_index = -985
        beam.material = material
        beam.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        add_child(beam)
        _headlight_beams.append(beam)

func _build_police_headlight_beams() -> void:
    # The cruiser is roughly half the truck's rendered width, so its two
    # forward beams use a shorter throw while sharing the same soft beam shader.
    var shader := Shader.new()
    shader.code = HEADLIGHT_SHADER
    var material := ShaderMaterial.new()
    material.shader = shader
    for i in range(2):
        var beam := Sprite2D.new()
        beam.name = "Stage2PoliceHeadlightBeam_%d" % i
        beam.texture = _make_white_texture()
        beam.centered = true
        beam.scale = Vector2(110.0, 32.0)
        beam.z_as_relative = false
        beam.z_index = -985
        beam.material = material
        beam.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        add_child(beam)
        _police_headlight_beams.append(beam)

func _build_wreck_smoke_pool() -> void:
    var ramp := Gradient.new()
    ramp.set_color(0, Color(0.15, 0.18, 0.24, 0.38))
    ramp.add_point(0.42, Color(0.23, 0.27, 0.35, 0.25))
    ramp.set_color(ramp.get_point_count() - 1, Color(0.34, 0.37, 0.43, 0.0))
    for i in range(2):
        var smoke := CPUParticles2D.new()
        smoke.name = "Stage2WreckSmokePool_%d" % i
        smoke.amount = 20
        smoke.lifetime = 3.8
        smoke.preprocess = 1.8
        smoke.emitting = false
        smoke.local_coords = false
        smoke.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
        smoke.emission_rect_extents = Vector2(28.0, 8.0)
        smoke.direction = Vector2(-0.12, -1.0)
        smoke.spread = 18.0
        smoke.gravity = Vector2(0.0, -12.0)
        smoke.initial_velocity_min = 7.0
        smoke.initial_velocity_max = 18.0
        smoke.scale_amount_min = 0.35
        smoke.scale_amount_max = 0.90
        smoke.color = Color(0.24, 0.28, 0.36, 0.34)
        smoke.color_ramp = ramp
        smoke.z_as_relative = false
        smoke.texture = _soft_texture
        smoke.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        smoke.z_index = -970
        add_child(smoke)
        _wreck_smoke.append(smoke)

func prewarm_rendering() -> void:
    # Compile the small effect shaders and upload generated textures beneath the
    # briefing/cinematic layers. The nearly transparent probes are removed as
    # soon as the renderer has completed one frame.
    var warm_layer := CanvasLayer.new()
    warm_layer.name = "Stage2VisualEffectsWarmup"
    warm_layer.layer = 39
    get_tree().root.add_child(warm_layer)
    var probes: Array[Dictionary] = [
        {"texture": _make_white_texture(), "material": (_get_child_material("Stage2SubtleRoadReflections"))},
        {"texture": _make_white_texture(), "material": (_get_child_material("Stage2TruckHeadlightBeam_0"))},
        {"texture": _soft_texture, "material": null}
    ]
    var center := get_viewport_rect().size * 0.5
    for i in range(probes.size()):
        var probe := Sprite2D.new()
        probe.texture = probes[i]["texture"] as Texture2D
        probe.material = probes[i]["material"] as Material
        probe.position = center + Vector2(float(i) * 2.0, 0.0)
        probe.scale = Vector2.ONE
        probe.modulate = Color(1.0, 1.0, 1.0, 0.001)
        warm_layer.add_child(probe)
    # The headless CI renderer does not emit frame_post_draw reliably.
    # Yield a process frame there so the gameplay smoke test cannot stall;
    # on-device builds still wait for the actual rendered frame before cleanup.
    if DisplayServer.get_name() == "headless":
        await get_tree().process_frame
    else:
        await RenderingServer.frame_post_draw
    warm_layer.queue_free()
    await get_tree().process_frame

func _get_child_material(node_name: String) -> Material:
    var target := get_node_or_null(node_name) as CanvasItem
    return target.material if target != null else null

func update_scene_state(police_position: Vector2, police_active: bool, police_headlight_positions: Array[Vector2], wreck_positions: Array[Vector2], truck_position: Vector2, truck_active: bool, truck_headlight_positions: Array[Vector2], delta: float) -> void:
    _elapsed += maxf(delta, 0.0)
    var red_pulse := pow(maxf(0.0, sin(_elapsed * 17.0)), 1.35)
    var blue_pulse := pow(maxf(0.0, sin(_elapsed * 17.0 + PI * 0.82)), 1.35)
    var police_red_energy := red_pulse * (1.25 if police_active else 0.0)
    var police_blue_energy := blue_pulse * (1.35 if police_active else 0.0)
    _police_red_light.energy = police_red_energy
    _police_blue_light.energy = police_blue_energy
    _police_red_light.position = police_position + Vector2(-14.0, -18.0)
    _police_blue_light.position = police_position + Vector2(14.0, -18.0)
    _police_red_pool.position = police_position + Vector2(0.0, 34.0)
    _police_blue_pool.position = police_position + Vector2(0.0, 34.0)
    _police_red_pool.modulate.a = red_pulse * (0.22 if police_active else 0.0)
    _police_blue_pool.modulate.a = blue_pulse * (0.24 if police_active else 0.0)
    # Both measured cruiser front lamps get independent beams, hidden with the encounter.
    for i in range(_police_headlight_beams.size()):
        var police_beam := _police_headlight_beams[i]
        police_beam.position = police_headlight_positions[i] + Vector2(110.0, 0.0)
        police_beam.visible = police_active
    var distance := police_position.distance_to(truck_position) if police_active and truck_active else INF
    var proximity := clampf(1.0 - distance / 520.0, 0.0, 1.0)
    _truck_red_light.position = truck_position + Vector2(90.0, -10.0)
    _truck_blue_light.position = truck_position + Vector2(110.0, -4.0)
    _truck_red_light.energy = red_pulse * proximity * 0.62
    _truck_blue_light.energy = blue_pulse * proximity * 0.68
    _truck_red_pool.position = truck_position + Vector2(110.0, 2.0)
    _truck_blue_pool.position = truck_position + Vector2(120.0, 4.0)
    _truck_red_pool.modulate.a = red_pulse * proximity * 0.15
    _truck_blue_pool.modulate.a = blue_pulse * proximity * 0.17
    var has_wreck := not wreck_positions.is_empty()
    var wreck_position := wreck_positions[0] if has_wreck else Vector2.ZERO
    var wreck_red_pulse := pow(maxf(0.0, sin(_elapsed * 8.5)), 1.15)
    var wreck_blue_pulse := pow(maxf(0.0, sin(_elapsed * 8.5 + PI * 0.78)), 1.15)
    _wreck_red_light.position = wreck_position + Vector2(-12.0, -8.0)
    _wreck_blue_light.position = wreck_position + Vector2(12.0, -8.0)
    _wreck_red_light.energy = wreck_red_pulse * (0.42 if has_wreck else 0.0)
    _wreck_blue_light.energy = wreck_blue_pulse * (0.48 if has_wreck else 0.0)
    _wreck_red_pool.position = wreck_position + Vector2(0.0, 26.0)
    _wreck_blue_pool.position = wreck_position + Vector2(0.0, 26.0)
    _wreck_red_pool.modulate.a = wreck_red_pulse * (0.16 if has_wreck else 0.0)
    _wreck_blue_pool.modulate.a = wreck_blue_pulse * (0.18 if has_wreck else 0.0)
    # Both measured front lamps get their own beam so steering never leaves one side dark.
    for i in range(_headlight_beams.size()):
        var beam := _headlight_beams[i]
        beam.position = truck_headlight_positions[i] + Vector2(230.0, 0.0)
        beam.visible = truck_active
    for i in range(_wreck_smoke.size()):
        var smoke := _wreck_smoke[i]
        var smoke_has_wreck := i < wreck_positions.size()
        smoke.emitting = smoke_has_wreck
        if smoke_has_wreck:
            smoke.position = wreck_positions[i] + Vector2(0.0, -24.0)
            smoke.z_index = roundi(wreck_positions[i].y + 10.0)
