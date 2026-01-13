/// @description Insert description here
// You can write your code in this editor

if (obj_inventoryButton.open)
{
	draw_set_color(c_white);
	draw_set_font(fnt_pixel);
	draw_text(47, 157, "Cheap Sushi [" + string(obj_game.pItems[0][0]) + "]");
	draw_text(47, 317, "Good Sushi [" + string(obj_game.pItems[1][0]) + "]");
	draw_text(47, 477, "Super Sushi [" + string(obj_game.pItems[2][0]) + "]");
}