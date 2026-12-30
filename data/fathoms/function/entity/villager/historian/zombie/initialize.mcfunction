data modify entity @s VillagerData.profession set value "minecraft:nitwit"
data modify entity @s drop_chances set value {mainhand:0.0f,offhand:0.0f,head:0.0f,chest:0.0f,legs:0.0f,feet:0.0f}
item replace entity @s armor.head with minecraft:poisonous_potato[minecraft:item_model="fathoms:entity/historian"]
data remove entity @s[nbt={CustomName:{"translate":"entity.fathoms.historian"}}] CustomName
tag @s add fathoms.entity.zombified_historian
tag @s add thallium.ten_second_clock
tag @s add thallium.entity.burns_in_sunlight