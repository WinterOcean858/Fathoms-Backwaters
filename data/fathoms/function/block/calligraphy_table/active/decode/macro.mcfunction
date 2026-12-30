$loot replace block ~ ~ ~ container.12 loot $(loot_table)
item modify block ~ ~ ~ container.12 {function:"minecraft:set_custom_data",tag:{fathoms:{decodable:{decoded:1b}}}}
$item modify block ~ ~ ~ container.12 $(item_modifier)
$summon minecraft:experience_orb ~ ~ ~ {Value:$(xp)}