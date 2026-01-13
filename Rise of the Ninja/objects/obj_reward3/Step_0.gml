/// @description Insert description here
// You can write your code in this editor

if (obj_game.rewardChoice[2] = 0)
sprite_index = spr_pixelSushi;
if (obj_game.rewardChoice[2] = 1)
sprite_index = spr_pixelScroll;
if (obj_game.rewardChoice[2] = 2)
sprite_index = spr_pixelKatana;
if (obj_game.rewardChoice[2] = 3)
sprite_index = spr_pixelPotion;
if (obj_game.rewardChoice[2] = 4)
sprite_index = spr_pixelOrb;

if (distance_to_object(obj_playerWorld) < 50 && keyboard_check_pressed(vk_shift) && !obj_inventoryButton.open && !obj_game.rewardMenu)
{
	obj_game.select = true;
	obj_game.create = true;
	obj_game.chosenItem = 2;
}

if (!obj_game.doorClosed)
instance_destroy(self);