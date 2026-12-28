#version 140

in vec2 var_texcoord0;

uniform sampler2D tex0;

uniform fs_uniforms {
	vec4 uv_params;    // x=offset_u, y=offset_v, z=janela_u, w=janela_v
	vec4 extra_params; // x=rotacao_rad
};

out vec4 color_out;

void main()
{
	// 1) Move a origem para o centro do quadrado
	vec2 uv = var_texcoord0 - vec2(0.5, 0.5);

	// 2) Aplica a rotação em torno do centro
	float angulo = extra_params.x;
	float c = cos(angulo);
	float s = sin(angulo);
	uv = vec2(
		uv.x * c - uv.y * s,
		uv.x * s + uv.y * c
	);

	// 3) Volta a origem para o canto (0, 0)
	uv += vec2(0.5, 0.5);

	// 4) Aplica escala proporcional e deslocamento nos dois eixos (X e Y)
	uv = vec2(
		(uv.x * uv_params.z) + uv_params.x,
		(uv.y * uv_params.w) + uv_params.y
	);

	// 5) Garante repetição limpa quando passar de 1.0
	uv = fract(uv);

	// vec4 tex = texture(tex0, uv);
	// color_out = vec4(tex.rgb, 1.0);

	vec4 tex = texture(tex0, uv);
	if(tex.a < 0.1){
		discard;
	}
	color_out = tex;
}