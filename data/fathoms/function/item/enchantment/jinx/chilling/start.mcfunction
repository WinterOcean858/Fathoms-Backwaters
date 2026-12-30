execute if entity @s[type=minecraft:player] run return fail

data modify entity @s data.fathoms.chilling_used set value true
data remove storage fathoms:temp root
data modify storage fathoms:temp root.uuid set from entity @s Owner

playsound fathoms:enchantment.jinx.chilling player @a[distance=..32] ~ ~ ~ 2
particle minecraft:snowflake ~ ~ ~ 0 0 0 0.1 25 force @a[distance=..128]
particle minecraft:gust_emitter_small ~ ~ ~ 0 0 0 0 1 force @a[distance=..128]

execute as @e[distance=..4,type=!#thallium:non_living,type=!#minecraft:freeze_immune_entity_types] run function fathoms:item/enchantment/jinx/chilling/macro with storage fathoms:temp root