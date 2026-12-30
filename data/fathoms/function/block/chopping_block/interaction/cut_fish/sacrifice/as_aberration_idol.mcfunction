scoreboard players set #fathoms.essence.total fathoms.dummy 0
scoreboard players set #fathoms.essence.aberration fathoms.dummy 0
scoreboard players set #fathoms.essence.solstice fathoms.dummy 0
scoreboard players set #fathoms.essence.eclipse fathoms.dummy 0
scoreboard players set #fathoms.essence.felicity fathoms.dummy 0
scoreboard players set #fathoms.essence.mass fathoms.dummy 0
scoreboard players set #fathoms.essence.cunning fathoms.dummy 0
scoreboard players set #fathoms.essence.abyssal fathoms.dummy 0

execute store result score #fathoms.essence.total fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.total

data modify storage fathoms:temp root.coordinates.end_x set from entity @s Pos[0]
data modify storage fathoms:temp root.coordinates.end_y set from entity @s Pos[1]
data modify storage fathoms:temp root.coordinates.end_z set from entity @s Pos[2]

function fathoms:block/chopping_block/interaction/cut_fish/sacrifice/apply/start with storage fathoms:temp root.coordinates

execute store result entity @s item.components."minecraft:custom_data".fathoms.essences.total int 1 run scoreboard players get #fathoms.essence.total fathoms.dummy