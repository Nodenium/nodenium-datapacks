scoreboard players set #dim_exists pillars_of_fortune.variables 0
execute in pillars_of_fortune:main run scoreboard players set #dim_exists pillars_of_fortune.variables 1
execute if score #dim_exists pillars_of_fortune.variables matches 0 run return run tellraw @a[scores={pillars_of_fortune.is_in_party=1..}] {text:"The Pillars of Fortune dimension does not exist. Try restarting the world.",color:"yellow"}

data remove storage pillars_of_fortune:party players
function pillars_of_fortune:reset_game
execute in pillars_of_fortune:main run function pillars_of_fortune:reset_map

scoreboard players set #pre_game_active pillars_of_fortune.variables 1

schedule clear pillars_of_fortune:start_game
schedule clear pillars_of_fortune:game/pre_game/countdown/countdown_loop

execute as @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run scoreboard players enable @s pillars_of_fortune.join

execute as @a[scores={pillars_of_fortune.is_in_party=1}] at @s run function pillars_of_fortune:party/join_party
# execute unless score @s pillars_of_fortune.is_in_party matches 1 in pillars_of_fortune:main run function pillars_of_fortune:party/join_party

execute if score #current_player_count pillars_of_fortune.variables matches ..1 run function pillars_of_fortune:game/pre_game/countdown/not_enough_players