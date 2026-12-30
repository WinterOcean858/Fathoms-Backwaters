scoreboard players set #fathoms.opened fathoms.dummy 0
scoreboard players set #fathoms.drop_gastronomicon fathoms.dummy 0

execute on target run function fathoms:block/coffer/interaction/as_player
execute if predicate thallium:random_chance/5 run scoreboard players set #fathoms.drop_gastronomicon fathoms.dummy 1

execute as @n[type=minecraft:item_display,tag=fathoms.block.coffer] run function fathoms:block/coffer/open/check

execute on target if score #fathoms.opened fathoms.dummy matches 1 run function fathoms:block/coffer/open/as_player
execute if score #fathoms.opened fathoms.dummy matches 1 run tag @s add fathoms.block.coffer.opening

data remove entity @s interaction