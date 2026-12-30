scoreboard players set #fathoms.should_consume_item fathoms.dummy 1

playsound fathoms:block.aberration_idol.commit block @a[distance=..16] ~ ~ ~ 1
particle minecraft:squid_ink ^ ^ ^0.5 0 0 0 0.05 10
scoreboard players set @s fathoms.entity 100
data remove entity @s item.components."minecraft:custom_model_data".strings[1]
tag @s add fathoms.block.aberration_idol.committing

execute store result score #fathoms.essence.total fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.total
execute store result score #fathoms.essence.aberration fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.aberration
execute store result score #fathoms.essence.solstice fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.solstice
execute store result score #fathoms.essence.eclipse fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.eclipse
execute store result score #fathoms.essence.felicity fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.felicity
execute store result score #fathoms.essence.mass fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.mass
execute store result score #fathoms.essence.cunning fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.cunning
execute store result score #fathoms.essence.stamina fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.stamina
execute store result score #fathoms.essence.vibrance fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.vibrance
execute store result score #fathoms.essence.abyssal fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.abyssal

function fathoms:block/aberration_idol/ritual/candles/off

data modify entity @s item.components."minecraft:custom_data".fathoms.function_as_idol set value "fathoms:block/aberration_idol/ritual/invoke/invalid/as_idol"
data modify entity @s item.components."minecraft:custom_data".fathoms.function_as_player set value "fathoms:block/aberration_idol/ritual/invoke/invalid/as_player"
data modify entity @s item.components."minecraft:custom_data".fathoms.uuid set from storage fathoms:temp root.uuid

## Ocean
execute if score #fathoms.essence.total fathoms.dummy matches 2 if score #fathoms.essence.felicity fathoms.dummy matches 2 run return run function fathoms:block/aberration_idol/ritual/invoke/rite_of_fortune/prepare
execute if score #fathoms.essence.total fathoms.dummy matches 3 if score #fathoms.essence.solstice fathoms.dummy matches 0 if score #fathoms.essence.eclipse fathoms.dummy matches 1.. if score #fathoms.essence.felicity fathoms.dummy matches 1 if score #fathoms.essence.cunning fathoms.dummy matches 2 run return run function fathoms:block/aberration_idol/ritual/invoke/rain_dance/prepare
execute if score #fathoms.essence.total fathoms.dummy matches 2 if score #fathoms.essence.mass fathoms.dummy matches 2 run return run function fathoms:block/aberration_idol/ritual/invoke/charm_of_butchery/prepare
execute if score #fathoms.essence.total fathoms.dummy matches 3 if score #fathoms.essence.solstice fathoms.dummy matches 1.. if score #fathoms.essence.eclipse fathoms.dummy matches 0 if score #fathoms.essence.mass fathoms.dummy matches 1 if score #fathoms.essence.stamina fathoms.dummy matches 2 run return run function fathoms:block/aberration_idol/ritual/invoke/morph_steed/prepare

## Rocky Waters
execute if score #fathoms.essence.total fathoms.dummy matches 4 if score #fathoms.essence.solstice fathoms.dummy matches 1.. if score #fathoms.essence.eclipse fathoms.dummy matches 0 if score #fathoms.essence.felicity fathoms.dummy matches 2 if score #fathoms.essence.mass fathoms.dummy matches 1 if score #fathoms.essence.cunning fathoms.dummy matches 1 run return run function fathoms:block/aberration_idol/ritual/invoke/divine_gift/prepare
execute if score #fathoms.essence.total fathoms.dummy matches 4 if score #fathoms.essence.solstice fathoms.dummy matches 0 if score #fathoms.essence.eclipse fathoms.dummy matches 1.. if score #fathoms.essence.mass fathoms.dummy matches 2 if score #fathoms.essence.cunning fathoms.dummy matches 1 if score #fathoms.essence.stamina fathoms.dummy matches 1 run return run function fathoms:block/aberration_idol/ritual/invoke/conjure_beasts/prepare

## Other
execute if score #fathoms.essence.total fathoms.dummy matches 4 if score #fathoms.essence.mass fathoms.dummy matches 1 if score #fathoms.essence.mass fathoms.dummy matches 1 if score #fathoms.essence.cunning fathoms.dummy matches 1 if score #fathoms.essence.mystique fathoms.dummy matches 1 run return run function fathoms:block/aberration_idol/ritual/invoke/bad_decision/prepare