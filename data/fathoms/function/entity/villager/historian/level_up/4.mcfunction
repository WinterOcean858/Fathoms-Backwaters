tag @s add fathoms.entity.villager.level_4

data remove entity @s Offers.Recipes[6]
data remove entity @s Offers.Recipes[6]
data remove entity @s Offers.Recipes[6]

data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:poisonous_potato",count:1},sell:{id:"minecraft:poisonous_potato",count:1},maxUses:12,uses:0,xp:15}
data modify entity @s Offers.Recipes append value {buy:{id:"minecraft:poisonous_potato",count:1},sell:{id:"minecraft:poisonous_potato",count:1},maxUses:4,uses:0,xp:20}

loot replace entity @s weapon.mainhand 2 loot fathoms:trades/historian/trade_7
data modify entity @s Offers.Recipes[-2].buy set from entity @s equipment.mainhand
data modify entity @s Offers.Recipes[-2].sell set from entity @s equipment.offhand

loot replace entity @s weapon.mainhand 2 loot fathoms:trades/historian/trade_8
data modify entity @s Offers.Recipes[-1].buy set from entity @s equipment.mainhand
data modify entity @s Offers.Recipes[-1].sell set from entity @s equipment.offhand

function fathoms:entity/villager/historian/level_up/generic