$function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:$(slot)}
execute unless entity @s[tag=fathoms.block.calligraphy_table.active] run return fail
execute if data entity @s data.fathoms.calligraphy_table.selected_cards.2 run function fathoms:block/calligraphy_table/active/puzzle/hide_cards
$item replace block ~ ~ ~ container.$(slot) with minecraft:poisonous_potato
$data modify block ~ ~ ~ Items[{Slot:$(slot)b}].components set from entity @s data.fathoms.calligraphy_table.cards[$(card)].components
$data modify block ~ ~ ~ Items[{Slot:$(slot)b}].components."minecraft:custom_model_data".strings[0] set from entity @s data.fathoms.calligraphy_table.cards[$(card)].components."minecraft:custom_data".fathoms.card.type
$data modify block ~ ~ ~ Items[{Slot:$(slot)b}].components."minecraft:item_name" set from entity @s data.fathoms.calligraphy_table.cards[$(card)].components."minecraft:custom_data".fathoms.card.name

playsound fathoms:block.calligraphy_table.flip_card block @a[distance=..16]

$execute if data entity @s data.fathoms.calligraphy_table.selected_cards{1:$(card)} run return fail
$execute if data entity @s data.fathoms.calligraphy_table.cards[$(card)].components."minecraft:custom_data".fathoms.card{matched:1b} run return run item modify block ~ ~ ~ container.$(slot) fathoms:custom_model_data/calligraphy_table/matched_card

$execute unless data entity @s data.fathoms.calligraphy_table.selected_cards.1 run return run data modify entity @s data.fathoms.calligraphy_table.selected_cards.1 set value $(card)
$data modify entity @s data.fathoms.calligraphy_table.selected_cards.2 set value $(card)
$data modify storage fathoms:temp root.cards.type set from entity @s data.fathoms.calligraphy_table.cards[$(card)].components."minecraft:custom_data".fathoms.card.type
data modify storage fathoms:temp root.cards.1 set from entity @s data.fathoms.calligraphy_table.selected_cards.1
data modify storage fathoms:temp root.cards.2 set from entity @s data.fathoms.calligraphy_table.selected_cards.2
function fathoms:block/calligraphy_table/active/puzzle/check_match/start with storage fathoms:temp root.cards