tag @s remove fathoms.block.aberration_idol.committing

execute store result score #fathoms.essence.aberration fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.aberration

scoreboard players set #fathoms.success fathoms.dummy 1

tag @s remove fathoms.block.aberration_idol.active_effect
data remove entity @s data.fathoms.ritual

$execute if data entity @s item.components."minecraft:custom_data".fathoms{player_function_runs_first:true} as @p[nbt={UUID:$(uuid)}] at @s run function $(function_as_player)
$function $(function_as_idol)
$execute unless data entity @s item.components."minecraft:custom_data".fathoms{player_function_runs_first:true} as @p[nbt={UUID:$(uuid)}] at @s run function $(function_as_player)
$execute if score #fathoms.success fathoms.dummy matches 1.. as @p[nbt={UUID:$(uuid)}] run function fathoms:block/aberration_idol/ritual/as_player

data remove entity @s[tag=!fathoms.block.aberration_idol.active_effect] item.components."minecraft:custom_model_data".flags
data remove entity @s item.components."minecraft:custom_data".fathoms.player_function_runs_first

data remove entity @s item.components."minecraft:custom_data".fathoms

function fathoms:block/aberration_idol/ritual/candles/on