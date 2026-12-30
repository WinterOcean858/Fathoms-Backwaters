execute if score @s fathoms.fishing_session matches 32.. if predicate thallium:random_chance/5 if entity @s[advancements={fathoms:nautical/catch_aberration=true}] unless entity @n[distance=..32,type=minecraft:marker,tag=fathoms.entity.gilded_glimmer] run function fathoms:entity/gilded_glimmer/spawn/start

execute if score @s fathoms.last_time_fished matches 1.. run scoreboard players remove @s fathoms.last_time_fished 1

execute unless score @s fathoms.last_time_fished matches 1.. if score @s fathoms.fishing_session matches 1.. run scoreboard players remove @s fathoms.fishing_session 1
execute if score @s fathoms.fishing_session matches ..-1 run scoreboard players add @s fathoms.fishing_session 1