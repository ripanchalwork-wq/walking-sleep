shader_type canvas_item;

uniform float visibility_radius : hint_range(0.0, 500.0) = 200.0;
uniform vec2 player_position = vec2(0.0, 0.0);
uniform float fog_density : hint_range(0.0, 1.0) = 0.8;
uniform vec4 fog_color : source_color = vec4(0.05, 0.03, 0.1, 0.9);

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);
	vec2 world_pos = (MODEL_MATRIX * vec4(VERTEX, 0.0, 1.0)).xy;
	float dist = distance(world_pos, player_position);
	float fog = smoothstep(visibility_radius * 0.5, visibility_radius, dist);
	fog *= fog_density;
	COLOR = mix(tex_color, fog_color, fog);
}
