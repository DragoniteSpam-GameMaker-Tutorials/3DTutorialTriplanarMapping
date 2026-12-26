varying vec3 v_world_normal;

void main() {
    vec3 L = -normalize(vec3(-1));
    vec3 ambient = vec3(0.5);
    vec3 light_color = vec3(0.5);
    
    float NdotL = clamp(dot(v_world_normal, L), 0.0, 1.0);
    
    vec3 final_color = ambient + (NdotL * light_color);
    
    gl_FragColor = vec4(final_color, 1);
}