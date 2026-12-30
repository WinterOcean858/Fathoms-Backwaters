execute if entity @s[tag=fathoms.block.calligraphy_table.active] run function fathoms:block/calligraphy_table/active/tick

execute unless entity @s[tag=fathoms.block.calligraphy_table.open] if block ~ ~ ~ minecraft:barrel[open=true] run tag @s add fathoms.block.calligraphy_table.open
execute if entity @s[tag=fathoms.block.calligraphy_table.open] if block ~ ~ ~ minecraft:barrel[open=false] run function fathoms:block/calligraphy_table/active/close

execute if block ~ ~ ~ minecraft:barrier run function fathoms:block/calligraphy_table/in_range/reassemble