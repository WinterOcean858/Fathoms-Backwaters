scoreboard players reset #fathoms.success fathoms.dummy
execute if predicate fathoms:location_check/structures/wishing_well as @n[distance=..20,type=minecraft:marker,tag=fathoms.entity.wishing_well] run function fathoms:item/futile_pendant/as_wishing_well

execute unless score #fathoms.success fathoms.dummy matches 1 run return run function fathoms:item/futile_pendant/fail
execute if score #fathoms.success fathoms.dummy matches 1 run execute anchored eyes positioned ^ ^ ^0.5 run particle minecraft:poof ~ ~ ~ 0.25 0.25 0.25 0 3
execute if entity @s[gamemode=creative] run return fail
execute if items entity @s weapon.mainhand minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{fathoms:{id:"futile_pendant"}}] run return run item modify entity @s weapon.mainhand thallium:count/remove_1
execute if items entity @s weapon.offhand minecraft:warped_fungus_on_a_stick[minecraft:custom_data~{fathoms:{id:"futile_pendant"}}] run item modify entity @s weapon.offhand thallium:count/remove_1