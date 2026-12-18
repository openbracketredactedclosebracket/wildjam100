shader_type spatial;
render_mode unshaded;

uniform sampler2D tex;
uniform vec3 modulate: source_color = vec3(1.0);
uniform float inner_radius: hint_range(0.0, 1.0) = 0.0;
uniform float outer_radius: hint_range(0.0, 1.0) = 1.0;
uniform float smoothness: hint_range(0.0, 0.1) = 0.03;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	ALBEDO = texture(tex, UV).rgb * modulate;
	vec2 uv = UV * 2.0 - 1.0;
	float r_in = smoothstep(
		0.0, smoothness, inner_radius - length(uv)
	);
	float r_out = smoothstep(
		0.0, smoothness, outer_radius - length(uv)
	);
	if (r_out - r_in < 0.01) discard;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
