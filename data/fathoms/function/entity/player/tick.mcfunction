execute unless score @s _fathoms.menu matches 0 run function fathoms:dialog/start

execute if entity @s[gamemode=spectator] run return fail
execute if score @s fathoms.cast_fishing_rod matches 1.. run function fathoms:item/fishing_rod/cast/start
execute anchored eyes positioned ^ ^ ^ if predicate fathoms:entity_properties/turtle_helmet_trigger run effect give @s minecraft:water_breathing 31 0 true

execute if entity @s[tag=fathoms.title_card.queued] run function fathoms:entity/player/title_card/start
execute if entity @s[tag=fathoms.entity.player.gastronomicon_open] run function fathoms:item/gastronomicon/open/tick

execute if predicate fathoms:entity_properties/enchantment/jinx/bulldozing run function fathoms:item/enchantment/jinx/bulldozing/tick
execute if predicate fathoms:entity_properties/enchantment/jinx/whiplash run return run function fathoms:item/enchantment/jinx/whiplash/tick
execute if score @s fathoms.jinx.whiplash matches 1.. unless predicate fathoms:entity_properties/enchantment/jinx/whiplash run return run function fathoms:item/enchantment/jinx/whiplash/end/start