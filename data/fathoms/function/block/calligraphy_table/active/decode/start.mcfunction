playsound fathoms:block.calligraphy_table.decode block @a[distance=..16]

execute if items block ~ ~ ~ container.12 * run data modify storage fathoms:temp root set value {slot:12}
execute if data storage fathoms:temp root.slot run function fathoms:block/calligraphy_table/refresh_slots/get_slot with storage fathoms:temp root

item replace block ~ ~ ~ container.10 with minecraft:air
function fathoms:block/calligraphy_table/active/decode/macro with entity @s data.fathoms.calligraphy_table.input.components."minecraft:custom_data".fathoms.decodable

tag @s remove fathoms.block.calligraphy_table.active
data remove entity @s data.fathoms.calligraphy_table

item replace block ~ ~ ~ container.5 with minecraft:air
item replace block ~ ~ ~ container.6 with minecraft:air
item replace block ~ ~ ~ container.7 with minecraft:air
item replace block ~ ~ ~ container.8 with minecraft:air
item replace block ~ ~ ~ container.14 with minecraft:air
item replace block ~ ~ ~ container.15 with minecraft:air
item replace block ~ ~ ~ container.16 with minecraft:air
item replace block ~ ~ ~ container.17 with minecraft:air
item replace block ~ ~ ~ container.23 with minecraft:air
item replace block ~ ~ ~ container.24 with minecraft:air
item replace block ~ ~ ~ container.25 with minecraft:air
item replace block ~ ~ ~ container.26 with minecraft:air