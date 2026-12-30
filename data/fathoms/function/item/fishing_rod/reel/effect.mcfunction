playsound fathoms:item.fishing_rod.reel.aberration master @s[advancements={fathoms:technical/fishing_rod_hooked/effect={aberration=true}}] ~ ~ ~ 2
playsound fathoms:item.fishing_rod.reel.fake_aberration master @s[advancements={fathoms:technical/fishing_rod_hooked/effect={fake_aberration=true}}] ~ ~ ~ 2
playsound fathoms:item.fishing_rod.reel.gilded master @s[advancements={fathoms:technical/fishing_rod_hooked/effect={gilded=true}}] ~ ~ ~ 2
execute if entity @s[advancements={fathoms:technical/fishing_rod_hooked/effect={gildgill=true}}] run function fathoms:item/fishing_rod/reel/gildgill

advancement revoke @s only fathoms:technical/fishing_rod_hooked/effect