tag @s add fathoms.entity.villager.fisherman
tag @s add thallium.tick

data modify entity @s Offers.Recipes set value [{buy:{id:"minecraft:poisonous_potato",count:1},sell:{id:"minecraft:poisonous_potato",count:1},maxUses:12,uses:0,xp:1},{buy:{id:"minecraft:poisonous_potato",count:1},sell:{id:"minecraft:poisonous_potato",count:1},maxUses:8,uses:0,xp:2}]

loot replace entity @s weapon.mainhand 2 loot fathoms:trades/fisherman/trade_1
data modify entity @s Offers.Recipes[0].buy set from entity @s equipment.mainhand
data modify entity @s Offers.Recipes[0].sell set from entity @s equipment.offhand

loot replace entity @s weapon.mainhand 2 loot fathoms:trades/fisherman/trade_2
data modify entity @s Offers.Recipes[1].buy set from entity @s equipment.mainhand
data modify entity @s Offers.Recipes[1].sell set from entity @s equipment.offhand
loot replace entity @s weapon.mainhand loot fathoms:trades/fisherman/trade_2b
data modify entity @s Offers.Recipes[1].buyB set from entity @s equipment.mainhand