data remove storage fathoms:temp root

kill @e[distance=..16,type=minecraft:item,nbt={Age:0s,Item:{components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b}}}}}]
execute as @e[distance=..16,type=minecraft:hopper_minecart] if items entity @s container.* minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/as_hopper_minecart
execute as @a[distance=..16] if items entity @s player.cursor minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] at @s run item replace entity @s player.cursor with minecraft:air

execute unless entity @s[tag=fathoms.block.calligraphy_table.active] if items block ~ ~ ~ container.0 *[minecraft:custom_data~{fathoms:{decodable:{decoded:0b}}}] run function fathoms:block/calligraphy_table/refresh_slots/move_item/input
execute if items block ~ ~ ~ container.0 *[minecraft:custom_data~{fathoms:{id:"abnormal_ink_sac"}}] run function fathoms:block/calligraphy_table/refresh_slots/move_item/fuel
execute if items block ~ ~ ~ container.0 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:0}

execute if items block ~ ~ ~ container.10 *[!minecraft:custom_data~{fathoms:{decodable:{}}}] run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:10}
execute if entity @s[tag=fathoms.block.calligraphy_table.active] run function fathoms:block/calligraphy_table/refresh_slots/slots/input

execute unless items block ~ ~ ~ container.12 *[minecraft:custom_data~{fathoms:{decodable:{decoded:1b}}}] if items block ~ ~ ~ container.12 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:12}
execute unless items block ~ ~ ~ container.19 *[minecraft:custom_data~{fathoms:{id:"abnormal_ink_sac"}}] if items block ~ ~ ~ container.19 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:19}

execute if items block ~ ~ ~ container.1 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:1}
execute if items block ~ ~ ~ container.2 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:2}
execute if items block ~ ~ ~ container.3 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:3}
execute if items block ~ ~ ~ container.4 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:4}
execute if items block ~ ~ ~ container.9 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:9}
execute if items block ~ ~ ~ container.11 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:11}
execute if items block ~ ~ ~ container.13 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:13}
execute if items block ~ ~ ~ container.18 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:18}
execute if items block ~ ~ ~ container.20 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:20}
execute if items block ~ ~ ~ container.21 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:21}
execute if items block ~ ~ ~ container.22 * run function fathoms:block/calligraphy_table/refresh_slots/get_slot {slot:22}

execute unless items block ~ ~ ~ container.5 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:5,card:0}
execute unless items block ~ ~ ~ container.6 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:6,card:1}
execute unless items block ~ ~ ~ container.7 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:7,card:2}
execute unless items block ~ ~ ~ container.8 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:8,card:3}
execute unless items block ~ ~ ~ container.14 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:14,card:4}
execute unless items block ~ ~ ~ container.15 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:15,card:5}
execute unless items block ~ ~ ~ container.16 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:16,card:6}
execute unless items block ~ ~ ~ container.17 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:17,card:7}
execute unless items block ~ ~ ~ container.23 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:23,card:8}
execute unless items block ~ ~ ~ container.24 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:24,card:9}
execute unless items block ~ ~ ~ container.25 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:25,card:10}
execute unless items block ~ ~ ~ container.26 *[minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}] run function fathoms:block/calligraphy_table/refresh_slots/slots/card {slot:26,card:11}

data modify block ~ ~ ~ Items[{Slot:10b}].components."minecraft:custom_model_data".floats append from entity @s data.fathoms.calligraphy_table.attempts