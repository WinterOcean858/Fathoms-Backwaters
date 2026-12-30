tag @s add fathoms.entity.villager.historian
tag @s add thallium.tick
tag @s add smithed.entity

item replace entity @s armor.head with minecraft:poisonous_potato[minecraft:item_model="fathoms:entity/historian"]
execute unless data entity @s CustomName run team join fathoms.hide_nametag
execute unless data entity @s CustomName run data modify entity @s CustomName set value {"translate":"entity.fathoms.historian"}

data modify entity @s Offers.Recipes set value [{buy:{id:"minecraft:poisonous_potato",count:1},sell:{id:"minecraft:poisonous_potato",count:1},maxUses:12,uses:0,xp:1},{buy:{id:"minecraft:poisonous_potato",count:1},sell:{id:"minecraft:poisonous_potato",count:1},maxUses:12,uses:0,xp:2}]

loot replace entity @s weapon.mainhand 2 loot fathoms:trades/historian/trade_1
data modify entity @s Offers.Recipes[0].buy set from entity @s equipment.mainhand
data modify entity @s Offers.Recipes[0].sell set from entity @s equipment.offhand

loot replace entity @s weapon.mainhand 2 loot fathoms:trades/historian/trade_2
data modify entity @s Offers.Recipes[1].buy set from entity @s equipment.mainhand
data modify entity @s Offers.Recipes[1].sell set from entity @s equipment.offhand

item replace entity @s weapon.mainhand with minecraft:poisonous_potato[minecraft:item_model="fathoms:entity/historian"]
item replace entity @s weapon.offhand with minecraft:air
data modify entity @s drop_chances set value {mainhand:0.0f,offhand:0.0f,head:0.0f,chest:0.0f,legs:0.0f,feet:0.0f}