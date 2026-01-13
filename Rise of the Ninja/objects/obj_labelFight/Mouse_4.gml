/// @description Insert description here
// You can write your code in this editor

audio_play_sound(snd_button, 0, 0);
useCheck = false;
noUses = 0;
for (i=0; i<4; i++)
{
	if (obj_game.pAttacks[i][2] = 0)
	noUses++;
}
if (noUses >= 4)
{
	show_debug_message("Struggle");
	obj_battle.pMove = 5;
	obj_battle.turn = 1;
	attackSounds(obj_game.pAttacks[5][0]);
}
else global.moveSelect = true;
