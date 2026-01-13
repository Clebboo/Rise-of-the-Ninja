/// @description Insert description here
// You can write your code in this editor

if (!global.moveSelect && !global.itemSelect)
{
	instance_create_layer(224 ,448, "Buttons", obj_labelFight);
	instance_create_layer(768 ,448, "Buttons", obj_labelItem);
	instance_destroy(self);
}
if (obj_battle.turn = 1)
instance_destroy(self);
