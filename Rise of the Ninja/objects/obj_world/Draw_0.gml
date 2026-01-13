/// @description Insert description here
// You can write your code in this editor

draw_set_font(fnt_pixel);
draw_set_color(c_black);
draw_set_halign(fa_center);
draw_text(704, 10, "Floor: " + string(obj_game.stage) + " / 10");
draw_text(704, 55, "[Shift]\nto interact");
draw_set_color(c_white);
draw_set_halign(fa_left);

if (obj_game.postBattle && obj_game.stage < 10)
{
	draw_set_halign(fa_center);
	draw_text(420, 130, obj_game.typeNames[obj_game.nextType1]);
	draw_text(1000, 130, obj_game.typeNames[obj_game.nextType2]);
	draw_set_halign(fa_left);
	
	if (obj_game.select && !obj_game.rewardMenu)
	{
		draw_set_font(fnt_pixelBig);
		draw_set_halign(fa_center);
		draw_text(710, 490, "Yes");
		draw_text(710, 586, "No");
		draw_text(710, 350, "Get \n" + obj_game.rewardNames[obj_game.chosenItem] + "?");
		draw_set_halign(fa_left);
		if (obj_game.displayNewMove)
		{
			draw_set_font(fnt_pixel);
			draw_text(522, 160, obj_game.newMoveName[obj_game.chosenItem] + " \n" + string(obj_game.newMove[obj_game.chosenItem][1]) + "  " + string(obj_game.newMove[obj_game.chosenItem][2])+"/"+string(obj_game.newMove[obj_game.chosenItem][3]));
			draw_set_halign(fa_right);
			draw_text(886, 160, "\n" + obj_game.typeNames[obj_game.newMove[obj_game.chosenItem][0]]);
			draw_set_halign(fa_left);
		}
	}
	if (obj_game.replaceMove)
	{
		draw_set_font(fnt_pixel);
		draw_text(264, 350, obj_game.pAttackNames[0] + " \n" + string(obj_game.pAttacks[0][1]) + "  " + string(obj_game.pAttacks[0][2])+"/"+string(obj_game.pAttacks[0][3]));
		draw_text(780, 350, obj_game.pAttackNames[1] + " \n" + string(obj_game.pAttacks[1][1]) + "  " + string(obj_game.pAttacks[1][2])+"/"+string(obj_game.pAttacks[1][3]));
		draw_text(264, 510, obj_game.pAttackNames[2] + " \n" + string(obj_game.pAttacks[2][1]) + "  " + string(obj_game.pAttacks[2][2])+"/"+string(obj_game.pAttacks[2][3]));
		draw_text(780, 510, obj_game.pAttackNames[3] + " \n" + string(obj_game.pAttacks[3][1]) + "  " + string(obj_game.pAttacks[3][2])+"/"+string(obj_game.pAttacks[3][3]));
		
		draw_set_halign(fa_right);
		draw_text(630, 352, "\n" + obj_game.typeNames[obj_game.pAttacks[0][0]]);
		draw_text(1142, 352, "\n" + obj_game.typeNames[obj_game.pAttacks[1][0]]);
		draw_text(630, 512, "\n" + obj_game.typeNames[obj_game.pAttacks[2][0]]);
		draw_text(1142, 512, "\n" + obj_game.typeNames[obj_game.pAttacks[3][0]]);
		
		draw_set_halign(fa_left);
		draw_set_font(fnt_pixelBig);
		draw_set_halign(fa_center);
		draw_text(704, 280, "Select a Move to Replace");
		draw_set_halign(fa_left);
	}
	if (obj_game.elixirMenu)
	{
		draw_set_font(fnt_pixel);
		draw_text(264, 350, obj_game.pAttackNames[0] + " \n" + string(obj_game.pAttacks[0][1]) + "  " + string(obj_game.pAttacks[0][2])+"/"+string(obj_game.pAttacks[0][3]));
		draw_text(780, 350, obj_game.pAttackNames[1] + " \n" + string(obj_game.pAttacks[1][1]) + "  " + string(obj_game.pAttacks[1][2])+"/"+string(obj_game.pAttacks[1][3]));
		draw_text(264, 510, obj_game.pAttackNames[2] + " \n" + string(obj_game.pAttacks[2][1]) + "  " + string(obj_game.pAttacks[2][2])+"/"+string(obj_game.pAttacks[2][3]));
		draw_text(780, 510, obj_game.pAttackNames[3] + " \n" + string(obj_game.pAttacks[3][1]) + "  " + string(obj_game.pAttacks[3][2])+"/"+string(obj_game.pAttacks[3][3]));
		
		draw_set_halign(fa_right);
		draw_text(630, 352, "\n" + obj_game.typeNames[obj_game.pAttacks[0][0]]);
		draw_text(1142, 352, "\n" + obj_game.typeNames[obj_game.pAttacks[1][0]]);
		draw_text(630, 512, "\n" + obj_game.typeNames[obj_game.pAttacks[2][0]]);
		draw_text(1142, 512, "\n" + obj_game.typeNames[obj_game.pAttacks[3][0]]);
		
		draw_set_font(fnt_pixelBig);
		draw_set_halign(fa_center);
		draw_text(704, 280, "Select a Move to Recover");
		draw_set_halign(fa_left);
	}
	if (obj_game.typeMenu)
	{
		draw_set_font(fnt_pixelBig);
		draw_set_halign(fa_center);
		draw_text(448, 298, "Basic");
		draw_text(960, 298, "Fire");
		draw_text(448, 394, "Water");
		draw_text(960, 394, "Plant");
		draw_text(448, 490, "Lightning");
		draw_text(960, 490, "Earth");
		draw_text(448, 586, "Ice");
		draw_text(960, 586, "Wind");
		draw_text(704, 172, "Select an Element to Master");
		draw_set_halign(fa_left);
	}
}