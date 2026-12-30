setblock ~ ~ ~ minecraft:hopper
execute if block ~ ~ ~ minecraft:hopper[enabled=false] unless entity @s[tag=fathoms.block.dredging_apparatus.powered] run function fathoms:block/dredging_apparatus/powered/on
execute if block ~ ~ ~ minecraft:hopper[enabled=true] if entity @s[tag=fathoms.block.dredging_apparatus.powered] run function fathoms:block/dredging_apparatus/powered/off
setblock ~ ~ ~ minecraft:barrier

execute if entity @s[tag=fathoms.block.dredging_apparatus.lowering] run return run function fathoms:block/dredging_apparatus/moving/lowering/tick
execute if entity @s[tag=fathoms.block.dredging_apparatus.reeling] run return run function fathoms:block/dredging_apparatus/moving/reeling/tick