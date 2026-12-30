scoreboard players reset #fathoms.success

data remove storage fathoms:temp root
execute store result storage fathoms:temp root.x int 1 run random value -16..16
execute store result storage fathoms:temp root.z int 1 run random value -16..16
execute summon minecraft:marker run function fathoms:entity/gilded_glimmer/spawn/as_marker with storage fathoms:temp root

execute if score #fathoms.success fathoms.dummy matches 1 run scoreboard players set @s fathoms.fishing_session -60