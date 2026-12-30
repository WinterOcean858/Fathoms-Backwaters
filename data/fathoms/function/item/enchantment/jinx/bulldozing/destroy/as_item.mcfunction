playsound fathoms:enchantment.jinx.bulldozing player @a[distance=..16] ~ ~ ~ 1
execute if score #fathoms.pitch fathoms.dummy matches ..-35 run return run function fathoms:item/enchantment/jinx/bulldozing/destroy/layer/y
execute if score #fathoms.pitch fathoms.dummy matches 35.. run return run function fathoms:item/enchantment/jinx/bulldozing/destroy/layer/y
execute if score #fathoms.yaw fathoms.dummy matches 45..135 run return run function fathoms:item/enchantment/jinx/bulldozing/destroy/layer/x
execute if score #fathoms.yaw fathoms.dummy matches -135..-45 run return run function fathoms:item/enchantment/jinx/bulldozing/destroy/layer/x
function fathoms:item/enchantment/jinx/bulldozing/destroy/layer/z