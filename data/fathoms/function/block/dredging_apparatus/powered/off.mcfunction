tag @s remove fathoms.block.dredging_apparatus.powered

execute unless entity @s[tag=fathoms.block.dredging_apparatus.lowering] unless entity @s[tag=fathoms.block.dredging_apparatus.bottom] run return run function fathoms:block/dredging_apparatus/moving/lowering/start
execute unless entity @s[tag=fathoms.block.dredging_apparatus.reeling] unless entity @s[tag=fathoms.block.dredging_apparatus.top] run return run function fathoms:block/dredging_apparatus/moving/reeling/start