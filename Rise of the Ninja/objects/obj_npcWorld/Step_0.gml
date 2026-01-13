/// @description Insert description here
// You can write your code in this editor

if (obj_game.aiType = 0)
sprite_index = spr_ninjaDownIdleBasic;
if (obj_game.aiType = 1)
sprite_index = spr_ninjaDownIdleFire;
if (obj_game.aiType = 2)
sprite_index = spr_ninjaDownIdleWater;
if (obj_game.aiType = 3)
sprite_index = spr_ninjaDownIdlePlant;
if (obj_game.aiType = 4)
sprite_index = spr_ninjaDownIdleLightning;
if (obj_game.aiType = 5)
sprite_index = spr_ninjaDownIdleEarth;
if (obj_game.aiType = 6)
sprite_index = spr_ninjaDownIdleIce;
if (obj_game.aiType = 7)
sprite_index = spr_ninjaDownIdleWind;

if (obj_game.postBattle)
instance_destroy(self);