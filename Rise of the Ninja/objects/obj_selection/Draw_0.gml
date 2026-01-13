/// @description Insert description here
// You can write your code in this editor

draw_set_font(fnt_pixelBig);
draw_set_color(c_white);
draw_set_halign(fa_center);

draw_text(224, 650, "Type: " + obj_game.typeNames[obj_game.type1]);
draw_text(704, 650, "Type: " + obj_game.typeNames[obj_game.type2]);
draw_text(1184, 650, "Type: " + obj_game.typeNames[obj_game.type3]);

draw_set_halign(fa_left);