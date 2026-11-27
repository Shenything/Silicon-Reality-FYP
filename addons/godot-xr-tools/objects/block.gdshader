
shader_type spatial;

render_mode unshaded, blend_mix, cull_disabled;

uniform vec4 hologram_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float scanline_density = 10.0;
uniform float scanline_speed = 1.0;
uniform float opacity = 0.30;
uniform float edge_strength = 2.0;

void fragment() {
    // Bright edges (Fresnel effect)
    float fresnel = pow(
        1.0 - clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0),
        2.0
    );

    // Hologram colour
    ALBEDO = hologram_color.rgb;

    // Glowing effect
    EMISSION = hologram_color.rgb;

    // Transparency
    ALPHA = opacity + fresnel * 0.25;
}
