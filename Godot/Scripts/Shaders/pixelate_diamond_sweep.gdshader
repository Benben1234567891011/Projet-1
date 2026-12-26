shader_type canvas_item;

uniform float progress: hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec2 number_of_tiles = vec2(16.0, 9.0);
	float pixels_per_tile = 8.0;
	vec3 transition_color = vec3(0.0, 0.0, 0.0);
	vec2 tile_uv = fract(UV * number_of_tiles);
	vec2 stepped_uv = floor(tile_uv * pixels_per_tile)/ pixels_per_tile;
	vec2 centered = abs(stepped_uv - vec2(0.5));
	float combined = stepped_uv.x + stepped_uv.y + centered.x + centered.y;
	float mask = step(combined, progress * 3.0);
	COLOR = vec4(transition_color, mask);
}
