/// @description Insert description here
// You can write your code in this editor

randomize();

battle = false;
goToInfo = false;
doorClosed = true;
update = false;
stage = 0;
postBattle = false;
nextFloor = false;
saveX = 0;
saveY = 0;

type1 = 0;
type2 = 0;
type3 = 0;
checkType = false;
newType = 0;
levelCheck = false;
capReward = 0;

typeNames = ["Basic", "Fire", "Water", "Plant", "Lightning", "Earth", "Ice", "Wind"];

pType = 0; //0 - basic, 1 - fire, 2 - water, 3 - plant, 4 - lightning, 5 - earth, 6 - ice, 7 - wind
pItems = [[5, 10], [3, 30], [3, 50]]; // amount, healing
pAttacks = [[0, 40, 10, 10], [pType, 20, 10, 10], [0, 20, 20, 20], [0, 20, 20, 20], [0, 0, 0, 0], [0, 15, 100, 100]]; //type, power, remaining uses, max uses
pAttackNames = ["Slash", string(typeNames[pType])+ " Attack", "Punch", "Kick", "", "Last Effort"];
playerHP = 50;
playerMaxHP = 50;
pStrength = 20;
pDefense = 10;
pLevel = 2;

aiType = 0;
aiItems = [[0, 10], [0, 30], [0, 50]];
aiHP = 50;
aiMaxHP = 50;
aiStrength = 20;
aiDefense = 10;
aiLevel = 1;

floorChoice = 0;
selectType = true;
nextType1 = 0;
nextType2 = 0;

heal = false;
usedItem = 0;

replaceMove = false;
oldMove = -1;
newMove = [[0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]]; // fill with info from new move to replace another move
newMoveName = ["", "", ""];

weakMoves = [
[0, 30, 10, 10], [1, 30, 10, 10],
[2, 30, 10, 10], [3, 30, 10, 10],
[4, 30, 10, 10], [5, 30, 10, 10],
[6, 30, 10, 10], [7, 30, 10, 10],

[0, 40, 10, 10], [1, 40, 10, 10],
[2, 40, 10, 10], [3, 40, 10, 10],
[4, 40, 10, 10], [5, 40, 10, 10],
[6, 40, 10, 10], [7, 40, 10, 10]
];
weakMoveNames = [
"Karate Chop", "Fire Spin", "Bubble", "Vine Whip", "Spark", "Mud Shot", "Powder Snow", "Gust", 
"Low Sweep", "Flame Burst", "Water Whip", "Grass Knot", "Discharge", "Rock Blast", "Ice Shard", "Air Slash"]
medMoves = [
[0, 50, 5, 5], [1, 50, 5, 5],
[2, 50, 5, 5], [3, 50, 5, 5],
[4, 50, 5, 5], [5, 50, 5, 5],
[6, 50, 5, 5], [7, 50, 5, 5],

[0, 60, 5, 5], [1, 60, 5, 5],
[2, 60, 5, 5], [3, 60, 5, 5],
[4, 60, 5, 5], [5, 60, 5, 5],
[6, 60, 5, 5], [7, 60, 5, 5]
];
medMoveNames = [
"Mach Punch", "Searing Shot", "Whirlpool", "Seed Bomb", "Shock Wave", "Rock Slide", "Ice Beam", "Airstream", 
"Jump Kick", "Flamethrower", "Water Shuriken", "Leaf Blade", "Bolt Strike", "Stone Edge", "Avalanche", "Aeroblast"]
strongMoves = [
[0, 70, 2, 2], [1, 70, 2, 2],
[2, 70, 2, 2], [3, 70, 2, 2],
[4, 70, 2, 2], [5, 70, 2, 2],
[6, 70, 2, 2], [7, 70, 2, 2],

[0, 80, 2, 2], [1, 80, 2, 2],
[2, 80, 2, 2], [3, 80, 2, 2],
[4, 80, 2, 2], [5, 80, 2, 2],
[6, 80, 2, 2], [7, 80, 2, 2]
];
strongMoveNames = [
"Sneak Strike", "Fire Blast", "Hydro Cannon", "Petal Blizzard", "Thunderbolt", "Earthquake", "Blizzard", "Tornado", 
"Sacred Sword", "Inferno", "Waterfall", "Solar Beam", "Zap Storm", "Fissure", "Sheer Cold", "Hurricane"]

setReward = true;
rewardChoice = [1, 0, 0] //0 - healing, 1 - move, 2 - attack boost, 3 - move restore, 4 - type change
rewardNames = ["", "", ""];
select = false;
chosenItem = 0;
confirm = false;
rewardMenu = false;
elixirMenu = false;
typeMenu = false;
moveStrength = 0;
displayNewMove = false;

create = true;
moveCreate = true;
typeCreate = true;

chooseAIMove = true;
newAIMove = 0;
setAiStats = true;

musicRoom = 0;
music = 0;