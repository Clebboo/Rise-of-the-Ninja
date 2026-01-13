/// @description Insert description here
// You can write your code in this editor

if (room = NinjaSelect)
{
	type1 = irandom(7);
	while (!checkType)
	{
		newType = irandom(7);
		if (newType != type1)
		{
			type2 = newType;
			checkType = true;
		}
	}
	checkType = false;
	while (!checkType)
	{
		newType = irandom(7);
		if (newType != type1 && newType != type2)
		{
			type3 = newType;
			checkType = true;
		}
	}
}

if (postBattle && doorClosed && room = TestingWorld)
{
	if (stage < 10)
	{
		instance_create_layer(352, 192, "Instances", obj_reward1);
		instance_create_layer(640, 192, "Instances", obj_reward2);
		instance_create_layer(928, 192, "Instances", obj_reward3);
	}
	else doorClosed = false;
}

if ((room != NinjaSelect && room != TitleScreen) && !update)
{
	pAttacks[1, 0] = pType;
	pAttackNames[1] = string(typeNames[pType])+ " Attack";
	update = true;
}

//aiAttacks[1, 0] = aiType;
//aiAttackNames[1] = string(typeNames[aiType])+ " Attack";

if (stage = 1)
{
	aiType = 0;
	aiAttacks = [[0, 30, 10, 10], [0, 20, 10, 10], [0, 20, 20, 20], [0, 20, 20, 20], [0, 0, 0, 0]];
	aiAttackNames = ["Uppercut", "Basic Attack", "Punch", "Kick"];
	/*aiHP = 50;
	aiMaxHP = 50;
	aiStrength = 10;
	aiDefense = 10;
	aiLevel = 5;*/
}

if (stage > 1 && stage < 4)
{
	while (chooseAIMove) // choose a medium basic move
	{
		newAIMove = irandom(15);
		if (weakMoves[newAIMove][0] = 0)
		{
			for (i=0; i<4; i++)
			aiAttacks[0][i] = weakMoves[newAIMove][i];
			aiAttackNames[0] = weakMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a weak basic move
	{
		newAIMove = irandom(15);
		if (weakMoves[newAIMove][0] = 0)
		{
			for (i=0; i<4; i++)
			aiAttacks[1][i] = weakMoves[newAIMove][i];
			aiAttackNames[1] = weakMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a weak move based on ai type
	{
		newAIMove = irandom(15);
		if (weakMoves[newAIMove][0] = aiType)
		{
			for (i=0; i<4; i++)
			aiAttacks[2][i] = weakMoves[newAIMove][i];
			aiAttackNames[2] = weakMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a random weak move
	{
		newAIMove = irandom(15);
		for (i=0; i<4; i++)
		aiAttacks[3][i] = weakMoves[newAIMove][i];
		aiAttackNames[3] = weakMoveNames[newAIMove];
		chooseAIMove = false;
	}
	chooseAIMove = true;
}

if (stage > 3 && stage < 7)
{
	while (chooseAIMove) // choose a weak basic move
	{
		newAIMove = irandom(15);
		if (weakMoves[newAIMove][0] = 0)
		{
			for (i=0; i<4; i++)
			aiAttacks[0][i] = weakMoves[newAIMove][i];
			aiAttackNames[0] = weakMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a medium basic move
	{
		newAIMove = irandom(15);
		if (medMoves[newAIMove][0] = 0)
		{
			for (i=0; i<4; i++)
			aiAttacks[1][i] = medMoves[newAIMove][i];
			aiAttackNames[1] = medMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a medium move based on ai type
	{
		newAIMove = irandom(15);
		if (medMoves[newAIMove][0] = aiType)
		{
			for (i=0; i<4; i++)
			aiAttacks[2][i] = medMoves[newAIMove][i];
			aiAttackNames[2] = medMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a random medium move
	{
		newAIMove = irandom(15);
		for (i=0; i<4; i++)
		aiAttacks[3][i] = medMoves[newAIMove][i];
		aiAttackNames[3] = medMoveNames[newAIMove];
		chooseAIMove = false;
	}
	chooseAIMove = true;
}

if (stage > 6 && stage < 10) // choose a medium basic move
{
	while (chooseAIMove) 
	{
		newAIMove = irandom(15);
		if (medMoves[newAIMove][0] = 0)
		{
			for (i=0; i<4; i++)
			aiAttacks[0][i] = medMoves[newAIMove][i];
			aiAttackNames[0] = medMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a medium move based on ai type
	{
		newAIMove = irandom(15);
		if (medMoves[newAIMove][0] = aiType)
		{
			for (i=0; i<4; i++)
			aiAttacks[1][i] = medMoves[newAIMove][i];
			aiAttackNames[1] = medMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a strong move based on ai type
	{
		newAIMove = irandom(15);
		if (strongMoves[newAIMove][0] = aiType)
		{
			for (i=0; i<4; i++)
			aiAttacks[2][i] = strongMoves[newAIMove][i];
			aiAttackNames[2] = strongMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a random strong move
	{
		newAIMove = irandom(15);
		for (i=0; i<4; i++)
		aiAttacks[3][i] = strongMoves[newAIMove][i];
		aiAttackNames[3] = strongMoveNames[newAIMove];
		chooseAIMove = false;
	}
	chooseAIMove = true;
}

if (stage = 10)
{
	while (chooseAIMove) // choose a strong basic move
	{
		newAIMove = irandom(15);
		if (strongMoves[newAIMove][0] = 0)
		{
			for (i=0; i<4; i++)
			aiAttacks[0][i] = strongMoves[newAIMove][i];
			aiAttackNames[0] = strongMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a strong move based on ai type
	{
		newAIMove = irandom(15);
		if (strongMoves[newAIMove][0] = aiType)
		{
			for (i=0; i<4; i++)
			aiAttacks[1][i] = strongMoves[newAIMove][i];
			aiAttackNames[1] = strongMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a strong move based on ai type
	{
		newAIMove = irandom(15);
		if (strongMoves[newAIMove][0] = aiType)
		{
			for (i=0; i<4; i++)
			aiAttacks[2][i] = strongMoves[newAIMove][i];
			aiAttackNames[2] = strongMoveNames[newAIMove];
			chooseAIMove = false;
		}
	}
	chooseAIMove = true;
	while (chooseAIMove) // choose a random strong move
	{
		newAIMove = irandom(15);
		for (i=0; i<4; i++)
		aiAttacks[3][i] = strongMoves[newAIMove][i];
		aiAttackNames[3] = strongMoveNames[newAIMove];
		chooseAIMove = false;
	}
	chooseAIMove = true;
}

if ((stage %2 = 0) && stage > 3 && setAiStats)
{
	aiLevel += 1;
	aiMaxHP = aiLevel*5 + 45;
	aiHP = aiMaxHP;
	aiStrength = aiLevel*5 + 15;
	aiDefense = aiLevel*5 + 5;
	setAiStats = false;
}