advancement revoke @s only fathoms:technical/consume_item/aberrated_cooked_fish

execute unless entity @s[tag=fathoms.entity.player.made_a_bad_decision] run return fail
effect give @s minecraft:saturation 1 0 true
effect give @s minecraft:absorption 30