data remove storage fathoms:gastronomicon entries

## Common Land Biome Fish
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"carp",aberration:"man_faced_carp",environment:"freshwater"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"bass",aberration:"bottomless_bass",environment:"freshwater"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"salmon",aberration:"torn_salmon",environment:"rivers",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"catfish",aberration:"obsidian_catfish",environment:"rivers"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"trout",aberration:"mouthful_trout",environment:"rivers"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"bream",aberration:"gleaming_bream",environment:"rivers_night"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"walleye",aberration:"lobotom_eye",environment:"rivers_night"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"minnow",aberration:"spider_minnow",environment:"rivers_night",global:true,essences:0}

## Misc Early Fish
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"gildgill",aberration:"none",environment:"gilded_glimmer",global:true,essences:2}

## Common Ocean Biome Fish
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"cod",aberration:"wispy_cod",environment:"oceans",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"tuna",aberration:"sporing_tuna",environment:"oceans"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"red_snapper",aberration:"eyeballer_jones",environment:"oceans"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"shrimp",aberration:"ghost_shrimp",environment:"oceans",global:true,essences:0}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"halibut",aberration:"crystal_halibut",environment:"frozen_oceans"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"tilapia",aberration:"radiant_tilapia",environment:"frozen_oceans"}
execute if score #server_version tcc.dummy matches 1.. run data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:technical/gastronomicon/compatibility",name:"swordfish",aberration:"bronzejaw_swordfish",environment:"frozen_oceans",global:true,essences:0}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"clownfish",aberration:"jesterfish",environment:"warm_oceans",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"pufferfish",aberration:"shimmerspine_pufferfish",environment:"warm_oceans",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"angelfish",aberration:"ichthys",environment:"warm_oceans",global:true}

## Uncommon Ocean Biome Fish
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"grouper",aberration:"consumed_grouper",environment:"rocky_waters"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"haddock",aberration:"haddock",environment:"rocky_waters"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"anglerfish",aberration:"tanglerfish",environment:"rocky_waters_night"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"eel",aberration:"volt_eel",environment:"rocky_waters_night"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"coelacanth",aberration:"bedazzling_coelacanth",environment:"rocky_waters_rain",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"wreckfish",aberration:"moby_wreck",environment:"shipwreck",global:true}

## Uncommon Land Biome Fish
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"perch",aberration:"feathered_perch",environment:"taigas"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"pike",aberration:"gnashing_pike",environment:"taigas"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"char",aberration:"charred_char",environment:"deserts"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"flounder",aberration:"floundry",environment:"deserts"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"gar",aberration:"scarred_gar",environment:"swamps"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"arapaima",aberration:"flayed_arapaima",environment:"swamps"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"koi",aberration:"decomposing_koi",environment:"cherry_grove",global:true}

## Rare Land Biome Fish
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"amberjack",aberration:"entombed_amberjack",environment:"pale_garden",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"lobster",aberration:"unsightly_mass",environment:"oasis",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"nautilurk",aberration:"none",environment:"ancient_reservoir",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"carcinomalocaris",aberration:"none",environment:"ancient_reservoir",global:true}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"caesarmaw",aberration:"none",environment:"wishing_well",global:true,essences:2}

## Rare Ocean Biome Fish
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"corrupt_carp",aberration:"crazed_carp",environment:"mushroom_island"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"blind_bass",aberration:"benthic_bass",environment:"mushroom_island"}
data modify storage fathoms:gastronomicon entries append value {type:"fish",advancement:"fathoms:nautical/catch_all_fish",name:"pupfish",aberration:"none",environment:"mushroom_island",global:true}

## Special Nonsense
data modify storage fathoms:gastronomicon entries append value {type:"special",advancement:"fathoms:nautical/catch_all_fish",name:"bad_decision"}