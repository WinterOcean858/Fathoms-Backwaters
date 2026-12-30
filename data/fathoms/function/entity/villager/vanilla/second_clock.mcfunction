execute if entity @s[tag=fathoms.entity.villager.fisherman] run return fail
execute unless data entity @s Offers run return fail
data remove storage fathoms:temp root
data modify storage fathoms:temp root.profession set from entity @s VillagerData.profession
execute if data storage fathoms:temp root{profession:"minecraft:fisherman"} run function fathoms:entity/villager/fisherman/initialize