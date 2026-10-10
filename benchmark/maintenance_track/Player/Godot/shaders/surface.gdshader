shader_type spatial;
render_mode diffuse_burley;
uniform vec4 tint : source_color = vec4(0.3, 0.35, 0.37, 1.0);
uniform float grit = 0.12;
uniform float metallic_amount = 0.0;
uniform float surface_roughness = 0.88;
uniform sampler2D concrete_pattern : filter_linear_mipmap_anisotropic, repeat_enable;
varying vec3 world_position;
varying vec3 world_normal;
float hash(vec3 p) {
    p = fract(p * 0.1031);
    p += dot(p, p.yzx + 33.33);
    return fract((p.x + p.y) * p.z);
}
float noise(vec3 p) {
    vec3 i = floor(p); vec3 f = fract(p); f = f * f * (3.0 - 2.0 * f);
    return mix(mix(mix(hash(i), hash(i+vec3(1,0,0)), f.x), mix(hash(i+vec3(0,1,0)), hash(i+vec3(1,1,0)), f.x), f.y),
               mix(mix(hash(i+vec3(0,0,1)), hash(i+vec3(1,0,1)), f.x), mix(hash(i+vec3(0,1,1)), hash(i+vec3(1,1,1)), f.x), f.y), f.z);
}
void vertex() {
    world_position = (MODEL_MATRIX * vec4(VERTEX,1.0)).xyz;
    world_normal = normalize((MODEL_MATRIX * vec4(NORMAL,0.0)).xyz);
}
void fragment() {
    float broad = noise(world_position * 1.7);
    float fine = noise(world_position * 65.0);
    float pores = smoothstep(0.72, 0.92, noise(world_position * 24.0));
    vec3 blend = pow(abs(world_normal),vec3(4.0)); blend /= max(dot(blend,vec3(1.0)),0.001);
    float scanned = texture(concrete_pattern,world_position.yz*0.24).r*blend.x
                  + texture(concrete_pattern,world_position.xz*0.24).r*blend.y
                  + texture(concrete_pattern,world_position.xy*0.24).r*blend.z;
    float wear = mix(0.62+scanned*0.85,0.85+scanned*0.3,metallic_amount);
    ALBEDO = tint.rgb * wear * (0.78 + broad * 0.32 + (fine-0.5) * grit - pores * grit);
    ROUGHNESS = clamp(surface_roughness + (fine-0.5)*0.12, 0.1, 1.0);
    METALLIC = metallic_amount;
}
