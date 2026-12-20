shader_type canvas_item;
uniform float siren_mix : hint_range(0.0, 1.0) = 0.0;
uniform float vignette_strength : hint_range(0.0, 1.0) = 0.45;
uniform float flash_strength : hint_range(0.0, 1.0) = 0.0;
uniform float static_strength : hint_range(0.0, 1.0) = 0.15;
uniform float motion_strength : hint_range(0.0, 1.0) = 0.2;
uniform float blood_splatter : hint_range(0.0, 1.0) = 0.0;
uniform float cabin_smoke : hint_range(0.0, 1.0) = 0.0;
uniform float heat_shimmer : hint_range(0.0, 1.0) = 0.18;
float hash21(vec2 p) { p = fract(p * vec2(234.34, 435.345)); p += dot(p, p + 34.23); return fract(p.x * p.y); }
float noise2(vec2 p) {
 vec2 i = floor(p); vec2 f = fract(p); f = f * f * (3.0 - 2.0 * f);
 float a = hash21(i); float b = hash21(i + vec2(1.0, 0.0)); float c = hash21(i + vec2(0.0, 1.0)); float d = hash21(i + vec2(1.0, 1.0));
 return mix(mix(a, b, f.x), mix(c, d, f.x), f.y);
}
void fragment() {
 vec2 centered = UV * 2.0 - 1.0; float dist = length(centered);
 float vig = clamp(dot(centered, centered) * vignette_strength, 0.0, 0.9);
 float strobe = 0.5 + 0.5 * sin(TIME * 18.0);
 vec3 siren_col = mix(vec3(1.0, 0.06, 0.06), vec3(0.06, 0.38, 1.0), step(0.5, strobe));
 float edge_mask = smoothstep(0.45, 1.32, dist);
 float streak = abs(sin((UV.x * 54.0 + noise2(UV * 10.0 + TIME * 5.0) * 7.0) + TIME * 22.0));
 float speed_mask = smoothstep(0.2, 1.15, dist) * pow(streak, 4.0) * motion_strength;
 float shimmer = sin(UV.y * 90.0 + TIME * 10.0 + noise2(UV * 8.0) * 4.0) * 0.5 + 0.5;
 float heat_mask = smoothstep(0.3, 0.95, 1.0 - UV.y) * shimmer * heat_shimmer * 0.2;
 float s1 = noise2(UV * 3.0 + vec2(-TIME * 0.16, -TIME * 0.24));
 float s2 = noise2(UV * 6.2 + vec2(TIME * 0.1, -TIME * 0.36));
 float smoke_mask = clamp((s1 * 0.65 + s2 * 0.35) * cabin_smoke * 0.9, 0.0, 0.82);
 float b_noise = noise2(UV * 8.0 + vec2(4.2, 1.9));
 float b_rays = noise2(vec2(atan(centered.y, centered.x) * 10.0, dist * 4.5));
 float blood_mask = smoothstep(0.54, 0.85, b_noise * 0.6 + b_rays * 0.4) * (1.0 - smoothstep(0.15, 1.25, dist)) * blood_splatter;
 float scan = 0.86 + 0.14 * sin(UV.y * 540.0 + TIME * 30.0);
 float grain = (hash21(UV * vec2(640.0, 360.0) + vec2(TIME * 19.0, TIME * 37.0)) - 0.5) * static_strength;
 vec3 rgb = vec3(0.0);
 rgb = mix(rgb, siren_col, edge_mask * siren_mix * 0.78);
 rgb += vec3(0.95, 0.86, 0.74) * (speed_mask * 0.38 + heat_mask);
 rgb = mix(rgb, vec3(0.82, 0.8, 0.78), smoke_mask);
 rgb = mix(rgb, vec3(0.45, 0.02, 0.03), blood_mask);
 rgb += vec3(grain) * scan;
 rgb = mix(rgb, vec3(1.0, 0.9, 0.75), flash_strength);
 float alpha = clamp(max(vig, max(edge_mask * siren_mix * 0.55, max(smoke_mask, blood_mask))) + speed_mask * 0.32 + heat_mask * 0.5 + flash_strength * 0.7 + abs(grain) * 0.5, 0.0, 0.95);
 COLOR = vec4(rgb, alpha);
}