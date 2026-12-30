execute if entity @s[type=minecraft:drowned] if biome ~ ~ ~ fathoms:rocky_waters run return run function fathoms:entity/technical/processing/spawning/augur
execute if entity @s[type=minecraft:zombie_villager,nbt={VillagerData:{profession:"minecraft:fisherman"},Offers:{Recipes:[{buy:{id:"minecraft:ink_sac","count":8}}]}}] run return run function fathoms:entity/historian/zombie/initialize

execute if entity @s[type=minecraft:drowned] if items entity @s weapon.mainhand minecraft:trident run data modify entity @s drop_chances.mainhand set value 1

execute if entity @s[tag=fathoms.postgen,type=minecraft:marker] run function fathoms:entity/technical/postgen/start