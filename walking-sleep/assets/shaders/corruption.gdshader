shader_type canvas_item;

uniform float corruption_amount : hint_range(0.0, 1.0) = 0.0;
uniform vec4 corruption_color : source_color = vec4(0.3, 0.6, 0.2, 1.0);
uniform float pulse_speed : hint_range(0.0, 5.0) = 2.0;

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);
	float pulse = sin(TIME * pulse_speed) * 0.1 + 0.9;
	vec4 corrupt = mix(tex_color, corruption_color * pulse, corruption_amount);
	corrupt.a = tex_color.a;
	COLOR = corrupt;
}
