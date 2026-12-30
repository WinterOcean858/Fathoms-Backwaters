item replace block ~ ~ ~ container.10 from block ~ ~ ~ container.0
execute unless entity @s[tag=fathoms.block.calligraphy_table.active] if items block ~ ~ ~ container.19 minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{id:"abnormal_ink_sac"}}] run function fathoms:block/calligraphy_table/active/puzzle/assemble/start
item replace block ~ ~ ~ container.0 with minecraft:air