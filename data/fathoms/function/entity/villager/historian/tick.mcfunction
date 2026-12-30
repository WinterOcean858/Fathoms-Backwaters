item replace entity @s weapon.mainhand with minecraft:shears[minecraft:item_model="fathoms:entity/historian"]

execute if predicate fathoms:entity_properties/effects/regeneration run return run function fathoms:entity/villager/historian/level_up/start
execute unless data entity @s[nbt={Xp:0}] Brain.memories."minecraft:job_site".value run return run function fathoms:entity/villager/historian/reset

execute if predicate thallium:entity_properties/hurt/true run return run function fathoms:entity/villager/historian/hurt
item replace entity @s armor.head with minecraft:poisonous_potato[minecraft:item_model="fathoms:entity/historian"]

execute store result score #fathoms.current_time fathoms.dummy run time query gametime
execute store result score #fathoms.last_worked_time fathoms.dummy run data get entity @s Brain.memories."minecraft:last_worked_at_poi".value
execute if score #fathoms.last_worked_time fathoms.dummy = #fathoms.current_time fathoms.dummy run function fathoms:entity/villager/historian/work