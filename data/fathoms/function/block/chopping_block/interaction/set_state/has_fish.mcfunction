$data modify entity @s item.components."minecraft:custom_model_data".strings append value $(id)
execute unless score #fathoms.quick_replace fathoms.dummy matches 1 run data modify entity @s item.components."minecraft:custom_data".fathoms.stored_item set from storage fathoms:temp root.item
execute if score #fathoms.quick_replace fathoms.dummy matches 1 run data modify entity @s item.components."minecraft:custom_data".fathoms.stored_item set from storage fathoms:temp root.offhand_item
data modify entity @s item.components."minecraft:custom_data".fathoms.stored_item.count set value 1

tag @s remove fathoms.block.chopping_block.empty
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish{essences:["aberration"]} run tag @s add fathoms.block.chopping_block.has_aberration
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish{tough_shell:1b} run tag @s add fathoms.block.chopping_block.tough_shell
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish{gilded:1b} run tag @s add fathoms.block.chopping_block.has_gilded_fish
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms{id:"unbound_caesarmaw"} run tag @s add fathoms.block.chopping_block.has_unbound_caesarmaw
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_name" summon minecraft:text_display run function fathoms:block/chopping_block/interaction/set_state/name_tag
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_name" run tag @s add fathoms.block.chopping_block.name_tag
tag @s add fathoms.block.chopping_block.has_fish

scoreboard players set #fathoms.has_changed_state fathoms.dummy 1
execute unless score #fathoms.quick_replace fathoms.dummy matches 1 run scoreboard players set #fathoms.should_consume_item fathoms.dummy 1

playsound fathoms:item.fish.flop block @a[distance=..16]
particle minecraft:splash ~ ~-0.15 ~ 0.15 0 0.25 0 2