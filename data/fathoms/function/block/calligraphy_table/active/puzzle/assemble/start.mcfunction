execute unless data block ~ ~ ~ Items[{Slot:10b,count:1}] run function fathoms:block/calligraphy_table/active/puzzle/assemble/remove_excess
data modify block ~ ~ ~ Items[{Slot:10b}].count set value 1
item modify block ~ ~ ~ container.19 thallium:count/remove_1

tag @s add fathoms.block.calligraphy_table.active
item modify block ~ ~ ~ container.10 fathoms:custom_model_data/calligraphy_table/active_item
data modify entity @s data.fathoms.calligraphy_table.input set from block ~ ~ ~ Items[{Slot:10b}]
playsound fathoms:block.calligraphy_table.start block @a[distance=..16]

data modify entity @s data.fathoms.calligraphy_table.attempts set value 5
data modify block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_model_data".floats append value 5

data remove storage fathoms:temp root
data modify storage fathoms:temp root.card_input set value [\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"felicity",matched:0b,name:{"translate":"item.fathoms.fish.essence.felicity.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"felicity",matched:0b,name:{"translate":"item.fathoms.fish.essence.felicity.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"mass",matched:0b,name:{"translate":"item.fathoms.fish.essence.mass.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"mass",matched:0b,name:{"translate":"item.fathoms.fish.essence.mass.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"cunning",matched:0b,name:{"translate":"item.fathoms.fish.essence.cunning.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"cunning",matched:0b,name:{"translate":"item.fathoms.fish.essence.cunning.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"stamina",matched:0b,name:{"translate":"item.fathoms.fish.essence.stamina.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"stamina",matched:0b,name:{"translate":"item.fathoms.fish.essence.stamina.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"solstice",matched:0b,name:{"translate":"item.fathoms.fish.essence.solstice.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"solstice",matched:0b,name:{"translate":"item.fathoms.fish.essence.solstice.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"eclipse",matched:0b,name:{"translate":"item.fathoms.fish.essence.eclipse.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}},\
{id:"minecraft:poisonous_potato",count:1,components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b,card:{type:"eclipse",matched:0b,name:{"translate":"item.fathoms.fish.essence.eclipse.name"}}}},"minecraft:item_model":"fathoms:calligraphy_table","minecraft:custom_model_data":{strings:["unrevealed"],flags:[1b]},"minecraft:item_name":"???","minecraft:bundle_contents":[{id:"minecraft:diamond_hoe",count:1}],"minecraft:tooltip_display":{hidden_components:["minecraft:bundle_contents"]}}}\
]

execute store result storage fathoms:temp root.selected_card int 1 run random value 0..11
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..10
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..9
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..8
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..7
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..6
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..5
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..4
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..3
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..2
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
execute store result storage fathoms:temp root.selected_card int 1 run random value 0..1
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root
data modify storage fathoms:temp root.selected_card set value 0
function fathoms:block/calligraphy_table/active/puzzle/assemble/macro with storage fathoms:temp root

data modify entity @s data.fathoms.calligraphy_table.cards set from storage fathoms:temp root.card_output

data modify entity @s data.fathoms.calligraphy_table.cards[0].components."minecraft:custom_data".fathoms.card.slot set value 5b
data modify entity @s data.fathoms.calligraphy_table.cards[0].components."minecraft:custom_data".fathoms.card.card set value 0
data modify entity @s data.fathoms.calligraphy_table.cards[1].components."minecraft:custom_data".fathoms.card.slot set value 6b
data modify entity @s data.fathoms.calligraphy_table.cards[1].components."minecraft:custom_data".fathoms.card.card set value 1
data modify entity @s data.fathoms.calligraphy_table.cards[2].components."minecraft:custom_data".fathoms.card.slot set value 7b
data modify entity @s data.fathoms.calligraphy_table.cards[2].components."minecraft:custom_data".fathoms.card.card set value 2
data modify entity @s data.fathoms.calligraphy_table.cards[3].components."minecraft:custom_data".fathoms.card.slot set value 8b
data modify entity @s data.fathoms.calligraphy_table.cards[3].components."minecraft:custom_data".fathoms.card.card set value 3
data modify entity @s data.fathoms.calligraphy_table.cards[4].components."minecraft:custom_data".fathoms.card.slot set value 14b
data modify entity @s data.fathoms.calligraphy_table.cards[4].components."minecraft:custom_data".fathoms.card.card set value 4
data modify entity @s data.fathoms.calligraphy_table.cards[5].components."minecraft:custom_data".fathoms.card.slot set value 15b
data modify entity @s data.fathoms.calligraphy_table.cards[5].components."minecraft:custom_data".fathoms.card.card set value 5
data modify entity @s data.fathoms.calligraphy_table.cards[6].components."minecraft:custom_data".fathoms.card.slot set value 16b
data modify entity @s data.fathoms.calligraphy_table.cards[6].components."minecraft:custom_data".fathoms.card.card set value 6
data modify entity @s data.fathoms.calligraphy_table.cards[7].components."minecraft:custom_data".fathoms.card.slot set value 17b
data modify entity @s data.fathoms.calligraphy_table.cards[7].components."minecraft:custom_data".fathoms.card.card set value 7
data modify entity @s data.fathoms.calligraphy_table.cards[8].components."minecraft:custom_data".fathoms.card.slot set value 23b
data modify entity @s data.fathoms.calligraphy_table.cards[8].components."minecraft:custom_data".fathoms.card.card set value 8
data modify entity @s data.fathoms.calligraphy_table.cards[9].components."minecraft:custom_data".fathoms.card.slot set value 24b
data modify entity @s data.fathoms.calligraphy_table.cards[9].components."minecraft:custom_data".fathoms.card.card set value 9
data modify entity @s data.fathoms.calligraphy_table.cards[10].components."minecraft:custom_data".fathoms.card.slot set value 25b
data modify entity @s data.fathoms.calligraphy_table.cards[10].components."minecraft:custom_data".fathoms.card.card set value 10
data modify entity @s data.fathoms.calligraphy_table.cards[11].components."minecraft:custom_data".fathoms.card.slot set value 26b
data modify entity @s data.fathoms.calligraphy_table.cards[11].components."minecraft:custom_data".fathoms.card.card set value 11

item replace block ~ ~ ~ container.5 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:5b}].components set from entity @s data.fathoms.calligraphy_table.cards[0].components
item replace block ~ ~ ~ container.6 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:6b}].components set from entity @s data.fathoms.calligraphy_table.cards[1].components
item replace block ~ ~ ~ container.7 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:7b}].components set from entity @s data.fathoms.calligraphy_table.cards[2].components
item replace block ~ ~ ~ container.8 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:8b}].components set from entity @s data.fathoms.calligraphy_table.cards[3].components
item replace block ~ ~ ~ container.14 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:14b}].components set from entity @s data.fathoms.calligraphy_table.cards[4].components
item replace block ~ ~ ~ container.15 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:15b}].components set from entity @s data.fathoms.calligraphy_table.cards[5].components
item replace block ~ ~ ~ container.16 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:16b}].components set from entity @s data.fathoms.calligraphy_table.cards[6].components
item replace block ~ ~ ~ container.17 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:17b}].components set from entity @s data.fathoms.calligraphy_table.cards[7].components
item replace block ~ ~ ~ container.23 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:23b}].components set from entity @s data.fathoms.calligraphy_table.cards[8].components
item replace block ~ ~ ~ container.24 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:24b}].components set from entity @s data.fathoms.calligraphy_table.cards[9].components
item replace block ~ ~ ~ container.25 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:25b}].components set from entity @s data.fathoms.calligraphy_table.cards[10].components
item replace block ~ ~ ~ container.26 with minecraft:poisonous_potato
data modify block ~ ~ ~ Items[{Slot:26b}].components set from entity @s data.fathoms.calligraphy_table.cards[11].components