tag @s add fathoms.entity.fishing_bobber
data modify entity @s data.fathoms.bait set from storage fathoms:temp root.id
execute if score #fathoms.gilded_available fathoms.dummy matches 1 run data modify entity @s data.fathoms.gilded_available set value true
execute if score #fathoms.bad_decision_made fathoms.dummy matches 1 run data modify entity @s data.fathoms.bad_decision_made set value true
execute if score #fathoms.odd_charm_equipped fathoms.dummy matches 1 run data modify entity @s data.fathoms.odd_charm_equipped set value true