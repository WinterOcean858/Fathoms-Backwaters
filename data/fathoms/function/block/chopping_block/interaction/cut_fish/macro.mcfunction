execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms.fish{essences:["aberration"]} run loot spawn ~ ~-0.5 ~ loot fathoms:items/tell_tale_heart
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms{id:"gildgill"} run loot spawn ~ ~-0.5 ~ loot fathoms:items/ornate_key
execute if data entity @s item.components."minecraft:custom_data".fathoms.stored_item.components."minecraft:custom_data".fathoms{id:"unbound_caesarmaw"} run loot spawn ~ ~-0.5 ~ loot fathoms:items/tome/chilling
$loot spawn ~ ~-0.5 ~ loot $(chopping_block_loot_table)
$execute if predicate thallium:random_chance/20 if score #fathoms.used_ornate_cleaver fathoms.dummy matches 1 unless entity @s[tag=fathoms.block.chopping_block.tough_shell] run loot spawn ~ ~-0.5 ~ loot $(chopping_block_loot_table)
$summon minecraft:experience_orb ~ ~ ~ {Value:$(xp)}
$function $(chopping_block_function)

execute unless score #fathoms.charm_of_butchery_amplifier fathoms.dummy matches 1.. run return fail
$execute if score #fathoms.charm_of_butchery_amplifier fathoms.dummy matches 1 run return run execute if predicate thallium:random_chance/20 run loot spawn ~ ~-0.5 ~ loot $(chopping_block_loot_table)
$execute if score #fathoms.charm_of_butchery_amplifier fathoms.dummy matches 2 run return run execute if predicate thallium:random_chance/50 run loot spawn ~ ~-0.5 ~ loot $(chopping_block_loot_table)
$execute if score #fathoms.charm_of_butchery_amplifier fathoms.dummy matches 3 run return run execute if predicate thallium:random_chance/80 run loot spawn ~ ~-0.5 ~ loot $(chopping_block_loot_table)