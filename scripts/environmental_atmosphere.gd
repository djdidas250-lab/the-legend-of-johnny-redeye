extends Node2D
class_name EnvironmentalAtmosphere

# All atmosphere lives between the panorama and the actors. The parent game
# canvas alone receives the 2D lights; player/enemy/boss canvases keep mask 1.
const BACKGROUND_LIGHT_MASK := 2
const BACKGROUND_NIGHT_GRADE_SHADER := """
shader_type canvas_item;
uniform float grade_strength : hint_range(0.0, 1.0) = 0.30;

float luma(vec3 color) {
    return dot(color, vec3(0.2126, 0.7152, 0.0722));
}

void fragment() {
    vec4 texel = texture(TEXTURE, UV);
    vec3 source = texel.rgb;
    float brightness = luma(source);

    // Separate the open sky, vegetation, built surfaces and road before
    // grading. This retains source-art detail instead of applying one tint.
    float sky_region = 1.0 - smoothstep(0.30, 0.56, UV.y);
    float green_signal = clamp((source.g - max(source.r, source.b)) * 3.4, 0.0, 1.0);
    float foliage_region = green_signal * smoothstep(0.12, 0.31, UV.y);
    float blue_sky = clamp((source.b - source.r) * 2.8, 0.0, 1.0);

    vec3 night_sky = mix(
        vec3(0.026, 0.034, 0.072),
        source * vec3(0.14, 0.20, 0.37),
        smoothstep(0.14, 0.72, brightness)
    );
    night_sky = mix(night_sky, vec3(0.075, 0.090, 0.145), blue_sky * 0.24);

    vec3 cool_surface = source * vec3(0.24, 0.31, 0.44);
    cool_surface = mix(
        cool_surface,
        source * vec3(0.37, 0.44, 0.57),
        smoothstep(0.36, 0.86, brightness) * 0.30
    );
    vec3 night_foliage = source * vec3(0.16, 0.28, 0.30);
    vec3 night_ground = mix(cool_surface, night_foliage, foliage_region * 0.66);

    // A narrow horizon haze gives distant houses and tree lines separation.
    float horizon_haze = exp(-pow((UV.y - 0.535) * 13.0, 2.0)) * 0.17;
    night_ground = mix(night_ground, vec3(0.060, 0.074, 0.112), horizon_haze);

    // The sky is authored artwork and must remain pixel-for-pixel unchanged.
    // Grade only the street, buildings and foliage below the sky boundary.
    vec3 graded = mix(night_ground, source, sky_region);

    // Retain small warm details in windows and practical lights below the sky.
    float warm_detail = smoothstep(0.10, 0.30, source.r - source.b)
        * smoothstep(0.28, 0.68, brightness) * (1.0 - sky_region);
    graded = mix(graded, source * vec3(0.78, 0.54, 0.34), warm_detail * 0.34);

    // Preserve bright painted details on buildings and the roadway only.
    float highlight_detail = smoothstep(0.78, 0.98, brightness) * (1.0 - sky_region);
    graded = mix(graded, source * vec3(0.68, 0.73, 0.84), highlight_detail * 0.20);

    // Blend a restrained portion of the night grade over the original art.
    // Sky pixels remain exactly as supplied; only street/building/foliage regions shift.
    graded = mix(source, graded, clamp(grade_strength, 0.0, 1.0));
    COLOR = vec4(max(graded, vec3(0.0)), texel.a);
}
"""

const FOG_SHADER := """
shader_type canvas_item;
render_mode unshaded, blend_mix;

uniform float drift_speed = 0.010;
uniform float opacity = 0.30;
uniform float scale_x = 1.0;
uniform float scale_y = 1.0;
uniform float vertical_offset = 0.0;
uniform vec3 fog_tint : source_color = vec3(0.48, 0.54, 0.64);

void fragment() {
    vec2 uv = UV;
    float t = TIME * drift_speed;
    float x = uv.x * scale_x;

    // Long, overlapping low-frequency waves create continuous mist banks
    // that travel laterally across the playable street.
    float wave_a = sin(x * 3.2 + t * 1.00 + sin(uv.y * 2.4 - t * 0.19) * 0.82);
    float wave_b = sin(x * 5.0 - t * 0.62 + sin(uv.y * 1.7 + t * 0.14) * 0.68);
    float wave_c = cos(x * 1.75 + t * 0.38 + sin(uv.y * 3.1 - t * 0.11) * 0.52);
    float cloud_form = wave_a * 0.46 + wave_b * 0.25 + wave_c * 0.29;
    float cloud_density = 0.56 + cloud_form * 0.38;

    // UV.y increases toward the bottom of the sprite. Keep the fog body
    // concentrated across the lower road plane where Johnny walks.
    float upper_boundary = 0.70 + vertical_offset
        + sin(uv.x * 2.2 + t * 0.31) * 0.045
        + sin(uv.x * 4.1 - t * 0.21) * 0.020;
    float ground_edge = smoothstep(0.27 + vertical_offset, 0.46 + vertical_offset, uv.y);
    float top_edge = 1.0 - smoothstep(upper_boundary, upper_boundary + 0.22, uv.y);
    float body = ground_edge * top_edge;

    // A visible soft base with slow density changes reads as rolling mist,
    // not separate circular smoke puffs.
    float density = mix(0.52, 1.0, smoothstep(0.20, 0.86, cloud_density));
    float alpha = body * density * opacity * 1.20;
    COLOR = vec4(fog_tint, clamp(alpha, 0.0, 0.34));
}
"""

static func create_background_grade_material(grade_strength: float = 0.30) -> ShaderMaterial:
    var shader := Shader.new()
    shader.code = BACKGROUND_NIGHT_GRADE_SHADER
    var grade := ShaderMaterial.new()
    grade.shader = shader
    grade.set_shader_parameter("grade_strength", clampf(grade_strength, 0.0, 1.0))
    return grade


static func create_cutscene_atmosphere_material(sword_glow: bool = false, grade_strength: float = 1.0, truck_headlights_glow: bool = false) -> ShaderMaterial:
    # Apply the same cool night grade and low drifting mist to transition artwork.
    # The material is attached only to the full-screen background TextureRect;
    # briefing panels and all gameplay actors remain unaffected.
    var shader := Shader.new()
    shader.code = """
shader_type canvas_item;
render_mode unshaded;
uniform bool sword_glow_enabled = false;
uniform float grade_strength = 1.0;
uniform bool truck_headlights_glow_enabled = false;
float luma(vec3 c) {
    return dot(c, vec3(0.2126, 0.7152, 0.0722));
}
void fragment() {
    vec4 texel = texture(TEXTURE, UV);
    vec3 source = texel.rgb;
    float brightness = luma(source);
    float sky = 1.0 - smoothstep(0.30, 0.56, UV.y);
    float green_signal = clamp((source.g - max(source.r, source.b)) * 3.4, 0.0, 1.0);
    float foliage = green_signal * smoothstep(0.12, 0.31, UV.y);
    // Preserve the supplied sky artwork; atmosphere is confined below it.
    vec3 cool_surface = source * vec3(0.24, 0.31, 0.44);
    vec3 night_ground = mix(cool_surface, source * vec3(0.16, 0.28, 0.30), foliage * 0.66);
    float horizon = exp(-pow((UV.y - 0.535) * 13.0, 2.0)) * 0.17;
    night_ground = mix(night_ground, vec3(0.060, 0.074, 0.112), horizon);
    vec3 graded = mix(night_ground, source, sky);
    float warm = smoothstep(0.10, 0.30, source.r - source.b) * smoothstep(0.28, 0.68, brightness) * (1.0 - sky);
    graded = mix(graded, source * vec3(0.78, 0.54, 0.34), warm * 0.34);
    float t = TIME * 0.010;
    float wave_a = sin(UV.x * 9.0 + t + sin(UV.y * 2.4 - t * 0.19) * 0.82);
    float wave_b = sin(UV.x * 14.0 - t * 0.62 + sin(UV.y * 1.7 + t * 0.14) * 0.68);
    float cloud = 0.56 + (wave_a * 0.62 + wave_b * 0.38) * 0.22;
    float center = 0.70 + sin(UV.x * 2.2 + t * 0.31) * 0.035;
    float ground_edge = smoothstep(0.47, 0.59, UV.y);
    float top_edge = 1.0 - smoothstep(center, center + 0.25, UV.y);
    float fog_alpha = ground_edge * top_edge * mix(0.035, 0.12, smoothstep(0.2, 0.86, cloud));
    if (sword_glow_enabled) {
        // Keep the burning carnival's original reds and firelight prominent;
        // the transition grade remains unchanged for every other cutscene.
        graded = mix(graded, source, 0.62);
        fog_alpha *= 0.55;
    }
    graded = mix(graded, vec3(0.39, 0.45, 0.56), fog_alpha);
    // Later-stage briefings can retain their mist while using a gentler night grade.
    graded = mix(source, graded, clamp(grade_strength, 0.0, 1.0));

    // The sword's fiery blade runs diagonally from the protagonist's hands
    // toward the upper-right corner of the supplied 1584x672 artwork.
    // Add only a soft, pulsing amber halo around that existing blade; the
    // source pixels remain intact and the effect is disabled on other scenes.
    if (sword_glow_enabled) {
        float source_aspect = 2.3571429;
        vec2 sword_point = vec2(UV.x * source_aspect, UV.y);
        vec2 blade_start = vec2(0.570 * source_aspect, 0.535);
        vec2 blade_end = vec2(0.738 * source_aspect, 0.025);
        vec2 blade_axis = blade_end - blade_start;
        float blade_t = clamp(dot(sword_point - blade_start, blade_axis) / dot(blade_axis, blade_axis), 0.0, 1.0);
        float blade_distance = length(sword_point - (blade_start + blade_axis * blade_t));
        float halo = 1.0 - smoothstep(0.010, 0.105, blade_distance);
        float flame_detail = smoothstep(0.10, 0.30, source.r - source.b) * smoothstep(0.20, 0.62, brightness);
        float pulse = 0.80 + 0.20 * sin(TIME * 2.4);
        graded += vec3(1.0, 0.40, 0.075) * halo * pulse * 0.34;
        graded = mix(graded, max(graded, source * vec3(1.22, 1.08, 0.88)), halo * flame_detail * 0.22);
    }
    if (truck_headlights_glow_enabled) {
        // Coordinates are measured from the supplied 1584x672 source artwork.
        // Each elliptical glow is centered on one of the two truck headlamp lenses.
        float source_aspect = 2.3571429;
        vec2 artwork_point = vec2(UV.x * source_aspect, UV.y);
        vec2 left_lamp_center = vec2(0.552 * source_aspect, 0.610);
        vec2 right_lamp_center = vec2(0.709 * source_aspect, 0.584);
        float left_distance = length(vec2(
            (artwork_point.x - left_lamp_center.x) / (0.016 * source_aspect),
            (artwork_point.y - left_lamp_center.y) / 0.030
        ));
        float right_distance = length(vec2(
            (artwork_point.x - right_lamp_center.x) / (0.014 * source_aspect),
            (artwork_point.y - right_lamp_center.y) / 0.027
        ));
        float left_halo = 1.0 - smoothstep(1.0, 4.0, left_distance);
        float right_halo = 1.0 - smoothstep(1.0, 4.0, right_distance);
        float left_lens = 1.0 - smoothstep(0.72, 1.12, left_distance);
        float right_lens = 1.0 - smoothstep(0.72, 1.12, right_distance);
        float pulse = 0.60 + 0.40 * sin(TIME * 2.35);
        float glow = max(left_halo, right_halo);
        float lens = max(left_lens, right_lens);
        graded += vec3(1.0, 0.66, 0.30) * glow * pulse * 0.30;
        graded = mix(graded, max(graded, vec3(1.0, 0.94, 0.78)), lens * pulse * 0.24);
    }
    COLOR = vec4(graded, texel.a);
}
"""
    var material := ShaderMaterial.new()
    material.shader = shader
    material.set_shader_parameter("sword_glow_enabled", sword_glow)
    material.set_shader_parameter("grade_strength", grade_strength)
    material.set_shader_parameter("truck_headlights_glow_enabled", truck_headlights_glow)
    return material

var _world_width := 960.0
var _viewport_width := 960.0
var _viewport_height := 540.0
var _street_name := ""
var _park_mode := false
var _stage2_road_mode := false
var _leaves: CPUParticles2D
var _lights: Array[PointLight2D] = []
var _elapsed := 0.0

func configure(world_width: float, street_name: String = "", stage2_road_mode: bool = false, viewport_width: float = 960.0, viewport_height: float = 540.0) -> void:
    _world_width = maxf(world_width, 1.0 if stage2_road_mode else 960.0)
    _viewport_width = maxf(viewport_width, 1.0)
    _viewport_height = maxf(viewport_height, 1.0)
    _street_name = street_name.to_upper()
    _park_mode = _street_name.contains("WOODLAWN")
    _stage2_road_mode = stage2_road_mode
    z_index = 200
    _build_streetlight_glows()
    _build_fire_glows()
    _build_amber_fire_glows()
    if _stage2_road_mode:
        _build_stage2_horizon_details()
    # Stage Two uses its own irregular road-mist controller. The old broad
    # full-width Stage One banks caused a flat pale strip on the driving road.
    if not _stage2_road_mode:
        _build_drifting_fog()
    _build_floating_embers()
    _build_falling_leaves()

func _build_stage2_horizon_details() -> void:
    # Place the moon inside the first visible camera frame; panorama-width
    # fractions can put it far beyond the opening view on long road textures.
    var moon_size := 192
    var moon_image := Image.create(moon_size, moon_size, false, Image.FORMAT_RGBA8)
    var moon_center := Vector2((moon_size - 1) * 0.5, (moon_size - 1) * 0.5)
    for y in range(moon_size):
        for x in range(moon_size):
            var radius := Vector2(float(x), float(y)).distance_to(moon_center) / (float(moon_size) * 0.5)
            var disk := 1.0 - smoothstep(0.30, 0.36, radius)
            var halo := (1.0 - smoothstep(0.31, 1.0, radius)) * 0.34
            var mottling := 0.92 + 0.08 * sin(float(x) * 0.11 + sin(float(y) * 0.09) * 2.0)
            var alpha := maxf(disk * 0.78, halo)
            moon_image.set_pixel(x, y, Color(0.70 * mottling, 0.025, 0.055, alpha))
    var moon := Sprite2D.new()
    moon.name = "Stage2BloodMoonAtmosphere"
    moon.texture = ImageTexture.create_from_image(moon_image)
    moon.centered = true
    moon.position = Vector2(_viewport_width * 0.76, _viewport_height * 0.19)
    moon.scale = Vector2(1.38, 1.38)
    moon.z_index = 8
    moon.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    add_child(moon)

    var tree_shape := PackedVector2Array([
        Vector2(-11.0, 0.0), Vector2(-6.0, -28.0), Vector2(-17.0, -21.0),
        Vector2(-7.0, -47.0), Vector2(-18.0, -39.0), Vector2(0.0, -94.0),
        Vector2(18.0, -39.0), Vector2(7.0, -47.0), Vector2(17.0, -21.0),
        Vector2(6.0, -28.0), Vector2(11.0, 0.0)
    ])
    # Repeat the skyline across the panorama, with silhouettes inside the
    # opening viewport rather than clustered beyond the initial camera frame.
    for i in range(8):
        var silhouette := Polygon2D.new()
        silhouette.name = "Stage2RoadsideSilhouette_%02d" % i
        silhouette.polygon = tree_shape
        silhouette.position = Vector2(_world_width * (float(i) + 0.5) / 8.0, _viewport_height * (0.70 + float(i % 2) * 0.018))
        silhouette.scale = Vector2.ONE * (0.92 + float(i % 3) * 0.14)
        silhouette.color = Color(0.006, 0.012, 0.026, 0.84)
        silhouette.z_index = 16
        add_child(silhouette)

func update_stage2_scroll(scroll_offset: float) -> void:
    if not _stage2_road_mode:
        return
    var moon := get_node_or_null("Stage2BloodMoonAtmosphere") as Sprite2D
    if moon != null:
        # The panorama scrolls at full speed; the moon drifts at only 8% of it.
        moon.position.x = _viewport_width * 0.76 + scroll_offset * 0.92


func _streetlight_specs() -> Array[Dictionary]:
    # Coordinates are measured against each supplied 512px-high panorama.
    # Small warm sources sit directly on the visible lamps and festoon bulbs.
    if _street_name.contains("WOODLAWN") and _street_name.contains("PLAYGROUND"):
        return [
            {"x": 0.10, "y": 255.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.22, "y": 248.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.34, "y": 246.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.46, "y": 250.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.58, "y": 252.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.70, "y": 249.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.82, "y": 252.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.94, "y": 255.0, "energy": 0.78, "scale": 2.05}
        ]
    if _street_name.contains("WOODLAWN"):
        return [
            {"x": 0.12, "y": 252.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.27, "y": 248.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.43, "y": 244.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.55, "y": 210.0, "energy": 1.00, "scale": 2.65},
            {"x": 0.68, "y": 250.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.84, "y": 252.0, "energy": 0.78, "scale": 2.05}
        ]
    if _street_name.contains("NEWLEAF"):
        return [
            {"x": 0.08, "y": 250.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.22, "y": 246.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.36, "y": 238.0, "energy": 1.00, "scale": 2.65},
            {"x": 0.50, "y": 242.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.64, "y": 246.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.78, "y": 250.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.92, "y": 252.0, "energy": 0.78, "scale": 2.05}
        ]
    if _street_name.contains("MCRAE"):
        return [
            {"x": 0.16, "y": 244.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.31, "y": 240.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.46, "y": 238.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.61, "y": 242.0, "energy": 0.78, "scale": 2.05},
            {"x": 0.77, "y": 228.0, "energy": 1.00, "scale": 2.65},
            {"x": 0.90, "y": 246.0, "energy": 0.78, "scale": 2.05}
        ]
    # Leaside Drive: the individual warm bulbs strung above the homes.
    return [
        {"x": 0.08, "y": 238.0, "energy": 0.78, "scale": 2.05},
        {"x": 0.21, "y": 232.0, "energy": 0.82, "scale": 2.15},
        {"x": 0.34, "y": 226.0, "energy": 0.86, "scale": 2.25},
        {"x": 0.47, "y": 222.0, "energy": 0.86, "scale": 2.25},
        {"x": 0.60, "y": 224.0, "energy": 0.82, "scale": 2.15},
        {"x": 0.73, "y": 230.0, "energy": 0.82, "scale": 2.15},
        {"x": 0.86, "y": 236.0, "energy": 0.78, "scale": 2.05}
    ]

func _fire_specs() -> Array[Dictionary]:
    # These are deliberately localized to the distant fire line, not the road
    # or foreground. Each glow is a soft light source, not a painted orange disc.
    if _street_name.contains("WOODLAWN") and _street_name.contains("PLAYGROUND"):
        return [
            {"x": 0.34, "y": 170.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.48, "y": 158.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.63, "y": 176.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.80, "y": 180.0, "energy": 0.72, "scale": 3.0}
        ]
    if _street_name.contains("WOODLAWN"):
        return [
            {"x": 0.20, "y": 214.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.39, "y": 208.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.62, "y": 212.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.82, "y": 218.0, "energy": 0.72, "scale": 3.0}
        ]
    if _street_name.contains("NEWLEAF"):
        return [
            {"x": 0.10, "y": 292.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.25, "y": 288.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.42, "y": 286.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.58, "y": 286.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.75, "y": 290.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.91, "y": 294.0, "energy": 0.72, "scale": 3.0}
        ]
    if _street_name.contains("MCRAE"):
        return [
            {"x": 0.20, "y": 292.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.35, "y": 286.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.53, "y": 288.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.68, "y": 292.0, "energy": 0.72, "scale": 3.0},
            {"x": 0.86, "y": 294.0, "energy": 0.72, "scale": 3.0}
        ]
    return [
        {"x": 0.05, "y": 248.0, "energy": 0.72, "scale": 3.0},
        {"x": 0.14, "y": 246.0, "energy": 0.72, "scale": 3.0}
    ]

func _build_drifting_fog() -> void:
    var white_image := Image.create(2, 2, false, Image.FORMAT_RGBA8)
    white_image.fill(Color.WHITE)
    var white_texture := ImageTexture.create_from_image(white_image)
    # All three banks occupy the lower street plane, rather than the distant
    # skyline. Their absolute z values keep them above the panorama but below
    # actors whose depth z-index follows their y-position.
    # Stage Two's wider driving road needs its fog lower; Stage One keeps the
    # original established street-fog positions unchanged.
    var fog_y_positions := [565.0, 585.0, 605.0] if _stage2_road_mode else [455.0, 475.0, 490.0]
    var profiles := [
        {"speed": 0.105, "opacity": 0.30, "width": _world_width + 420.0, "height": 340.0, "y": fog_y_positions[0], "tint": Color(0.43, 0.49, 0.62, 1.0), "z": 212},
        {"speed": 0.155, "opacity": 0.25, "width": _world_width + 420.0, "height": 320.0, "y": fog_y_positions[1], "tint": Color(0.55, 0.57, 0.66, 1.0), "z": 216},
        {"speed": 0.215, "opacity": 0.20, "width": _world_width + 420.0, "height": 300.0, "y": fog_y_positions[2], "tint": Color(0.66, 0.61, 0.61, 1.0), "z": 220}
    ]
    for i in range(profiles.size()):
        var profile: Dictionary = profiles[i]
        var shader := Shader.new()
        shader.code = FOG_SHADER
        var material := ShaderMaterial.new()
        material.shader = shader
        material.set_shader_parameter("drift_speed", float(profile["speed"]))
        material.set_shader_parameter("opacity", float(profile["opacity"]))
        material.set_shader_parameter("fog_tint", profile["tint"])
        var bank := Sprite2D.new()
        bank.name = "DriftingFogDepth_%d" % i
        bank.texture = white_texture
        bank.centered = true
        bank.position = Vector2(_world_width * 0.5, float(profile["y"]))
        # The source is 2x2, so half-size scaling gives the requested pixel bounds.
        bank.scale = Vector2(float(profile["width"]) * 0.5, float(profile["height"]) * 0.5)
        bank.material = material
        bank.light_mask = BACKGROUND_LIGHT_MASK
        bank.z_as_relative = false
        bank.z_index = int(profile["z"])
        bank.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        add_child(bank)

func _make_street_ember_texture(size: int = 32) -> Texture2D:
    var image := Image.create(size, size, false, Image.FORMAT_RGBA8)
    var center := Vector2((size - 1) * 0.5, (size - 1) * 0.5)
    for y in range(size):
        for x in range(size):
            var radius := Vector2(float(x), float(y)).distance_to(center) / (float(size) * 0.5)
            var alpha := pow(1.0 - smoothstep(0.04, 1.0, radius), 2.1)
            image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
    return ImageTexture.create_from_image(image)

func _make_street_ember_ramp() -> Gradient:
    var ramp := Gradient.new()
    ramp.set_color(0, Color(1.0, 0.82, 0.40, 0.90))
    ramp.add_point(0.46, Color(1.0, 0.28, 0.045, 0.65))
    ramp.set_color(ramp.get_point_count() - 1, Color(0.65, 0.08, 0.01, 0.0))
    return ramp

func _build_floating_embers() -> void:
    # Reuse the Stage Select ember look at a lower, restrained street density.
    var embers := CPUParticles2D.new()
    embers.name = "StreetRisingEmbers"
    embers.amount = 30
    embers.lifetime = 4.0
    embers.preprocess = 1.5
    embers.emitting = true
    embers.local_coords = false
    embers.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
    embers.emission_rect_extents = Vector2(_world_width * 0.46, 22.0)
    embers.direction = Vector2(-0.08, -1.0)
    embers.spread = 26.0
    embers.gravity = Vector2(0.8, -3.5)
    embers.initial_velocity_min = 6.0
    embers.initial_velocity_max = 16.0
    embers.scale_amount_min = 0.10
    embers.scale_amount_max = 0.35
    embers.color = Color(1.0, 0.55, 0.20, 0.82)
    embers.color_ramp = _make_street_ember_ramp()
    embers.texture = _make_street_ember_texture()
    embers.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    embers.position = Vector2(_world_width * 0.5, 500.0)
    embers.z_index = 40
    add_child(embers)

func _build_streetlight_glows() -> void:
    var texture := _make_soft_light_texture()
    var specs := _streetlight_specs()
    for i in range(specs.size()):
        var spec: Dictionary = specs[i]
        var light := PointLight2D.new()
        light.name = "StreetlightGlow_%02d" % i
        light.texture = texture
        light.texture_scale = float(spec["scale"])
        light.color = Color("#ffbd68")
        light.energy = float(spec["energy"]) * 2.4
        light.range_item_cull_mask = 2
        light.shadow_item_cull_mask = 2
        light.shadow_enabled = false
        light.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        light.position = Vector2(_world_width * float(spec["x"]), float(spec["y"]))
        light.set_meta("base_energy", light.energy)
        light.set_meta("pulse_speed", 0.34 + float(i % 3) * 0.055)
        light.set_meta("pulse_phase", float(i) * 1.73)
        light.set_meta("effect_kind", "streetlight")
        add_child(light)
        _lights.append(light)

func _build_fire_glows() -> void:
    var texture := _make_soft_light_texture()
    var specs := _fire_specs()
    for i in range(specs.size()):
        var spec: Dictionary = specs[i]
        var light := PointLight2D.new()
        light.name = "DistantFireGlow_%02d" % i
        light.texture = texture
        light.texture_scale = float(spec["scale"])
        light.color = Color("#ff6a24")
        light.energy = float(spec["energy"]) * 3.0
        light.range_item_cull_mask = 2
        light.shadow_item_cull_mask = 2
        light.shadow_enabled = false
        light.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        light.position = Vector2(_world_width * float(spec["x"]), float(spec["y"]))
        light.set_meta("base_energy", light.energy)
        light.set_meta("pulse_speed", 1.55 + float(i % 3) * 0.27)
        light.set_meta("pulse_phase", float(i) * 2.17 + 0.6)
        light.set_meta("effect_kind", "fire")
        add_child(light)
        _lights.append(light)

func _build_amber_fire_glows() -> void:
    # Soft, layered amber firelight replaces the sharp particle tongues.
    # No discrete flame shapes or bright triangular sprites are drawn.
    var glow_image := Image.create(128, 128, false, Image.FORMAT_RGBA8)
    glow_image.fill(Color.WHITE)
    var glow_texture := ImageTexture.create_from_image(glow_image)
    var specs := _fire_specs()
    for i in range(specs.size()):
        var spec: Dictionary = specs[i]
        var glow := Sprite2D.new()
        glow.name = "DistantFireAmber_%02d" % i
        glow.texture = glow_texture
        glow.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
        glow.scale = Vector2(1.55, 0.92)
        glow.z_index = 14
        glow.position = Vector2(_world_width * float(spec["x"]), float(spec["y"]) - 5.0)
        var shader := Shader.new()
        shader.code = """
shader_type canvas_item;
render_mode unshaded, blend_add;
void fragment() {
    vec2 p = (UV - vec2(0.5)) * vec2(1.55, 1.0);
    float t = TIME;
    float slow_breath = 0.90 + 0.07 * sin(t * 1.7) + 0.035 * sin(t * 3.1 + UV.x * 4.0);
    float soft_wave = sin(UV.x * 8.5 + t * 1.15 + sin(UV.y * 5.0 - t * 0.62) * 0.75);
    float secondary_wave = sin(UV.x * 13.0 - t * 0.78 + sin(UV.y * 7.0 + t * 0.44) * 0.52);
    float contour = (soft_wave * 0.65 + secondary_wave * 0.35) * 0.035;
    float distance_field = length(vec2(p.x, p.y * 1.12));
    float aura = 1.0 - smoothstep(0.12, 0.76, distance_field + contour);
    float lower_bloom = 1.0 - smoothstep(0.05, 0.48, length(vec2(p.x * 0.88, (p.y + 0.16) * 1.65)));
    float heart = exp(-length(vec2(p.x * 2.0, (p.y + 0.12) * 2.8)) * 2.1);
    float flicker = 0.91 + 0.06 * sin(t * 5.0 + UV.x * 3.2) + 0.03 * sin(t * 9.4 + UV.y * 4.1);
    vec3 outer_amber = vec3(1.0, 0.19, 0.025);
    vec3 warm_amber = vec3(1.0, 0.36, 0.065);
    vec3 golden_core = vec3(1.0, 0.66, 0.22);
    vec3 color = mix(outer_amber, warm_amber, clamp(lower_bloom * 0.72, 0.0, 1.0));
    color = mix(color, golden_core, clamp(heart * 0.58, 0.0, 0.72));
    float alpha = (aura * 0.075 + lower_bloom * 0.055 + heart * 0.035) * flicker * slow_breath;
    COLOR = vec4(color, clamp(alpha, 0.0, 0.16));
}
"""
        var material := ShaderMaterial.new()
        material.shader = shader
        glow.material = material
        add_child(glow)

func _make_soft_light_texture() -> Texture2D:
    var image := Image.create(128, 128, false, Image.FORMAT_RGBA8)
    var center := Vector2(63.5, 63.5)
    for y in range(128):
        for x in range(128):
            var radius := Vector2(float(x) - center.x, float(y) - center.y).length() / 63.5
            var falloff := 1.0 - smoothstep(0.02, 1.0, radius)
            var alpha := pow(maxf(falloff, 0.0), 2.0)
            image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
    return ImageTexture.create_from_image(image)

func _make_leaf_texture() -> Texture2D:
    var image := Image.create(24, 12, false, Image.FORMAT_RGBA8)
    for y in range(12):
        for x in range(24):
            var px := absf((float(x) - 11.5) / 11.5)
            var py := absf((float(y) - 5.5) / 5.5)
            var half_width := 0.04 + 0.82 * (1.0 - px) * (0.45 + 0.55 * px)
            var edge := half_width - py
            var alpha := smoothstep(-0.12, 0.12, edge)
            image.set_pixel(x, y, Color(1.0, 1.0, 1.0, alpha))
    return ImageTexture.create_from_image(image)

func _build_falling_leaves() -> void:
    if not _park_mode:
        return
    _leaves = CPUParticles2D.new()
    _leaves.name = "WindblownParkLeaves"
    _leaves.amount = 16
    _leaves.lifetime = 7.5
    _leaves.preprocess = 2.0
    _leaves.emitting = true
    _leaves.local_coords = false
    _leaves.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
    _leaves.emission_rect_extents = Vector2(580.0, 150.0)
    _leaves.direction = Vector2(-1.0, 0.20)
    _leaves.spread = 28.0
    _leaves.gravity = Vector2(-0.3, 8.0)
    _leaves.initial_velocity_min = 5.0
    _leaves.initial_velocity_max = 16.0
    _leaves.angular_velocity_min = -42.0
    _leaves.angular_velocity_max = 42.0
    _leaves.scale_amount_min = 0.55
    _leaves.scale_amount_max = 1.1
    _leaves.color = Color(0.72, 0.51, 0.30, 0.40)
    _leaves.texture = _make_leaf_texture()
    _leaves.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR
    _leaves.z_index = 49
    add_child(_leaves)

func follow_camera(camera_position: Vector2) -> void:
    if is_instance_valid(_leaves):
        _leaves.global_position = camera_position

func _process(delta: float) -> void:
    _elapsed += delta
    for i in range(_lights.size()):
        var light := _lights[i]
        if not is_instance_valid(light):
            continue
        var base_energy := float(light.get_meta("base_energy", 0.20))
        var pulse_speed := float(light.get_meta("pulse_speed", 0.4))
        var pulse_phase := float(light.get_meta("pulse_phase", 0.0))
        var is_fire := str(light.get_meta("effect_kind", "streetlight")) == "fire"
        var slow_breath := sin(_elapsed * pulse_speed + pulse_phase)
        var gentle_flicker := sin(_elapsed * (pulse_speed * (3.1 if is_fire else 2.0)) + pulse_phase * 1.7)
        var pulse_amount := 0.105 if is_fire else 0.075
        var flicker_amount := 0.095 if is_fire else 0.065
        light.energy = maxf(0.0, base_energy + slow_breath * pulse_amount + gentle_flicker * flicker_amount)
