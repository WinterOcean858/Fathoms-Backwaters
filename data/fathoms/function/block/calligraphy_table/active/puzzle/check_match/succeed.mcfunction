$data modify entity @s data.fathoms.calligraphy_table.cards[$(1)].components."minecraft:custom_data".fathoms.card.matched set value true
$data modify entity @s data.fathoms.calligraphy_table.cards[$(2)].components."minecraft:custom_data".fathoms.card.matched set value true
$item modify block ~ ~ ~ container.$(slot_1) fathoms:custom_model_data/calligraphy_table/matched_card
$item modify block ~ ~ ~ container.$(slot_2) fathoms:custom_model_data/calligraphy_table/matched_card
execute unless items block ~ ~ ~ container.* minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{card:{matched:0b}}}] run return run function fathoms:block/calligraphy_table/active/decode/start
playsound fathoms:block.calligraphy_table.match block @a[distance=..16]