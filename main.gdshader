
shader_type spatial;

render_mode unshaded, blend_mix, cull_disabled;

uniform vec4 hologram_color : source_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float scanline_density = 0.0;
uniform float scanline_speed = 1.0;
uniform float opacity = 0.20;
uniform float edge_strength = 2.0;

void fragment() {
    // Animated horizontal scanlines
    float scanlines = 0.75 + 0.25 * sin(
        (UV.y * scanline_density - TIME * scanline_speed) * 6.28318
    );

    // Bright edges (Fresnel effect)
    float fresnel = pow(
        1.0 - clamp(dot(normalize(NORMAL), normalize(VIEW)), 0.0, 1.0),
        2.0
    );

    // Hologram colour
    ALBEDO = hologram_color.rgb * scanlines;

    // Glowing effect
    EMISSION = hologram_color.rgb * (scanlines + fresnel * edge_strength);

    // Transparency
    ALPHA = opacity * scanlines + fresnel * 0.25;
}
