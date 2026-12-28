// Sleek Carbon Ice Comet Cursor Trail for Ghostty
// Compatible with Ghostty 1.4+ (Shadertoy GLSL -> Metal)

const float DURATION = 0.22;
const float MIN_MOVE_PX = 1.5;

// Carbon dark gradient: Soft Violet -> Ice Blue -> Crisp White
const vec3 TRAIL_TAIL = vec3(0.745, 0.584, 1.000); // #be95ff
const vec3 TRAIL_MID  = vec3(0.200, 0.694, 1.000); // #33b1ff
const vec3 TRAIL_HEAD = vec3(0.949, 0.957, 0.973); // #f2f4f8

float easeOutCubic(float x) {
    float inv = 1.0 - clamp(x, 0.0, 1.0);
    return 1.0 - inv * inv * inv;
}

vec3 getTrailColor(float h) {
    if (h < 0.5) {
        return mix(TRAIL_TAIL, TRAIL_MID, h * 2.0);
    }
    return mix(TRAIL_MID, TRAIL_HEAD, (h - 0.5) * 2.0);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
    vec2 uv = fragCoord / iResolution.xy;
    vec4 base = texture(iChannel0, uv);
    vec3 glow = vec3(0.0);

    if (iFocus > 0 && iCursorVisible > 0 && iCurrentCursor.z > 0.0 && iCurrentCursor.w > 0.0) {
        // iCurrentCursor.xy is the top-left (-X, +Y) corner in Y-up pixel space
        vec2 curCenter = vec2(
            iCurrentCursor.x + iCurrentCursor.z * 0.5,
            iCurrentCursor.y - iCurrentCursor.w * 0.5
        );
        float halfH = max(iCurrentCursor.w * 0.45, 4.0);

        // Gentle soft aura around the active cursor (easy on the eyes)
        float curDist = length(fragCoord - curCenter);
        float curAura = exp(-curDist / (halfH * 0.95)) * 0.12;
        glow += TRAIL_MID * curAura;

        // Smooth tapered comet trail between previous and current cursor positions
        float elapsed = iTime - iTimeCursorChange;
        if (elapsed >= 0.0 && elapsed < DURATION && iPreviousCursor.z > 0.0 && iPreviousCursor.w > 0.0) {
            vec2 prevCenter = vec2(
                iPreviousCursor.x + iPreviousCursor.z * 0.5,
                iPreviousCursor.y - iPreviousCursor.w * 0.5
            );
            float moveDist = length(curCenter - prevCenter);
            if (moveDist > MIN_MOVE_PX) {
                float progress = clamp(elapsed / DURATION, 0.0, 1.0);
                float fade = (1.0 - progress) * (1.0 - progress * 0.35);
                vec2 tail = mix(prevCenter, curCenter, easeOutCubic(progress));

                vec2 pa = fragCoord - tail;
                vec2 ba = curCenter - tail;
                float baLenSq = dot(ba, ba);
                float h = (baLenSq > 0.0001) ? clamp(dot(pa, ba) / baLenSq, 0.0, 1.0) : 1.0;

                vec2 closest = tail + ba * h;
                float dist = length(fragCoord - closest);

                float radius = halfH * mix(0.18, 0.80, h);
                float core = (1.0 - smoothstep(radius * 0.15, radius, dist)) * (0.25 + 0.75 * h);
                float halo = exp(-dist / (halfH * 0.85)) * (0.25 + 0.75 * h);

                vec3 trailCol = getTrailColor(h);
                glow += trailCol * (core * 0.55 + halo * 0.35) * fade;
            }
        }
    }

    vec3 finalRgb = clamp(base.rgb + glow, 0.0, 1.0);
    float glowAlpha = max(glow.r, max(glow.g, glow.b));
    float finalAlpha = clamp(max(base.a, glowAlpha), 0.0, 1.0);
    fragColor = vec4(finalRgb, finalAlpha);
}
