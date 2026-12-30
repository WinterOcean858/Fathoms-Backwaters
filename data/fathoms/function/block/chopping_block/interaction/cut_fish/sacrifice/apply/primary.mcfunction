scoreboard players add #fathoms.essence.total fathoms.dummy 1
execute if data storage fathoms:temp root{essences:["aberration"]} run function fathoms:block/chopping_block/interaction/cut_fish/sacrifice/apply/secondary {essence:"aberration"}

$execute store result score #fathoms.essence.$(essence) fathoms.dummy run data get entity @s item.components."minecraft:custom_data".fathoms.essences.$(essence)
$scoreboard players add #fathoms.essence.$(essence) fathoms.dummy 1
$execute store result entity @s item.components."minecraft:custom_data".fathoms.essences.$(essence) int 1 run scoreboard players get #fathoms.essence.$(essence) fathoms.dummy

$particle minecraft:trail{color:$(color),target:[$(end_x),$(end_y),$(end_z)],duration:30} ~ ~ ~ 0.25 0.25 0.25 0 3
$particle minecraft:trail{color:$(color),target:[$(end_x),$(end_y),$(end_z)],duration:40} ~ ~ ~ 0.25 0.25 0.25 0 3
$particle minecraft:trail{color:$(color),target:[$(end_x),$(end_y),$(end_z)],duration:50} ~ ~ ~ 0.25 0.25 0.25 0 3