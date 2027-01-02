scoreboard players remove #alive_player_count pillars_of_fortune.variables 1
scoreboard players set @s pillars_of_fortune.is_alive 0
execute unless score #game_ticks pillars_of_fortune.variables matches ..1301 run scoreboard players remove #game_ticks pillars_of_fortune.variables 600
execute if score #alive_player_count pillars_of_fortune.variables matches ..1 if score #game_active pillars_of_fortune.variables matches 1.. run function pillars_of_fortune:game/declare_winner