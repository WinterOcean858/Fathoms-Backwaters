scoreboard players reset @s fathoms.cast_fishing_rod
scoreboard players reset #fathoms.gilded_available fathoms.dummy
scoreboard players reset #fathoms.bad_decision_made fathoms.dummy
scoreboard players reset #fathoms.odd_charm_equipped fathoms.dummy

execute as @s[advancements={fathoms:nautical/catch_all_fish=true}] run scoreboard players set #fathoms.gilded_available fathoms.dummy 1
execute as @s[tag=fathoms.entity.player.made_a_bad_decision] run scoreboard players set #fathoms.bad_decision_made fathoms.dummy 1
execute if items entity @s container.* minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{id:"odd_charm"}}] run scoreboard players set #fathoms.odd_charm_equipped fathoms.dummy 1

data remove storage fathoms:temp root
execute unless items entity @s weapon.* *[minecraft:custom_data~{fathoms:{bait:{}}}] run data modify storage fathoms:temp root.bait set value {consumption_chance:0,tag:"fathoms.fishing_bobber.bait.none",sound:"none"}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{fathoms:{bait:{}}}] run function fathoms:item/fishing_rod/cast/bait/mainhand
execute if items entity @s weapon.offhand *[minecraft:custom_data~{fathoms:{bait:{}}}] run function fathoms:item/fishing_rod/cast/bait/offhand

execute as @n[type=minecraft:fishing_bobber,tag=!fathoms.entity.fishing_bobber] run function fathoms:item/fishing_rod/cast/as_bobber
function fathoms:item/fishing_rod/cast/bait/consume with storage fathoms:temp root.bait