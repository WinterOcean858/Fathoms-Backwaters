function fathoms:item/enchantment/jinx/whiplash/reset_attributes

scoreboard players remove @s fathoms.jinx.whiplash 40

data remove storage fathoms:temp root
execute store result storage fathoms:temp root.damage double 0.05 run scoreboard players get @s fathoms.jinx.whiplash
execute store result score #fathoms.damage fathoms.dummy run data get storage fathoms:temp root.damage

execute if score #fathoms.damage fathoms.dummy matches 1..4 run playsound fathoms:enchantment.jinx.whiplash.damage_low player @a[distance=..16]
execute if score #fathoms.damage fathoms.dummy matches 5..14 run playsound fathoms:enchantment.jinx.whiplash.damage_medium player @a[distance=..16]
execute if score #fathoms.damage fathoms.dummy matches 15.. run playsound fathoms:enchantment.jinx.whiplash.damage_high player @a[distance=..16]
execute if score #fathoms.damage fathoms.dummy matches 1.. run particle minecraft:firework ~ ~1 ~ 0.15 0.15 0.15 0.15 10
execute if score #fathoms.damage fathoms.dummy matches 1..4 run particle minecraft:firework ~ ~1 ~ 0.15 0.15 0.15 0.2 10
execute if score #fathoms.damage fathoms.dummy matches 5..14 run particle minecraft:firework ~ ~1 ~ 0.15 0.15 0.15 0.3 15
execute if score #fathoms.damage fathoms.dummy matches 15.. run particle minecraft:electric_spark ~ ~1 ~ 0.25 0.35 0.25 0.25 10

execute if score #fathoms.damage fathoms.dummy >= @s thallium.health run function fathoms:item/enchantment/jinx/whiplash/end/lower_damage
execute store result storage fathoms:temp root.damage double 1 run scoreboard players get #fathoms.damage fathoms.dummy
function fathoms:item/enchantment/jinx/whiplash/end/macro with storage fathoms:temp root

scoreboard players reset @s fathoms.jinx.whiplash