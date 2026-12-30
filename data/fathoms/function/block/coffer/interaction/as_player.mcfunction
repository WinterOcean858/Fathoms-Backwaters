data remove storage fathoms:temp root
data modify storage fathoms:temp root.item set from entity @s SelectedItem

execute unless entity @s[advancements={fathoms:nautical/open_coffer=true}] run scoreboard players set #fathoms.drop_gastronomicon fathoms.dummy 1