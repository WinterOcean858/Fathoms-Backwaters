scoreboard players set #fathoms.success fathoms.dummy 1
tag @s add fathoms.entity.wishing_well.thawed

execute at @s run particle minecraft:poof ~ ~ ~ 1 0 1 0 10
execute at @s run fill ~1 ~ ~1 ~-1 ~-16 ~-1 minecraft:water replace #minecraft:ice
execute at @s run playsound fathoms:item.futile_pendant.thaw block @a[distance=..16]