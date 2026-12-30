loot spawn ~ ~-0.5 ~ loot {"pools": [{"rolls": 1,"entries": [{"type": "minecraft:item","name": "minecraft:poisonous_potato","functions": [{"function": "minecraft:set_custom_data","tag": "{fathoms:{to_be_replaced:1b}}"},{"function": "minecraft:set_components","components": {"minecraft:item_model": "fathoms:empty"}}]}]}]}
data modify entity @n[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{fathoms:{to_be_replaced:1b}}}}}] Item set from entity @s item.components."minecraft:custom_data".fathoms.stored_item

data remove entity @s item.components."minecraft:custom_model_data".strings[1]
data remove entity @s item.components."minecraft:custom_data".fathoms.stored_item

execute if entity @s[tag=fathoms.block.chopping_block.name_tag] run kill @n[distance=..0.5,type=minecraft:text_display,tag=fathoms.block.chopping_block.name_tag]

function fathoms:block/chopping_block/interaction/set_state/clear_tags
tag @s add fathoms.block.chopping_block.empty

scoreboard players set #fathoms.has_changed_state fathoms.dummy 1

playsound fathoms:item.fish.flop block @a[distance=..16] ~ ~ ~ 1 1.5
particle minecraft:splash ~ ~-0.15 ~ 0.15 0 0.25 0 2