playsound fathoms:block.calligraphy_table.fail block @a[distance=..16]
particle minecraft:dust_plume ~ ~0.5 ~ 0.15 0 0.15 0 5
$loot spawn ~ ~0.5 ~ loot $(loot_table)

tag @s remove fathoms.block.calligraphy_table.active
data remove entity @s data.fathoms.calligraphy_table

data modify entity @s data.fathoms.stored_fuel set from block ~ ~ ~ Items[{Slot:19b}]

setblock ~ ~ ~ minecraft:barrier