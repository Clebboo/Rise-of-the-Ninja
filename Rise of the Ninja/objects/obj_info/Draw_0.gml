/// @description Insert description here
// You can write your code in this editor

draw_set_font(fnt_pixel);
draw_set_color(c_white);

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

barWidth=500;
draw_set_font(fnt_pixelBig);
draw_set_color(#969696) //player health bar
draw_rectangle(732, 122, 732+barWidth+20, 122+70, false);
draw_set_color(c_white);
draw_rectangle(742, 132, 742+barWidth, 132+50, false);
if (obj_game.playerHP > (obj_game.playerMaxHP/5))
draw_set_color(#07BE00);
else draw_set_color(#CC2928);
draw_rectangle(742, 132, 742+(obj_game.playerHP/obj_game.playerMaxHP)*barWidth, 132+50, false);
draw_set_color(c_white);
draw_set_halign(fa_right);
draw_text(1242, 202, "HP: " + string(obj_game.playerHP)+"/"+string(obj_game.playerMaxHP));
draw_set_halign(fa_left);

draw_text(750, 300, "Type: " + string(obj_game.typeNames[obj_game.pType]));
draw_text(750, 365, "Strength: " + string(obj_game.pLevel));
draw_text(750, 430, "Attack: " + string(obj_game.pStrength));
draw_text(750, 495, "Defense: " + string(obj_game.pDefense));