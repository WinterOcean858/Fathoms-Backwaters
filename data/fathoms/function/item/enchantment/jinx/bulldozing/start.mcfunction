scoreboard players reset @s fathoms.used_item.wooden_pickaxe
scoreboard players reset @s fathoms.used_item.stone_pickaxe
scoreboard players reset @s fathoms.used_item.iron_pickaxe
scoreboard players reset @s fathoms.used_item.golden_pickaxe
scoreboard players reset @s fathoms.used_item.diamond_pickaxe
scoreboard players reset @s fathoms.used_item.netherite_pickaxe
scoreboard players reset @s fathoms.used_item.wooden_shovel
scoreboard players reset @s fathoms.used_item.stone_shovel
scoreboard players reset @s fathoms.used_item.iron_shovel
scoreboard players reset @s fathoms.used_item.golden_shovel
scoreboard players reset @s fathoms.used_item.diamond_shovel
scoreboard players reset @s fathoms.used_item.netherite_shovel

execute if predicate thallium:entity_properties/sneaking run return fail

data remove storage fathoms:temp root
execute if items entity @s weapon.mainhand #minecraft:shovels run data modify storage fathoms:temp root.block_tag set value "#minecraft:mineable/shovel"
execute if items entity @s weapon.mainhand #minecraft:pickaxes run data modify storage fathoms:temp root.block_tag set value "#minecraft:mineable/pickaxe"
execute store result score #fathoms.yaw fathoms.dummy run data get entity @s Rotation[0]
execute store result score #fathoms.pitch fathoms.dummy run data get entity @s Rotation[1]
execute as @n[distance=..10,type=minecraft:item,nbt={Age:0s}] at @s align xyz positioned ~0.5 ~0.5 ~0.5 run function fathoms:item/enchantment/jinx/bulldozing/destroy/as_item