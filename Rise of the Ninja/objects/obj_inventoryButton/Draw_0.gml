/// @description Insert description here
// You can write your code in this editor
draw_self();

if (open)
{
	draw_set_color(#CC2928);
	draw_rectangle(0, 0, 384, 768, false);
	instance_create_layer(32, 142, "Buttons", obj_lowHealWorld);
	instance_create_layer(32, 302, "Buttons", obj_medHealWorld);
	instance_create_layer(32, 462, "Buttons", obj_highHealWorld);
	instance_create_layer(32, 544, "Buttons", obj_home);
}