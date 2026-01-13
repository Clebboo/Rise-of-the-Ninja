/// @description Insert description here
// You can write your code in this editor

audio_play_sound(snd_button, 0, 0);
if (obj_game.pItems[1][0] > 0 && obj_game.playerHP < obj_game.playerMaxHP)
{
	audio_play_sound(snd_heal, 0, 0);
	show_debug_message("Medium Heal");
	obj_battle.pMove = 4;
	obj_game.pItems[1][0]--;
	obj_battle.healStrength = 30;
	obj_battle.healing = true;
	obj_battle.turn = 1;
}