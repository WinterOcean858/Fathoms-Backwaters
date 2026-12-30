execute as @e[type=minecraft:villager,distance=..2,nbt={VillagerData:{profession:"minecraft:fisherman"},Xp:0},tag=!fathoms.entity.historian,tag=!smithed.entity] if data entity @s Brain.memories."minecraft:job_site" run function fathoms:block/calligraphy_table/check_villager

execute unless block ~ ~ ~ minecraft:barrel run function fathoms:block/calligraphy_table/break/start
execute if block ~ ~-1 ~ minecraft:hopper run data modify block ~ ~-1 ~ TransferCooldown set value 20
execute if block ~ ~-2 ~ minecraft:hopper run data modify block ~ ~-2 ~ TransferCooldown set value 20
execute if block ~ ~-3 ~ minecraft:hopper run data modify block ~ ~-3 ~ TransferCooldown set value 20

execute store result score #fathoms.invalid_items fathoms.dummy if items block ~ ~ ~ container.* *[!minecraft:custom_data~{fathoms:{calligraphy_table_item:1b}}]
execute store result score #fathoms.fuel_count fathoms.dummy if items block ~ ~ ~ container.19 minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{id:"abnormal_ink_sac"}}]
execute if items block ~ ~ ~ container.19 minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{id:"abnormal_ink_sac"}}] run scoreboard players operation #fathoms.invalid_items fathoms.dummy -= #fathoms.fuel_count fathoms.dummy
execute if score #fathoms.invalid_items fathoms.dummy matches 1.. run function fathoms:block/calligraphy_table/refresh_slots/start
execute unless entity @s[tag=fathoms.block.calligraphy_table.active] if items block ~ ~ ~ container.10 *[minecraft:custom_data~{fathoms:{decodable:{decoded:0b}}}] if items block ~ ~ ~ container.19 minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{id:"abnormal_ink_sac"}}] run function fathoms:block/calligraphy_table/active/puzzle/assemble/start
execute if entity @a[distance=..16] run function fathoms:block/calligraphy_table/in_range/tick