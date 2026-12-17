const float STRENGTH = 0.2;
const float RADIUS = 2.0;
const float THRESHOLD = 0.20;

vec3 extractBloom(vec3 color) {
  float brightness = max(color.r, max(color.g, color.b));
  return color * smoothstep(THRESHOLD, 1.0, brightness);
}

void mainImage(out vec4 fragColor, in vec2 fragCoord) {
  vec2 uv = fragCoord / iResolution.xy;
  vec2 d = RADIUS / iResolution.xy;

  vec4 base = texture(iChannel0, uv);

  vec3 bloom = (
    extractBloom(texture(iChannel0, uv + vec2( d.x,  d.y)).rgb) +
    extractBloom(texture(iChannel0, uv + vec2(-d.x,  d.y)).rgb) +
    extractBloom(texture(iChannel0, uv + vec2( d.x, -d.y)).rgb) +
    extractBloom(texture(iChannel0, uv + vec2(-d.x, -d.y)).rgb)
  ) * 0.25;

  fragColor = vec4(
    min(base.rgb + bloom * STRENGTH, 1.0),
    base.a
  );
}
