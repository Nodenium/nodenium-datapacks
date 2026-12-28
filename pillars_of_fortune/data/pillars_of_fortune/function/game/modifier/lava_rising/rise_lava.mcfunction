scoreboard players add #lava_y pillars_of_fortune.variables 1
scoreboard players operation #replace_lava_y pillars_of_fortune.variables = #lava_y pillars_of_fortune.variables
scoreboard players remove #replace_lava_y pillars_of_fortune.variables 3

execute store result storage pillars_of_fortune:temp lava_y int 1 run scoreboard players get #lava_y pillars_of_fortune.variables
execute store result storage pillars_of_fortune:temp replace_lava_y int 1 run scoreboard players get #replace_lava_y pillars_of_fortune.variables
function pillars_of_fortune:game/modifier/lava_rising/place_lava with storage pillars_of_fortune:temp
data remove storage pillars_of_fortune:temp lava_y
data remove storage pillars_of_fortune:temp replace_lava_y