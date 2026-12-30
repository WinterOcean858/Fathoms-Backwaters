execute store result score #fathoms.count fathoms.dummy run data get block ~ ~ ~ Items[{Slot:10b}].count
scoreboard players remove #fathoms.count fathoms.dummy 1
execute store result block ~ ~ ~ Items[{Slot:10b}].count int 1 run scoreboard players get #fathoms.count fathoms.dummy
data modify storage fathoms:temp root.item set from block ~ ~ ~ Items[{Slot:10b}]
function fathoms:block/calligraphy_table/refresh_slots/eject_item with storage fathoms:temp root