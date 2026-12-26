shader_type canvas_item;

uniform float progress: hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec2 number_of_tiles = vec2(16.0, 9.0);
	vec3 transition_color = vec3(0.0, 0.0, 0.0);
	vec2 tile_uv = fract(UV * number_of_tiles);
	vec2 centered = abs(tile_uv - vec2(0.5));
	float manhattan = centered.x + centered.y;
	float mask = step(manhattan, progress);
	COLOR = vec4(transition_color, mask);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
