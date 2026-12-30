scoreboard players set #fathoms.temp fathoms.dummy 15
execute if items entity @s armor.head #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 2
execute if items entity @s armor.chest #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 2
execute if items entity @s armor.legs #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 2
execute if items entity @s armor.feet #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 2
execute if items entity @s armor.head #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 3
execute if items entity @s armor.chest #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 3
execute if items entity @s armor.legs #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 3
execute if items entity @s armor.feet #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 3

execute if score #fathoms.temp fathoms.dummy matches ..9 run scoreboard players set #fathoms.temp fathoms.dummy 10
execute store result storage fathoms:temp root.value int 0.1 run scoreboard players get #fathoms.temp fathoms.dummy
function fathoms:entity/augur/discharge/shock/macro with storage fathoms:temp root