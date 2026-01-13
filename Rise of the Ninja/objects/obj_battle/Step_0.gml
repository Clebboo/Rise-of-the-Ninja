/// @description Insert description here
// You can write your code in this editor
if (!aiDefeat && !pDefeat)
{
if (turn = 1)
{
	if(nextAttack = 0)
	{
		aiMove = aiMoveSelect();
		show_debug_message("AI Move Choice")
		show_debug_message(aiMove);
		if (!healing)
		{
			if (obj_game.pLevel > obj_game.aiLevel)
			{
				damageCalc(pMove, 1);
				prevMove = 1;
				tempHP = obj_game.aiHP;
				attackSounds(obj_game.pAttacks[pMove][0]);
			}
			else if (obj_game.pLevel < obj_game.aiLevel)
			{
				damageCalc(aiMove, 2);
				prevMove = 2;
				tempHP = obj_game.playerHP;
				attackSounds(obj_game.aiAttacks[aiMove][0]);
			}
			else if (obj_game.pLevel == obj_game.aiLevel && irandom(1) > 0)
			{
				damageCalc(pMove, 1);
				prevMove = 1;
				tempHP = obj_game.aiHP;
				attackSounds(obj_game.pAttacks[pMove][0]);
			}
			else
			{
				damageCalc(aiMove, 2);
				prevMove = 2;
				tempHP = obj_game.playerHP;
				attackSounds(obj_game.aiAttacks[aiMove][0]);
			}
			
		}
		else
		{
			if (pMove == 4)
			{
				damageCalc(pMove, 1);
				prevMove = 1;
				tempHP = obj_game.aiHP;
			}
			else if (aiMove = 4)
			{
				damageCalc(aiMove, 2);
				prevMove = 2;
				tempHP = obj_game.playerHP;
			}
		}
		alarm_set(0, 60);
		nextAttack = 1;
	}
	if (nextAttack = 1)
	{
		if (!healing)
		{
			if (prevMove = 1)
			obj_game.aiHP -= (damage/60);
			if (prevMove = 2)
			obj_game.playerHP -= (damage/60);
		}
		else obj_game.playerHP += (healStrength/60);
	}
	if (nextAttack = 2)
	{
		if (prevMove == 1)
		{
			obj_game.aiHP = floor(tempHP-damage);
			damageCalc(aiMove, 2);
			tempHP = obj_game.playerHP;
			attackSounds(obj_game.aiAttacks[aiMove][0]);
		}
		else if (prevMove == 2)
		{
			obj_game.playerHP = floor(tempHP-damage);
			damageCalc(pMove, 1);
			tempHP = obj_game.aiHP;
			attackSounds(obj_game.pAttacks[pMove][0]);
		}
		healing = false;
		alarm_set(0, 60);
		nextAttack = 3;
	}
	if (nextAttack = 3)
	{
		if (prevMove = 2)
		obj_game.aiHP -= (damage/60);
		if (prevMove = 1)
		obj_game.playerHP -= (damage/60);
	}
	if (nextAttack = 4)
	{
		if (prevMove = 1)
		obj_game.playerHP = floor(tempHP-damage);
		if (prevMove = 2)
		obj_game.aiHP = floor(tempHP-damage);
		
		global.itemSelect = false;
		global.moveSelect = false;
		instance_create_layer(224 ,448, "Buttons", obj_labelFight);
		instance_create_layer(768 ,448, "Buttons", obj_labelItem);
		prevMove = 0;
		nextAttack = 0;
		turn = 0;
	}
}
}

if (aiDefeat)
{
	if (endBattle)
	{
		audio_play_sound(snd_winBattle, 0, 0);
		obj_game.postBattle = true;
		obj_game.battle = false;
	}
	if (alarmSet)
	{
		audio_play_sound(snd_faint, 0, 0);
		alarm_set(1, 100);
		alarmSet = false;
	}
}

if (pDefeat)
{
	if (endBattle)
	game_restart();
	if (alarmSet)
	{
		audio_play_sound(snd_gameOver, 0, 0);
		alarm_set(1, 160);
		alarmSet = false;
	}
}

/*if(damage > 0 && obj_game.aiHP > 0)
{
	endHP = obj_game.aiHP-damage;
	while(obj_game.aiHP > endHP)
		obj_game.aiHP--;
	damage = 0;
}*/