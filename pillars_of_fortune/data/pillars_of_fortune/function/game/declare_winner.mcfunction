function pillars_of_fortune:reset_game

execute as @a[scores={pillars_of_fortune.is_alive=1..}] at @s run function pillars_of_fortune:game/fireworks
title @a[scores={pillars_of_fortune.is_in_party=1..}] times 0 60 20
execute as @a[scores={pillars_of_fortune.is_alive=1..}] run title @a[scores={pillars_of_fortune.is_in_party=1..}] title [{"text":"🏆 ","color":"yellow"},{"selector":"@s","color":"green","bold":true},{"text":" wins!","color":"yellow"}]
execute as @a[scores={pillars_of_fortune.is_alive=1..}] run tellraw @a[scores={pillars_of_fortune.is_in_party=1..}] [{"selector":"@s","color":"green","bold":false},{"text":" has won the game!","color":"green"}]
tellraw @a[scores={pillars_of_fortune.is_in_party=1..}] {"text":"Restarting in 10 seconds!","color":"yellow"}

function pillars_of_fortune:set_random_map
schedule function pillars_of_fortune:start_game 200t
# execute as @a unless score @s pillars_of_fortune.is_alive matches 1 run gamemode creative @s[scores={pillars_of_fortune.is_in_party=1}]
# execute as @a unless score @s pillars_of_fortune.is_alive matches 1 run effect give @s[scores={pillars_of_fortune.is_in_party=1}] invisibility infinite 0 true
