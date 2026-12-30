execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish{essences:["cunning"]} store result entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish.xp int 2 run data get entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish.xp
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish{essences:["aberration"]} store result entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish.xp int 5 run data get entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish.xp

execute unless data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish.chopping_block_function run data modify entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish.chopping_block_function set value "none"
execute unless score #fathoms.should_cut_fish fathoms.dummy matches 3 run function fathoms:block/chopping_block/interaction/cut_fish/macro with entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish

execute if score #fathoms.should_cut_fish fathoms.dummy matches 1 run playsound fathoms:item.fish.chop block @a[distance=..16]
execute if score #fathoms.should_cut_fish fathoms.dummy matches 2 run playsound fathoms:item.fish.cut block @a[distance=..16]

execute if score #fathoms.should_cut_fish fathoms.dummy matches 2.. unless entity @s[tag=fathoms.block.chopping_block.has_aberration] run particle minecraft:item{item:{id:"minecraft:poisonous_potato",components:{"minecraft:item_model":"fathoms:raw_fish"}}} ~ ~-0.25 ~ 0 0 0 0.05 10
execute if score #fathoms.should_cut_fish fathoms.dummy matches 2.. if entity @s[tag=fathoms.block.chopping_block.has_aberration] run particle minecraft:item{item:{id:"minecraft:poisonous_potato",components:{"minecraft:item_model":"fathoms:aberrated_raw_fish"}}} ~ ~-0.25 ~ 0 0 0 0.05 10
execute if score #fathoms.should_cut_fish fathoms.dummy matches 1 unless entity @s[tag=fathoms.block.chopping_block.has_aberration] run particle minecraft:item{item:{id:"minecraft:poisonous_potato",components:{"minecraft:item_model":"fathoms:raw_fish"}}} ~ ~-0.25 ~ 0 0 0 0.15 10
execute if score #fathoms.should_cut_fish fathoms.dummy matches 1 if entity @s[tag=fathoms.block.chopping_block.has_aberration] run particle minecraft:item{item:{id:"minecraft:poisonous_potato",components:{"minecraft:item_model":"fathoms:aberrated_raw_fish"}}} ~ ~-0.25 ~ 0 0 0 0.15 10
particle minecraft:splash ~ ~-0.15 ~ 0.15 0 0.25 0 2

execute if score #fathoms.should_cut_fish fathoms.dummy matches 3 run function fathoms:block/chopping_block/interaction/cut_fish/sacrifice/start

data remove entity @s item.components."minecraft:custom_model_data".strings[1]
data remove entity @s item.components."minecraft:custom_data".fathoms.stored_item

execute if entity @s[tag=fathoms.block.chopping_block.has_fish] run scoreboard players set #fathoms.fish_cut fathoms.dummy 1
execute if entity @s[tag=fathoms.block.chopping_block.has_aberration] run scoreboard players set #fathoms.fish_cut fathoms.dummy 2

execute if entity @s[tag=fathoms.block.chopping_block.name_tag] run kill @n[distance=..0.5,type=minecraft:text_display,tag=fathoms.block.chopping_block.name_tag]

function fathoms:block/chopping_block/interaction/set_state/clear_tags
tag @s add fathoms.block.chopping_block.empty

scoreboard players set #fathoms.has_changed_state fathoms.dummy 1

execute unless data storage fathoms:temp root.offhand_item.components."minecraft:custom_data".fathoms.fish.chopping_block_loot_table run return fail
scoreboard players set #fathoms.quick_replace fathoms.dummy 1
function fathoms:block/chopping_block/interaction/set_state/has_fish with storage fathoms:temp root.offhand_item.components."minecraft:custom_data".fathoms