/// @description Insert description here
// You can write your code in this editor

draw_set_font(fnt_pixel);
draw_set_color(c_white);

if (global.itemSelect && obj_battle.turn = 0)
{
	draw_text(143, 655, "Cheap Sushi [" + string(obj_game.pItems[0][0]) + "]");
	draw_text(559, 655, "Good Sushi [" + string(obj_game.pItems[1][0]) + "]");
	draw_text(975, 655, "Super Sushi [" + string(obj_game.pItems[2][0]) + "]");
}