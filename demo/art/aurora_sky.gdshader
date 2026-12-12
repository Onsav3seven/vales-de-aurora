shader_type sky;

uniform float dusk = 0.0;
uniform float rain = 0.0;
uniform vec3 sun_direction = vec3(0.3, 0.8, 0.4);

float hash_cloud(vec2 p) {
	vec3 q = fract(p.xyx * 0.1031);
	q += dot(q, q.yzx + 33.33);
	return fract((q.x + q.y) * q.z);
}

float noise_cloud(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * f * (f * (6.0 * f - 15.0) + 10.0);
	return mix(
		mix(hash_cloud(i), hash_cloud(i + vec2(1, 0)), u.x),
		mix(hash_cloud(i + vec2(0, 1)), hash_cloud(i + vec2(1, 1)), u.x), u.y
	);
}

float cloud_field(vec2 p) {
	mat2 turn = mat2(vec2(0.80, 0.60), vec2(-0.60, 0.80));
	vec2 warp = vec2(noise_cloud(p * 0.69), noise_cloud(p * 0.72 + 14.4)) - 0.5;
	p += warp * 1.48;
	float field = 0.55 * noise_cloud(p);
	p = turn * p * 2.07;
	field += 0.27 * noise_cloud(p);
	p = turn * p * 2.06;
	field += 0.12 * noise_cloud(p);
	field += 0.06 * noise_cloud(turn * p * 2.13);
	return field;
}

void sky() {
	float elevation = max(EYEDIR.y, 0.0);
	vec3 horizon = mix(vec3(0.68, 0.81, 0.89), vec3(0.83, 0.37, 0.22), dusk);
	vec3 zenith = mix(vec3(0.13, 0.40, 0.69), vec3(0.094, 0.11, 0.26), dusk);
	horizon = mix(horizon, vec3(0.45, 0.53, 0.63), rain);
	zenith = mix(zenith, vec3(0.16, 0.22, 0.34), rain);
	vec3 color = mix(horizon, zenith, pow(elevation, 0.47));
	float facing = max(dot(EYEDIR, sun_direction), 0.0);
	color += vec3(1.0, 0.57, 0.31) * (pow(facing, 18.0) * (0.12 + dusk * 0.23)
		+ smoothstep(0.9993, 0.99982, facing) * 1.40) * (1.0 - 0.94 * rain);

	if (EYEDIR.y > 0.014) {
		vec2 drift = vec2(TIME * 0.017, TIME * 0.008);
		vec2 p = EYEDIR.xz / (0.39 + elevation) * vec2(3.4, 4.8) + drift;
		float body = cloud_field(p);
		float threshold = mix(0.52, 0.36, rain);
		float coverage = smoothstep(threshold, threshold + 0.125, body);
		float edge = clamp((body - cloud_field(p + vec2(0.11, 0.09))) * 5.0 + 0.47, 0.0, 1.0);
		vec3 underside = mix(vec3(0.51, 0.65, 0.79), vec3(0.34, 0.27, 0.43), dusk);
		vec3 sunlight = mix(vec3(0.94, 0.95, 0.97), vec3(0.9, 0.52, 0.40), dusk);
		underside = mix(underside, vec3(0.23, 0.28, 0.39), rain);
		sunlight = mix(sunlight, vec3(0.57, 0.62, 0.70), rain);
		float fade = smoothstep(0.014, 0.21, elevation);
		color = mix(color, mix(underside, sunlight, edge), coverage * fade * 0.92);
	}
	COLOR = color;
}


