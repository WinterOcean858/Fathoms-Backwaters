playsound minecraft:item.book.page_turn player @a[distance=..8] ~ ~ ~ 0.5

function fathoms:item/gastronomicon/open/set_page/loop
execute store result storage fathoms:temp root.selected_entry int 1 run scoreboard players get @s fathoms.gastronomicon_page

function fathoms:item/gastronomicon/open/set_page/get_entry with storage fathoms:temp root
execute if data storage fathoms:temp root{type:"fish"} run function fathoms:item/gastronomicon/open/set_page/apply/fish with storage fathoms:temp root
execute if data storage fathoms:temp root{type:"special"} run function fathoms:item/gastronomicon/open/set_page/apply/special with storage fathoms:temp root