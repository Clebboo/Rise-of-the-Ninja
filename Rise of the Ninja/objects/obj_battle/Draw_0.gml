barWidth=500;
draw_set_font(fnt_pixelBig);
draw_set_color(#969696) //player health bar
draw_rectangle(740, 420, 740+barWidth+20, 420+70, false);
draw_set_color(c_white);
draw_rectangle(750, 430, 750+barWidth, 430+50, false);
if (obj_game.playerHP > (obj_game.playerMaxHP/5))
draw_set_color(#07BE00);
else draw_set_color(#CC2928);
draw_rectangle(750, 430, 750+(obj_game.playerHP/obj_game.playerMaxHP)*barWidth, 430+50, false);
draw_set_color(c_white);
draw_text(750, 500, string(obj_game.typeNames[obj_game.pType]));
draw_text(750, 370, "Strength: " + string(obj_game.pLevel));
draw_set_halign(fa_right);
draw_text(1250, 500, string(floor(obj_game.playerHP))+"/"+string(obj_game.playerMaxHP));
draw_set_halign(fa_left);

draw_set_color(#969696) //AI health bar
draw_rectangle(90, 60, 90+barWidth+20, 60+70, false);
draw_set_color(c_white);
draw_rectangle(100, 70, 100+barWidth, 70+50, false);
if (obj_game.aiHP > (obj_game.aiMaxHP/5))
draw_set_color(#07BE00);
else draw_set_color(#CC2928);
draw_rectangle(100, 70, 100+(obj_game.aiHP/obj_game.aiMaxHP)*barWidth, 70+50, false);
draw_set_color(c_white);
draw_text(100, 140, string(obj_game.typeNames[obj_game.aiType]));
draw_text(100, 10, "Strength: " + string(obj_game.aiLevel));
/*draw_set_halign(fa_right);
draw_text(600, 140, string(obj_game.aiHP)+"/"+string(obj_game.aiMaxHP));
draw_set_halign(fa_left);*/

if (turn = 1)
{
	draw_set_color(c_black);
	if (nextAttack = 1 && !healing)
	{
		if (prevMove = 1 && pMove != 4)
		draw_text(200, 590, "You used " + string(obj_game.pAttackNames[pMove]) + "!");
		if (prevMove = 2)
		draw_text(200, 590, "Enemy used " + string(obj_game.aiAttackNames[aiMove]) + "!");
		if (supereffective)
		draw_text(200, 650, "It was super effective!");
		else if (ineffective)
		draw_text(200, 650, "It wasn't very effective...");
		if (crit)
		draw_text(200, 710, "It was a Critical Hit!");
	}
	if (nextAttack = 3)
	{
		if (prevMove = 2 && pMove != 4)
		draw_text(200, 590, "You used " + string(obj_game.pAttackNames[pMove]) + "!");
		if (prevMove = 1)
		draw_text(200, 590, "Enemy used " + string(obj_game.aiAttackNames[aiMove]) + "!");
		if (supereffective)
		draw_text(200, 650, "It was super effective!");
		else if (ineffective)
		draw_text(200, 650, "It wasn't very effective...");
		if (crit)
		draw_text(200, 710, "It was a Critical Hit!");
	}
}

draw_set_font(fnt_pixel)
if (aiDefeat)
draw_text(150, 650, "Enemy has been defeated, you have won the battle!");

if (pDefeat)
draw_text(150, 650, "You have been defeated, you have lost the battle...");

draw_set_color(c_white)