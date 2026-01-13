/// @description Insert description here
// You can write your code in this editor

if (obj_game.replaceMove)
{
	audio_play_sound(snd_collectItem, 0, 0);
	obj_game.oldMove = 0;
}

if (obj_game.elixirMenu)
{
	audio_play_sound(snd_collectItem, 0, 0);
	obj_game.pAttacks[0][2] += floor(obj_game.pAttacks[0][3]/2);
	if (obj_game.pAttacks[0][2] > obj_game.pAttacks[0][3])
	obj_game.pAttacks[0][2] = obj_game.pAttacks[0][3];
	obj_game.elixirMenu = false;
	obj_game.rewardMenu = false;
}