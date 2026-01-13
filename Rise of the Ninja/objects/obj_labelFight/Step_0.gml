/// @description Insert description here
// You can write your code in this editor

if (global.moveSelect || global.itemSelect)
{
	instance_create_layer(0, 544, "Buttons", obj_backBattle);
	if (global.moveSelect)
	{
		instance_create_layer(224, 590, "Menu", obj_move1);
		instance_create_layer(800, 590, "Menu", obj_move2);
		instance_create_layer(224, 690, "Menu", obj_move3);
		instance_create_layer(800, 690, "Menu", obj_move4);
	}
	instance_destroy(self);
}

if (obj_battle.turn > 0)
instance_destroy(self);
