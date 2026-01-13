/// @description Insert description here
// You can write your code in this editor

if (!obj_inventoryButton.open && !obj_game.select)
{
	key_left = keyboard_check(ord("A")); //controls
	key_right = keyboard_check(ord("D"));
	key_up = keyboard_check(ord("W"));
	key_down = keyboard_check(ord("S"));
}
else
{
	key_left = 0
	key_right = 0
	key_up = 0
	key_down = 0
}

xDir = key_right-key_left; //setting direction
yDir = key_down-key_up;

hsp = xDir*moveSpd; //setting speed
vsp = yDir*moveSpd;

if (place_meeting(x+hsp+10*xDir, y, obj_wall)) //collision
hsp = 0;
if (place_meeting(x, y+vsp, obj_wall) || (place_meeting(x, y+vsp, obj_door) && obj_game.doorClosed))
vsp = 0;

if (!obj_inventoryButton.open && !obj_game.select)
{
	x+=hsp;
	y+=vsp;
}

if (xDir != 0)
{
	xFace = xDir;
	if (yDir = 0 && xDir != 0)
	priorityFace = 1;
}
if (yDir != 0)
{
	yFace = yDir;
	if (xDir = 0 && yDir != 0)
	priorityFace = 0;
}

if (distance_to_object(obj_npcWorld) < 50 && keyboard_check_pressed(vk_shift) && !obj_inventoryButton.open)
{
	game.battle = true;
}

//Animations

image_speed = 1;
if (obj_game.pType = 0)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdleBasic;
			else
			sprite_index = spr_ninjaDownWalkBasic;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdleBasic;
			else
			sprite_index = spr_ninjaUpWalkBasic;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdleBasic;
			else
			sprite_index = spr_ninjaRightWalkBasic;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdleBasic;
			else
			sprite_index = spr_ninjaLeftWalkBasic;
		}
	}
}
if (obj_game.pType = 1)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdleFire;
			else
			sprite_index = spr_ninjaDownWalkFire;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdleFire;
			else
			sprite_index = spr_ninjaUpWalkFire;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdleFire;
			else
			sprite_index = spr_ninjaRightWalkFire;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdleFire;
			else
			sprite_index = spr_ninjaLeftWalkFire;
		}
	}
}
if (obj_game.pType = 2)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdleWater;
			else
			sprite_index = spr_ninjaDownWalkWater;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdleWater;
			else
			sprite_index = spr_ninjaUpWalkWater;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdleWater;
			else
			sprite_index = spr_ninjaRightWalkWater;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdleWater;
			else
			sprite_index = spr_ninjaLeftWalkWater;
		}
	}
}
if (obj_game.pType = 3)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdlePlant;
			else
			sprite_index = spr_ninjaDownWalkPlant;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdlePlant;
			else
			sprite_index = spr_ninjaUpWalkPlant;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdlePlant;
			else
			sprite_index = spr_ninjaRightWalkPlant;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdlePlant;
			else
			sprite_index = spr_ninjaLeftWalkPlant;
		}
	}
}
if (obj_game.pType = 4)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdleLightning;
			else
			sprite_index = spr_ninjaDownWalkLightning;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdleLightning;
			else
			sprite_index = spr_ninjaUpWalkLightning;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdleLightning;
			else
			sprite_index = spr_ninjaRightWalkLightning;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdleLightning;
			else
			sprite_index = spr_ninjaLeftWalkLightning;
		}
	}
}
if (obj_game.pType = 5)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdleEarth;
			else
			sprite_index = spr_ninjaDownWalkEarth;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdleEarth;
			else
			sprite_index = spr_ninjaUpWalkEarth;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdleEarth;
			else
			sprite_index = spr_ninjaRightWalkEarth;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdleEarth;
			else
			sprite_index = spr_ninjaLeftWalkEarth;
		}
	}
}
if (obj_game.pType = 6)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdleIce;
			else
			sprite_index = spr_ninjaDownWalkIce;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdleIce;
			else
			sprite_index = spr_ninjaUpWalkIce;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdleIce;
			else
			sprite_index = spr_ninjaRightWalkIce;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdleIce;
			else
			sprite_index = spr_ninjaLeftWalkIce;
		}
	}
}
if (obj_game.pType = 7)
{
	if (priorityFace = 0)
	{
		if (yFace > 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaDownIdleWind;
			else
			sprite_index = spr_ninjaDownWalkWind;
		}
		if (yFace < 0)
		{
			if (vsp = 0)
			sprite_index = spr_ninjaUpIdleWind;
			else
			sprite_index = spr_ninjaUpWalkWind;
		}
	}
	if (priorityFace = 1)
	{
		if (xFace > 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaRightIdleWind;
			else
			sprite_index = spr_ninjaRightWalkWind;
		}
		if (xFace < 0)
		{
			if (hsp = 0)
			sprite_index = spr_ninjaLeftIdleWind;
			else
			sprite_index = spr_ninjaLeftWalkWind;
		}
	}
}