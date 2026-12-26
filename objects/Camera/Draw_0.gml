/// @description Draw the 3D world

gpu_set_zwriteenable(true);
gpu_set_ztestenable(true);
draw_clear(c_black);
gpu_set_texrepeat(true);

// 3D projections require a view and projection matrix
var camera = camera_get_active();

var xfrom = Player.x;
var yfrom = Player.y;
var zfrom = Player.z + 64;
var xto = xfrom - dcos(Player.look_dir) * dcos(Player.look_pitch);
var yto = yfrom + dsin(Player.look_dir) * dcos(Player.look_pitch);
var zto = zfrom + dsin(Player.look_pitch);

var view_mat = matrix_build_lookat(xfrom, yfrom, zfrom, xto, yto, zto, 0, 0, 1);
var proj_mat = matrix_build_projection_perspective_fov(-60, -window_get_width() / window_get_height(), 1, 10_000);
camera_set_view_mat(camera, view_mat);
camera_set_proj_mat(camera, proj_mat);
camera_apply(camera);

shader_set(shd_triplanar);

matrix_set(matrix_world, matrix_build(0, 0, 0, 0, 0, 0, 1, 1, 1));

var samp_xy = shader_get_sampler_index(shd_triplanar, "samp_xy");
var samp_yz = shader_get_sampler_index(shd_triplanar, "samp_yz");
var samp_zx = shader_get_sampler_index(shd_triplanar, "samp_zx");
texture_set_stage(samp_xy, sprite_get_texture(spr_tex_snow, 0));
texture_set_stage(samp_yz, sprite_get_texture(spr_tex_grass, 0));
texture_set_stage(samp_zx, sprite_get_texture(spr_tex_dirt, 0));

vertex_submit(vb_ground, pr_trianglelist, -1);

matrix_set(matrix_world, matrix_build(0, 0, 16 + 20 * sin(current_time / 1000), 0, 0, current_time / 50, 1, 1, 1));

vertex_submit(vb_sphere, pr_trianglelist, -1);

matrix_set(matrix_world, matrix_build_identity());
shader_reset();
gpu_set_zwriteenable(false);
gpu_set_ztestenable(false);