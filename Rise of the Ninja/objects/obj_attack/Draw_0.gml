draw_set_font(fnt_pixel);
draw_set_color(c_white);

if (global.moveSelect && obj_battle.turn = 0)
{
	draw_text(244, 590, obj_game.pAttackNames[0] + " \n" + string(obj_game.pAttacks[0][1]) + "  " + string(obj_game.pAttacks[0][2])+"/"+string(obj_game.pAttacks[0][3]));
	draw_text(820, 590, obj_game.pAttackNames[1] + " \n" + string(obj_game.pAttacks[1][1]) + "  " + string(obj_game.pAttacks[1][2])+"/"+string(obj_game.pAttacks[1][3]));
	draw_text(244, 690, obj_game.pAttackNames[2] + " \n" + string(obj_game.pAttacks[2][1]) + "  " + string(obj_game.pAttacks[2][2])+"/"+string(obj_game.pAttacks[2][3]));
	draw_text(820, 690, obj_game.pAttackNames[3] + " \n" + string(obj_game.pAttacks[3][1]) + "  " + string(obj_game.pAttacks[3][2])+"/"+string(obj_game.pAttacks[3][3]));
	draw_set_halign(fa_right);
	draw_text(598, 590, "\n" + obj_game.typeNames[obj_game.pAttacks[0][0]]);
	draw_text(1174, 590, "\n" + obj_game.typeNames[obj_game.pAttacks[1][0]]);
	draw_text(598, 690, "\n" + obj_game.typeNames[obj_game.pAttacks[2][0]]);
	draw_text(1174, 690, "\n" + obj_game.typeNames[obj_game.pAttacks[3][0]]);
	draw_set_halign(fa_left);
}