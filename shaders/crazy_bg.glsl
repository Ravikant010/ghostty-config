// Single-colour animated glow background for Ghostty. Only dark background pixels are tinted; text stays untouched.

const vec3 COLOR = vec3(0.45, 0.25, 0.85);
const float INTENSITY = 0.3;
const float SPEED = 0.3;

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 term = texture(iChannel0, uv);

    vec2 p = (fragCoord * 2.0 - iResolution.xy) / iResolution.y;
    float t = iTime * SPEED;

    float v = sin(p.x * 3.0 + t * 2.0);
    v += sin(p.y * 3.9 + t * 1.3);
    v += sin((p.x + p.y) * 2.5 + t * 1.7);
    v += sin(length(p + vec2(sin(t * 0.7), cos(t * 0.9))) * 4.0 - t * 3.0);

    float glow = 0.3 + 0.2 * sin(v);

    float isBg = 1.0 - smoothstep(0.06, 0.14, max(term.r, max(term.g, term.b)));
    fragColor = vec4(term.rgb + COLOR * glow * INTENSITY * isBg, term.a);
}
