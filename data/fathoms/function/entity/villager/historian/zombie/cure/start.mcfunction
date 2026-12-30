data remove storage fathoms:temp root
data modify storage fathoms:temp root.zombie_data set from entity @s {}
playsound minecraft:entity.zombie_villager.converted neutral @a[distance=..16]
data modify storage fathoms:temp root.uuid set from storage fathoms:temp root.zombie_data.ConversionPlayer
execute summon minecraft:villager run function fathoms:entity/villager/historian/zombie/cure/as_villager with storage fathoms:temp root
function thallium:entity/despawn