advancement revoke @s only fathoms:technical/consume_item/aberrated_raw_fish

execute if entity @s[tag=fathoms.entity.player.made_a_bad_decision] run return fail
effect give @s minecraft:hunger 60 1
effect give @s minecraft:nausea 10