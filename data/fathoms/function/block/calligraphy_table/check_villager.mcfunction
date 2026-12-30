execute store success score @s fathoms.dummy run data modify block ~ ~ ~ x set from entity @s Brain.memories."minecraft:job_site".value.pos[0]
execute store success score @s[scores={fathoms.dummy=0}] fathoms.dummy run data modify block ~ ~ ~ y set from entity @s Brain.memories."minecraft:job_site".value.pos[1]
execute store success score @s[scores={fathoms.dummy=0}] fathoms.dummy run data modify block ~ ~ ~ z set from entity @s Brain.memories."minecraft:job_site".value.pos[2]
execute if entity @s[scores={fathoms.dummy=0}] run function fathoms:entity/villager/historian/initialize