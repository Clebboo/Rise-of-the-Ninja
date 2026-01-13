/// @description Insert description here
// You can write your code in this editor

audio_play_sound(snd_button, 0, 0);
obj_game.confirm = true;
if (obj_game.displayNewMove)
{
	instance_destroy(obj_newMove);
	obj_game.displayNewMove = false;
}
instance_destroy(obj_confirmBkg);
instance_destroy(obj_confirmNo);
instance_destroy(obj_confirmYes);