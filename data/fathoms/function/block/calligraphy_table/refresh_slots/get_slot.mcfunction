$data modify storage fathoms:temp root.item set from block ~ ~ ~ Items[{Slot:$(slot)b}]
function fathoms:block/calligraphy_table/refresh_slots/eject_item with storage fathoms:temp root
$item replace block ~ ~ ~ container.$(slot) with minecraft:air
data remove storage fathoms:temp root