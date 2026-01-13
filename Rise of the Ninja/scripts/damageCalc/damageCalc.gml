
function damageCalc(_move, _opponent){
var f = _opponent; //1 - AI takes damage, 2 - player takes damage
damage = 0;
obj_battle.crit = false;
obj_battle.supereffective = false;
obj_battle.ineffective = false;
if (f = 1)
{
	show_debug_message("Player Damage");
	damage = floor(floor((floor(((2*obj_game.pLevel)/5)+2)*obj_game.pAttacks[_move][1]*obj_game.pStrength)/obj_game.aiDefense)/10)
	if (damage < 1 && _move < 4)
	damage = 1;
	show_debug_message(damage);
	if (irandom(obj_battle.critChance) == 0)
	{
		damage = damage*obj_battle.critMult;
		obj_battle.crit = true;
	}
	show_debug_message(damage);
	damage = floor((damage*(100-irandom(15)))/100);
	show_debug_message(damage);
	if (obj_game.pType == obj_game.pAttacks[_move][0])
	damage = damage*obj_battle.stab;
	show_debug_message(damage);
	damage = floor(damage*obj_battle.advantage[obj_game.pAttacks[_move][0]][obj_game.aiType]);
	if (obj_battle.advantage[obj_game.pAttacks[_move][0]][obj_game.aiType] > 1)
	obj_battle.supereffective = true;
	else if (obj_battle.advantage[obj_game.pAttacks[_move][0]][obj_game.aiType] < 1)
	obj_battle.ineffective = true;
	show_debug_message(damage);
	if (_move < 4)
	obj_game.pAttacks[_move][2]--;
}

else if (f = 2)
{
	show_debug_message("AI Damage")
	show_debug_message(obj_game.aiAttacks[_move][1]);
	damage = floor(floor((floor(((2*obj_game.aiLevel)/5)+2)*obj_game.aiAttacks[_move][1]*obj_game.aiStrength)/obj_game.pDefense)/10)
	if (damage < 1 && _move < 4)
	damage = 1;
	show_debug_message(damage);
	if (irandom(obj_battle.critChance) == 0)
	{
		damage = damage*obj_battle.critMult;
		obj_battle.crit = true;
	}
	show_debug_message(damage);
	damage = floor((damage*(100-irandom(15)))/100);
	show_debug_message(damage);
	if (obj_game.aiType == obj_game.aiAttacks[_move][0])
	damage = damage*obj_battle.stab;
	show_debug_message(damage);
	damage = floor(damage*obj_battle.advantage[obj_game.aiAttacks[_move][0]][obj_game.pType]);
	if (obj_battle.advantage[obj_game.aiAttacks[_move][0]][obj_game.pType] > 1)
	obj_battle.supereffective = true;
	else if (obj_battle.advantage[obj_game.aiAttacks[_move][0]][obj_game.pType] < 1)
	obj_battle.ineffective = true;
	show_debug_message(damage);
	//obj_game.aiAttacks[move][2]--;
}
}