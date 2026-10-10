shader_type spatial;
render_mode diffuse_burley;
uniform vec4 tint : source_color = vec4(0.2, 0.34, 0.39, 1.0);
varying vec3 world_position;
void vertex() {
    world_position = (MODEL_MATRIX * vec4(VERTEX,1.0)).xyz;
    VERTEX.y += sin(world_position.z*2.3 + TIME*0.6)*0.012 + cos(world_position.x*3.1 + TIME*0.4)*0.008;
}
void fragment() {
    float ripple = sin(world_position.z*19.0 + sin(world_position.x*7.0 + TIME*0.6)*1.5 + TIME*1.2);
    ALBEDO = tint.rgb * mix(0.5, 0.68, ripple*0.5+0.5);
    ROUGHNESS=0.3; METALLIC=0.28;
    NORMAL_MAP=vec3(0.5+cos(world_position.x*7.0+TIME)*0.025,0.5+ripple*0.035,1.0);
    NORMAL_MAP_DEPTH=0.4;
}
