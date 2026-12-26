shader_type canvas_item;

uniform float progress: hint_range(0.0, 1.0) = 0.0;
uniform vec4 transparent: source_color = vec4(0, 0, 0, 0);
uniform vec4 color: source_color = vec4(0, 0, 0, 1);

void fragment() {
	COLOR = mix(transparent, color, progress);
}
