attribute vec3 in_Position;
attribute vec3 in_Normal;

varying vec3 v_world_normal;
varying vec3 v_world_position;

void main() {
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * vec4(in_Position, 1);
    v_world_normal = normalize((gm_Matrices[MATRIX_WORLD] * vec4(in_Normal, 0)).xyz);
    v_world_position = (gm_Matrices[MATRIX_WORLD] * vec4(in_Position, 1)).xyz;
}