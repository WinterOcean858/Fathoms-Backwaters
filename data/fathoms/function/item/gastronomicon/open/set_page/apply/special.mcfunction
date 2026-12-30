$item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:[$(name),"hidden"],mode:"replace_all"}}

$execute if entity @s[advancements={$(advancement)=true}] run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["revealed"],mode:"replace_section",offset:1}}