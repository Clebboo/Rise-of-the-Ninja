/// @description Insert description here
// You can write your code in this editor

nextAttack++;

if (obj_game.aiHP == 0)
	{
		instance_destroy(obj_npcBattle);
		obj_battle.aiDefeat = true;
	}

if (obj_game.playerHP == 0)
	{
		instance_destroy(obj_playerBattle);
		pDefeat = true;
	}