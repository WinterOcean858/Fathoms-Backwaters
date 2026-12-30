execute unless score @s fathoms.fishing_session matches ..-1 run scoreboard players add @s fathoms.fishing_session 1
execute if score @s fathoms.fishing_session matches 33.. run scoreboard players set @s fathoms.fishing_session 32
scoreboard players set @s fathoms.last_time_fished 6

advancement revoke @s only fathoms:technical/fishing_rod_hooked/reel