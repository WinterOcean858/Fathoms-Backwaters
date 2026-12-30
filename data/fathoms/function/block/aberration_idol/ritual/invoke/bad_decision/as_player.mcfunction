scoreboard players reset #fathoms.error fathoms.dummy
execute if entity @s[advancements={fathoms:nautical/catch_all_fish=false}] run return run function fathoms:block/aberration_idol/ritual/invoke/bad_decision/not_allowed
execute if entity @s[tag=fathoms.entity.player.made_a_bad_decision] run return run function fathoms:block/aberration_idol/ritual/invoke/bad_decision/already_done

tag @s add fathoms.entity.player.made_a_bad_decision

advancement grant @s only fathoms:nautical/make_a_bad_decision

title @s actionbar {"translate":"ui.fathoms.ritual.bad_decision",with:[{"translate":"item.fathoms.fish.essence.aberration.name","color":"#e00239"}]}
effect give @s minecraft:darkness 4
particle minecraft:squid_ink ~ ~ ~ 0.5 0.5 0.5 0.05 2
playsound fathoms:entity.player.bad_decision player @a[distance=..16]