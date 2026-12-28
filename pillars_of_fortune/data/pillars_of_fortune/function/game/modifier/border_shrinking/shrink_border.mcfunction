scoreboard players remove #border_size pillars_of_fortune.variables 1

execute store result storage pillars_of_fortune:temp border_size int 1 run scoreboard players get #border_size pillars_of_fortune.variables
function pillars_of_fortune:game/modifier/border_shrinking/set_border with storage pillars_of_fortune:temp
data remove storage pillars_of_fortune:temp border_size