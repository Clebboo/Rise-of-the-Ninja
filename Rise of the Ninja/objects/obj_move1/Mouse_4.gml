/// @description Insert description here
// You can write your code in this editor

audio_play_sound(snd_button, 0, 0);
if (obj_game.pAttacks[0][2] > 0)
{
	show_debug_message("Move 1");
	obj_battle.pMove = 0;
	obj_battle.turn = 1;
}
