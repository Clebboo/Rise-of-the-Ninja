/// @description Insert description here
// You can write your code in this editor

if (obj_game.replaceMove)
{
	audio_play_sound(snd_collectItem, 0, 0);
	obj_game.oldMove = 3;
}

if (obj_game.elixirMenu)
{
	audio_play_sound(snd_collectItem, 0, 0);
	obj_game.pAttacks[3][2] += floor(obj_game.pAttacks[3][3]/2);
	if (obj_game.pAttacks[3][2] > obj_game.pAttacks[3][3])
	obj_game.pAttacks[3][2] = obj_game.pAttacks[3][3];
	obj_game.elixirMenu = false;
	obj_game.rewardMenu = false;
}