/// @description Insert description here
// You can write your code in this editor

if (global.moveSelect || global.itemSelect)
{
	if (global.itemSelect)
	{
		instance_create_layer(128, 640, "Menu", obj_lowHeal);
		instance_create_layer(544, 640, "Menu", obj_medHeal);
		instance_create_layer(960, 640, "Menu", obj_highHeal);
	}
	instance_destroy(self);
}

if (obj_battle.turn > 0)
instance_destroy(self);
