execute as @n[distance=..4,type=minecraft:item,nbt={Age:0s,Item:{id:"minecraft:barrel"}}] run function fathoms:block/calligraphy_table/break/as_item

kill @e[distance=..4,type=minecraft:item,nbt={Age:0s,Item:{components:{"minecraft:custom_data":{fathoms:{calligraphy_table_item:1b}}}}}]
kill @s