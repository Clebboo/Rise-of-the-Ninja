// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function aiMoveSelect(){
	adCnt = 0;
	disCnt = 0;
	moveInfo = [[0, 1], [0, 1], [0, 1], [0, 1]];
	highStr = 0;
	selectedMove = 0;
	effCheck = false;
	show_debug_message("AI Move Select");
	for (i=0; i<4; i++)
	{
		if (obj_battle.advantage[obj_game.aiAttacks[i][0]][obj_game.pType] > 1)
		{
			adCnt++;
			moveInfo[i][1] = 2;
		}
		if (obj_battle.advantage[obj_game.aiAttacks[i][0]][obj_game.pType] < 1)
		{
			disCnt++;
			moveInfo[i][1] = 0;
		}
		moveInfo[i][0] = obj_game.aiAttacks[i][1];
	}
	show_debug_message(adCnt);
	show_debug_message(disCnt);
	if (adCnt > 0 && irandom(4) > 0) // 80%
	{
		for (i=0; i<4; i++)
		{
			if (moveInfo[i][1] == 2 && moveInfo[i][0] > highStr)
			{
				highStr = moveInfo[i][0];
				selectedMove = i;
			}
		}
		show_debug_message("Strong Supereffective");
	}
	else if (disCnt < 4 && irandom(9) > 2) // 70%
	{
		for (i=0; i<4; i++)
		{
			if (moveInfo[i][1] > 0 && moveInfo[i][0] > highStr)
			{
				highStr = moveInfo[i][0];
				selectedMove = i;
			}
		}
		show_debug_message("Strong Effective");
	}
	else if (irandom(1) != 0) // 50%
	{
		while (!effCheck)
		{
			randMove = irandom(3);
			if (moveInfo[randMove][1] > 0)
			{
				effCheck = true;
				selectedMove = randMove;
			}
		}
		show_debug_message("Random Effective");
	}
	else 
	{
		selectedMove = irandom(3);
		show_debug_message("Random");
	}
	return selectedMove;
}