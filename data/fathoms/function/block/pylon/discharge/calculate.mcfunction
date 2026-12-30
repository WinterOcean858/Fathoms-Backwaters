scoreboard players set #fathoms.temp fathoms.dummy 100
execute at @s if predicate thallium:location_check/fluid/water run scoreboard players add #fathoms.temp fathoms.dummy 50
execute if items entity @s armor.head #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 40
execute if items entity @s armor.chest #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 40
execute if items entity @s armor.legs #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 40
execute if items entity @s armor.feet #fathoms:electricity_resistant_armor run scoreboard players remove #fathoms.temp fathoms.dummy 40
execute if items entity @s armor.* #fathoms:chainmail_armor run scoreboard players remove #fathoms.temp fathoms.dummy 20
execute if items entity @s armor.head #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 20
execute if items entity @s armor.chest #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 20
execute if items entity @s armor.legs #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 20
execute if items entity @s armor.feet #fathoms:electricity_conductive_armor run scoreboard players add #fathoms.temp fathoms.dummy 20

execute at @s run particle minecraft:firework ~ ~1 ~ 0.15 0.15 0.15 0.1 3

execute if score #fathoms.temp fathoms.dummy matches ..9 run scoreboard players set #fathoms.temp fathoms.dummy 10
execute if score #fathoms.temp fathoms.dummy matches ..10 run advancement grant @s only fathoms:nautical/absorb_pylon_shock
execute store result storage fathoms:temp root.value int 0.1 run scoreboard players get #fathoms.temp fathoms.dummy
function fathoms:block/pylon/discharge/macro with storage fathoms:temp root