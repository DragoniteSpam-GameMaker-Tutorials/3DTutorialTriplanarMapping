/// @description Set up 3D things

vertex_format_begin();
vertex_format_add_position_3d();
vertex_format_add_normal();
vertex_format = vertex_format_end();

instance_create_depth(250, 0, 0, Player);

vb_ground = vertex_create_buffer();
vertex_begin(vb_ground, vertex_format);
vertex_position_3d(vb_ground, 0, 0, 0);
vertex_normal(vb_ground, 0, 0, 1);
vertex_position_3d(vb_ground, 1000, 0, 0);
vertex_normal(vb_ground, 0, 0, 1);
vertex_position_3d(vb_ground, 1000, 1000, 0);
vertex_normal(vb_ground, 0, 0, 1);
vertex_position_3d(vb_ground, 1000, 1000, 0);
vertex_normal(vb_ground, 0, 0, 1);
vertex_position_3d(vb_ground, 0, 1000, 0);
vertex_normal(vb_ground, 0, 0, 1);
vertex_position_3d(vb_ground, 0, 0, 0);
vertex_normal(vb_ground, 0, 0, 1);
vertex_end(vb_ground);

var b = buffer_load("sphere.vbuff");
vb_sphere = vertex_create_buffer_from_buffer(b, vertex_format);
buffer_delete(b);
vertex_freeze(vb_sphere);