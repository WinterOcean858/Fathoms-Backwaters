execute as @e[distance=..6,type=minecraft:fishing_bobber] run data modify entity @s data.fathoms.in_gilded_glimmer set value true
execute if predicate thallium:random_chance/5 run playsound fathoms:entity.gilded_glimmer.ambient neutral @a[distance=..16] ~ ~ ~

scoreboard players add @s fathoms.entity 1
execute if score @s fathoms.entity matches 600.. run kill @s