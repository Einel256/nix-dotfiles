#version 300 es
precision highp float;
in vec2 v_texcoord;
uniform sampler2D tex;
out vec4 fragColor;
void main() {
    vec2 uv = v_texcoord;
    vec2 px = gl_FragCoord.xy;
    float ca = 0.6 / 1920.0;
    vec3 col;
    col.r = texture(tex, uv + vec2(ca, 0.0)).r;
    col.g = texture(tex, uv).g;
    col.b = texture(tex, uv - vec2(ca, 0.0)).b;
    float scan = 0.92 + 0.08 * sin(px.y * 2.4);
    vec2 d = uv - 0.5;
    float vig = 1.0 - dot(d, d) * 0.55;
    fragColor = vec4(col * scan * vig, texture(tex, uv).a);
}
