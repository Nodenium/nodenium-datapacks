scoreboard players enable @s pillars_of_fortune.join
scoreboard players set @s pillars_of_fortune.join 0

execute if score #game_active pillars_of_fortune.variables matches 1 run return run tellraw @s {text:"The game has already started!", color:"red"}
execute if score #current_player_count pillars_of_fortune.variables matches 8.. run return run tellraw @s {text:"The game is already full!", color:"red"}
execute as @s[scores={pillars_of_fortune.is_in_party=1..}] run return run tellraw @s {text:"You are already in the game!", color:"red"}
# execute if score #pre_game_active pillars_of_fortune.variables matches 1 run return run function pillars_of_fortune:start_game
# execute unless score #pre_game_active pillars_of_fortune.variables matches 1 run return run function pillars_of_fortune:start_game

function pillars_of_fortune:party/join_party