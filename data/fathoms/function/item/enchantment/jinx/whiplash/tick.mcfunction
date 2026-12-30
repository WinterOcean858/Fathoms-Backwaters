execute if predicate fathoms:entity_properties/whiplash_end run return run function fathoms:item/enchantment/jinx/whiplash/end/start

execute unless predicate thallium:entity_properties/sprinting run return fail
execute if predicate thallium:location_check/fluid/water run return fail
execute if score @s thallium.health matches 1 run return fail
execute if score @s fathoms.jinx.whiplash matches 50.. if predicate thallium:entity_properties/periodic_tick/10 run function fathoms:item/enchantment/jinx/whiplash/movement/sound

function fathoms:item/enchantment/jinx/whiplash/reset_attributes
scoreboard players add @s fathoms.jinx.whiplash 1
data remove storage fathoms:temp root
execute store result storage fathoms:temp root.01 double 0.01 run scoreboard players get @s fathoms.jinx.whiplash
execute store result storage fathoms:temp root.005 double 0.005 run scoreboard players get @s fathoms.jinx.whiplash
function fathoms:item/enchantment/jinx/whiplash/movement/macro with storage fathoms:temp root
execute if score @s fathoms.jinx.whiplash matches 50.. run particle minecraft:electric_spark ~ ~1 ~ 0.25 0.35 0.25 0.1 1
execute if score @s fathoms.jinx.whiplash matches 100.. run particle minecraft:electric_spark ~ ~1 ~ 0.25 0.35 0.25 0.1 1
execute if score @s fathoms.jinx.whiplash matches 200.. run particle minecraft:electric_spark ~ ~1 ~ 0.25 0.35 0.25 0.1 3

execute if score @s fathoms.jinx.whiplash matches 900 if predicate thallium:location_check/can_see_sky run function fathoms:item/enchantment/jinx/whiplash/end/lightning

execute if score @s fathoms.jinx.whiplash matches 300.. run return run attribute @s minecraft:step_height modifier add fathoms:jinx.whiplash 2 add_value
execute if score @s fathoms.jinx.whiplash matches 200.. run return run attribute @s minecraft:step_height modifier add fathoms:jinx.whiplash 1.5 add_value
execute if score @s fathoms.jinx.whiplash matches 100.. run return run attribute @s minecraft:step_height modifier add fathoms:jinx.whiplash 1 add_value
execute if score @s fathoms.jinx.whiplash matches ..99 run attribute @s minecraft:step_height modifier add fathoms:jinx.whiplash 0.5 add_value