/// @description Insert description here
// You can write your code in this editor



if (room = TestingWorld)
{
	player = instance_nearest(x, y, obj_playerWorld);
	if (battle)
	{
		saveX = player.x;
		saveY = player.y;
		room = TestingBattle;
	}
	if (goToInfo)
	{
		saveX = player.x;
		saveY = player.y;
		room = PlayerInfo;
	}
}
else if (room = TestingBattle)
{
	if (keyboard_check_pressed(vk_backspace) > 0)
		battle = false;
	if (!battle)
		room = TestingWorld;
}
else if (room = PlayerInfo)
{
	if (!goToInfo)
	room = TestingWorld;
}

if(heal)
{
	audio_play_sound(snd_button, 0, 0);
	if (playerHP < playerMaxHP && pItems[usedItem][0] > 0)
	{
		obj_game.playerHP += obj_game.pItems[usedItem][1];
		obj_game.pItems[usedItem][0]--;
	}
	heal = false;
}

if (obj_game.playerHP > obj_game.playerMaxHP)
obj_game.playerHP = obj_game.playerMaxHP;
if (obj_game.playerHP < 0)
obj_game.playerHP = 0;
if (obj_game.aiHP < 0)
obj_game.aiHP = 0;

if (replaceMove && oldMove > -1)
{
	for (i=0; i<4; i++)
	pAttacks[oldMove][i] = newMove[chosenItem][i];
	pAttackNames[oldMove] = newMoveName[chosenItem];
	oldMove = -1;
	replaceMove = false;
	rewardMenu = false;
}

if (postBattle)
{
	if (selectType)
	{
		nextType1 = irandom(7);
		nextType2 = irandom(7);
		while (nextType1 = nextType2)
		nextType2 = irandom(7);
		selectType = false;
	}
	if (setReward && room = TestingWorld)
	{
		for (i=0; i<3; i++)
		{
			if (i > 0)
			{
				if (pLevel > 4)
				{
					while (!levelCheck)
					{
						capReward = irandom(4)
						if (capReward != 2)
						{
							rewardChoice[i] = capReward;
							levelCheck = true;
						}
					}
					levelCheck = false;
				}
				else rewardChoice[i] = irandom(4);
			}
			if (rewardChoice[i] = 0) // Healing Reward
			{
				if (stage > 7 && irandom(1) = 0)
				rewardNames[i] = "Super Sushi";
				else if (stage > 3 && irandom(1) = 0)
				rewardNames[i] = "Good Sushi";
				else rewardNames[i] = "Cheap Sushi x2";
			}
			if (rewardChoice[i] = 1) // New Move Reward
			{
				if (stage > 7 && irandom(1) = 0)
				{
					rewardNames[i] = strongMoveNames[irandom(15)];
					moveStrength = 3;
				}
				else if (stage > 3 && irandom(1) = 0)
				{
					rewardNames[i] = medMoveNames[irandom(15)];
					moveStrength = 2;
				}
				else 
				{
					rewardNames[i] = weakMoveNames[irandom(15)];
					moveStrength = 1;
				}
				if (moveStrength = 1)
				{
					for (j=0; j<16; j++)
					{
						if (rewardNames[i] = weakMoveNames[j])
						{
							newMoveName[i] = weakMoveNames[j];
							newMove[i][0] = weakMoves[j][0];
							newMove[i][1] = weakMoves[j][1];
							newMove[i][2] = weakMoves[j][2];
							newMove[i][3] = weakMoves[j][3];
							show_debug_message("weak");
						}
					}
				}
				if (moveStrength = 2)
				{
					for (j=0; j<16; j++)
					{
						if (rewardNames[i] = medMoveNames[j])
						{
							newMoveName[i] = medMoveNames[j];
							newMove[i][0] = medMoves[j][0];
							newMove[i][1] = medMoves[j][1];
							newMove[i][2] = medMoves[j][2];
							newMove[i][3] = medMoves[j][3];
							show_debug_message("medium");
						}
					}
				}
				if (moveStrength = 3)
				{
					for (j=0; j<16; j++)
					{
						if (rewardNames[i] = strongMoveNames[j])
						{
							newMoveName[i] = strongMoveNames[j];
							newMove[i][0] = strongMoves[j][0];
							newMove[i][1] = strongMoves[j][1];
							newMove[i][2] = strongMoves[j][2];
							newMove[i][3] = strongMoves[j][3];
							show_debug_message("strong");
						}
					}
				}
			}
			if (rewardChoice[i] = 2) // Level Up Reward
			{
				rewardNames[i] = "Strength Boost";
			}
			if (rewardChoice[i] = 3) // Move Recovery Reward
			{
				rewardNames[i] = "Move Elixir";
			}
			if (rewardChoice[i] = 4) // Change Type Reward
			{
				rewardNames[i] = "Elemental Orb";
			}
		}
		setReward = false;
	}
	if (select)
	{
		if (create)
		{
			instance_create_layer(512, 480, "Labels", obj_confirmYes);
			instance_create_layer(512, 576, "Labels", obj_confirmNo);
			instance_create_layer(480, 320, "Labels", obj_confirmBkg);
			
			if (rewardChoice[chosenItem] = 1)
			{
				displayNewMove = true;
				instance_create_layer(512, 160, "Labels", obj_newMove);
				
			}
			
			create = false;
		}
		if (confirm)
		{
			show_debug_message(rewardChoice[chosenItem]);
			if (rewardChoice[chosenItem] = 0) // Healing Reward
			{
				if (rewardNames[chosenItem] = "Cheap Sushi x2")
				pItems[0][0] += 2;
				if (rewardNames[chosenItem] = "Good Sushi")
				pItems[1][0] ++;
				if (rewardNames[chosenItem] = "Super Sushi")
				pItems[2][0] ++;
				audio_play_sound(snd_collectItem, 0, 0);
			}
			if (rewardChoice[chosenItem] = 1) // New Move Reward
			{
				if (moveCreate)
				{
					rewardMenu = true;
					replaceMove = true;
					instance_create_layer(256, 352, "Labels", obj_moveInfo1);
					instance_create_layer(768, 352, "Labels", obj_moveInfo2);
					instance_create_layer(256, 512, "Labels", obj_moveInfo3);
					instance_create_layer(768, 512, "Labels", obj_moveInfo4);
					instance_create_layer(224, 256, "Labels", obj_moveRewardBkg);
					moveCreate = false;
				}
			}
			if (rewardChoice[chosenItem] = 2) // Level Up Reward
			{
				pLevel += 1;
				pStrength += 10;
				pDefense += 10;
				playerMaxHP += 5;
				playerHP += 5;
				audio_play_sound(snd_collectItem, 0, 0);
			}
			if (rewardChoice[chosenItem] = 3) // Move Recovery Reward
			{
				if (moveCreate)
				{
					rewardMenu = true;
					elixirMenu = true;
					instance_create_layer(256, 352, "Labels", obj_moveInfo1);
					instance_create_layer(768, 352, "Labels", obj_moveInfo2);
					instance_create_layer(256, 512, "Labels", obj_moveInfo3);
					instance_create_layer(768, 512, "Labels", obj_moveInfo4);
					instance_create_layer(224, 256, "Labels", obj_moveRewardBkg);
					moveCreate = false;
				}
			}
			if (rewardChoice[chosenItem] = 4) // Change Type Reward
			{
				if (typeCreate)
				{
					rewardMenu = true;
					typeMenu = true;
					instance_create_layer(256, 288, "Labels", obj_typeSelectBasic);
					instance_create_layer(768, 288, "Labels", obj_typeSelectFire);
					instance_create_layer(256, 384, "Labels", obj_typeSelectWater);
					instance_create_layer(768, 384, "Labels", obj_typeSelectPlant);
					instance_create_layer(256, 480, "Labels", obj_typeSelectLightning);
					instance_create_layer(768, 480, "Labels", obj_typeSelectEarth);
					instance_create_layer(256, 576, "Labels", obj_typeSelectIce);
					instance_create_layer(768, 576, "Labels", obj_typeSelectWind);
					instance_create_layer(224, 160, "Labels", obj_typeRewardBkg);
					typeCreate = false;
				}
			}
			if (!rewardMenu)
			{
				moveCreate = true;
				typeCreate = true;
				confirm = false;
				doorClosed = false;
				select = false;
			}
		}
	}
}

if (nextFloor)
{
	doorClosed = true;
	postBattle = false;
	nextFloor = false;
	if (stage = 10 && room = TestingWorld)
	{
		show_debug_message("Yippeeeee");
		room = Win;
	}
	else
	{
		stage++;
		selectType = true;
		setReward = true;
		if (floorChoice = 1)
		aiType = nextType1;
		else aiType = nextType2;
		saveX = 0;
		saveY = 0;
		obj_playerWorld.x = 672;
		obj_playerWorld.y = 608;
		room_restart();
	}
}

if (room = TitleScreen || room = NinjaSelect)
musicRoom = 1;
if (room = TestingWorld || room = PlayerInfo || room = TestingBattle)
musicRoom = 2;
if (room = Win)
musicRoom = 3;

if (musicRoom = 1 && music != 1)
{
	audio_stop_sound(snd_gameMusic);
	audio_stop_sound(snd_endingScreen);
	audio_play_sound(snd_titleScreen, 0, 1);
	music = 1;
}
if (musicRoom = 2 && music != 2)
{
	audio_stop_sound(snd_endingScreen);
	audio_stop_sound(snd_titleScreen);
	audio_play_sound(snd_gameMusic, 0, 1);
	music = 2;
}
if (musicRoom = 3 && music != 3)
{
	audio_stop_sound(snd_titleScreen);
	audio_stop_sound(snd_gameMusic);
	audio_play_sound(snd_endingScreen, 0, 1);
	music = 3;
}
