execute if items entity @s weapon.mainhand minecraft:poisonous_potato[minecraft:custom_data~{fathoms:{id:"sunken_key"}}] run item modify entity @s[gamemode=!creative] weapon.mainhand thallium:count/remove_1
execute if items entity @s weapon.mainhand minecraft:chainmail_chestplate[minecraft:custom_data~{fathoms:{id:"ornate_key"}}] run function thallium:item/technical/durability/mainhand/damage
advancement grant @s only fathoms:nautical/open_coffer
scoreboard players add @s fathoms.statistics.coffers_opened 1