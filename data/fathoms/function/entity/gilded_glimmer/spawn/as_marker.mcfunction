data merge entity @s {Tags:["thallium.entity","thallium.second_clock","thallium.tick","fathoms.entity","fathoms.entity.gilded_glimmer"]}
$tp @s ~$(x) ~ ~$(z)
execute at @s positioned over world_surface run tp @s ~ ~ ~
execute at @s unless block ~ ~-1 ~ minecraft:water run return run kill @s
scoreboard players set #fathoms.success fathoms.dummy 1