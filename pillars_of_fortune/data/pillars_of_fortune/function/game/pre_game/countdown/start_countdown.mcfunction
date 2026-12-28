scoreboard players set #countdown_active pillars_of_fortune.variables 1

execute if score #long_countdown pillars_of_fortune.variables matches 1 run scoreboard players set #countdown pillars_of_fortune.variables 16
execute if score #long_countdown pillars_of_fortune.variables matches 0 run scoreboard players set #countdown pillars_of_fortune.variables 11

scoreboard players set #long_countdown pillars_of_fortune.variables 0

schedule clear pillars_of_fortune:game/pre_game/countdown/countdown_loop
function pillars_of_fortune:game/pre_game/countdown/countdown_loop