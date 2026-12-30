execute if entity @s[tag=fathoms.entity.augur] run return run function fathoms:entity/augur/tick
execute if entity @s[tag=fathoms.entity.kelpie] run return run function fathoms:entity/kelpie/tick
execute if entity @s[tag=fathoms.entity.historian,type=minecraft:zombie_villager,tag=!fathoms.entity.zombified_historian] run return run function fathoms:entity/villager/historian/zombie/initialize
execute if entity @s[tag=fathoms.entity.villager.historian] run return run function fathoms:entity/villager/historian/tick
execute if entity @s[tag=fathoms.entity.villager.fisherman] run return run function fathoms:entity/villager/fisherman/tick
execute if entity @s[tag=fathoms.entity.gilded_glimmer] run return run function fathoms:entity/gilded_glimmer/tick