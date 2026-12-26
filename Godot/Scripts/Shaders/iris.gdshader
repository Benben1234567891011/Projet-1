shader_type canvas_item;
uniform float progress: hint_range(0.0, 1.0) = 0.0;
uniform vec2  center = vec2(0.5, 0.5);

void fragment() {
	float dist = length(UV - center);
	COLOR = vec4(0.0, 0.0, 0.0, step(1.5 - progress * 1.5, dist));
}
