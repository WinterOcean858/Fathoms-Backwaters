$item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:[$(name),$(environment),"hidden","hidden","hidden"],mode:"replace_all"}}
$execute if entity @s[advancements={$(advancement)={$(name)=true}}] run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["revealed"],mode:"replace_section",offset:2}}
$execute if data storage fathoms:temp root{aberration:"none"} if entity @s[advancements={$(advancement)={$(name)=false}}] run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["hidden_centered"],mode:"replace_section",offset:2}}

$execute if entity @s[advancements={$(advancement)={$(aberration)=true}}] run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["revealed"],mode:"replace_section",offset:3}}
execute if data storage fathoms:temp root{aberration:"none"} run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["revealed"],mode:"replace_section",offset:3}}

execute if data storage fathoms:temp root{global:1b,essences:0} run return run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["revealed"],mode:"replace_section",offset:4}}

$execute if data storage fathoms:temp root{global:1b} if entity @s[advancements={$(advancement)={$(name)=false}}] run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["hidden_centered"],mode:"replace_section",offset:4}}
$execute if data storage fathoms:temp root{essences:2} if entity @s[advancements={$(advancement)={$(name)=false}}] run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["hidden_dual"],mode:"replace_section",offset:4}}
$execute if data storage fathoms:temp root{global:1b,essences:2} if entity @s[advancements={$(advancement)={$(name)=false}}] run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["hidden_dual_centered"],mode:"replace_section",offset:4}}

$execute if entity @s[advancements={$(advancement)={$(name)=true}}] run return run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["revealed"],mode:"replace_section",offset:4}}
$execute if entity @s[advancements={$(advancement)={$(aberration)=true}}] run return run item modify entity @s weapon.mainhand {function:"minecraft:set_custom_model_data",strings:{values:["revealed"],mode:"replace_section",offset:4}}

