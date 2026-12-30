$data modify storage fathoms:temp root.cards.slot_1 set from entity @s data.fathoms.calligraphy_table.cards[$(1)].components."minecraft:custom_data".fathoms.card.slot
$data modify storage fathoms:temp root.cards.slot_2 set from entity @s data.fathoms.calligraphy_table.cards[$(2)].components."minecraft:custom_data".fathoms.card.slot

$execute if data entity @s data.fathoms.calligraphy_table.cards[$(1)].components."minecraft:custom_data".fathoms.card{type:"$(type)"} if data entity @s data.fathoms.calligraphy_table.cards[$(2)].components."minecraft:custom_data".fathoms.card{type:"$(type)"} run return run function fathoms:block/calligraphy_table/active/puzzle/check_match/succeed with storage fathoms:temp root.cards

execute store result score #fathoms.attempts fathoms.dummy run data get entity @s data.fathoms.calligraphy_table.attempts
scoreboard players remove #fathoms.attempts fathoms.dummy 1
execute store result entity @s data.fathoms.calligraphy_table.attempts int 1 run scoreboard players get #fathoms.attempts fathoms.dummy
execute if score #fathoms.attempts fathoms.dummy matches ..0 run function fathoms:block/calligraphy_table/active/puzzle/fail with entity @s data.fathoms.calligraphy_table.input.components."minecraft:custom_data".fathoms.decodable