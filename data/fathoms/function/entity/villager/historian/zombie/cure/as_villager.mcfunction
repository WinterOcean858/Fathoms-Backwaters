function fathoms:entity/villager/historian/initialize
data modify entity @s VillagerData set from storage fathoms:temp root.zombie_data.VillagerData
data modify entity @s Xp set from storage fathoms:temp root.zombie_data.Xp
data modify entity @s NoAI set from storage fathoms:temp root.zombie_data.NoAI
data modify entity @s CustomName set from storage fathoms:temp root.zombie_data.CustomName
execute unless data storage fathoms:temp root.zombie_data.CustomName run data modify entity @s CustomName set value {"translate":"entity.fathoms.historian"}
execute if entity @s[nbt={CustomName:{"translate":"entity.fathoms.historian"}}] run team join fathoms.hide_nametag @s
$execute unless entity @s[nbt={Gossips:[{Target:$(uuid),Type:"major_positive"}]}] run data modify storage fathoms:temp root.zombie_data.Gossips append value {Target:$(uuid),Type:"major_positive",Value:20}
$execute unless entity @s[nbt={Gossips:[{Target:$(uuid),Type:"minor_positive"}]}] run data modify storage fathoms:temp root.zombie_data.Gossips append value {Target:$(uuid),Type:"minor_positive",Value:25}
data modify entity @s Gossips set from storage fathoms:temp root.zombie_data.Gossips
data modify entity @s VillagerData.profession set value "minecraft:fisherman"
data modify entity @s Offers.Recipes set from storage fathoms:temp root.zombie_data.Offers.Recipes
$advancement grant @p[nbt={UUID:$(uuid)}] only minecraft:story/cure_zombie_villager