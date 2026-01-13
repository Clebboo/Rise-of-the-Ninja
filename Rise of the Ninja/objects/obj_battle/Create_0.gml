/// @description Insert description here
// You can write your code in this editor

critChance = 19; // select random number in range, if =0 then crit
critMult = 2.0; // critical hit multiplier
stab = 1.5; // if type of move = type of attack, apply multiplier

pMove = 0;
aiMove = 0;
prevMove = 0; // 1 - player, 2 - AI
nextAttack = 0;
tempHP = 0;
turn = 0; //0 - player chooses move, 1 - hits traded
healing = false;
healStrength = 0;
pDefeat = false;
aiDefeat = false;
endBattle = false;
alarmSet = true;

obj_game.aiHP = obj_game.aiMaxHP;

//type advantages
advantage = 
[[1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0, 1.0], // basic
[1.0, 0.5, 0.5, 2.0, 1.0, 0.5, 2.0, 0.5], // fire
[1.0, 2.0, 0.5, 0.5, 1.0, 2.0, 0.5, 1.0], // water
[1.0, 0.5, 2.0, 0.5, 1.0, 2.0, 2.0, 1.0], // plant
[1.0, 1.0, 2.0, 0.5, 0.5, 1.0, 1.0, 2.0], // lighting
[1.0, 2.0, 1.0, 1.0, 2.0, 0.5, 0.5, 1.0], // earth
[1.0, 0.5, 0.5, 2.0, 1.0, 2.0, 0.5, 1.0], // ice
[1.0, 2.0, 1.0, 2.0, 0.5, 1.0, 1.0, 0.5]] // wind

crit = false;
supereffective = false;
ineffective = false;