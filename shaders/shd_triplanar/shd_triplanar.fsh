varying vec3 v_world_normal;
varying vec3 v_world_position;

uniform sampler2D samp_xy;
uniform sampler2D samp_yz;
uniform sampler2D samp_zx;

void main() {
    vec3 L = -normalize(vec3(-1));
    vec3 ambient = vec3(0.5);
    vec3 light_color = vec3(0.5);
    
    float NdotL = clamp(dot(v_world_normal, L), 0.0, 1.0);
    
    vec3 final_color = ambient + (NdotL * light_color);
    
    vec4 sampled_xy = texture2D(samp_xy, v_world_position.xy / vec2(256.0));
    vec4 sampled_yz = texture2D(samp_yz, v_world_position.yz / vec2(256.0));
    vec4 sampled_zx = texture2D(samp_zx, v_world_position.zx / vec2(256.0));
    
    float dot_xy = abs(v_world_normal.z);
    float dot_yz = abs(v_world_normal.x);
    float dot_zx = abs(v_world_normal.y);
    
    dot_xy = pow(dot_xy, 6.0);
    dot_yz = pow(dot_yz, 6.0);
    dot_zx = pow(dot_zx, 6.0);
    
    vec4 sample_final = (sampled_xy * dot_xy + sampled_yz * dot_yz + sampled_zx * dot_zx) / (dot_xy + dot_yz + dot_zx);
    
    gl_FragColor = vec4(final_color, 1) * sample_final;
}