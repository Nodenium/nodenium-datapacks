execute if score #current_player_count pillars_of_fortune.variables matches ..1 run schedule function pillars_of_fortune:message/game_starting_soon 1t
execute if score #current_player_count pillars_of_fortune.variables matches 2.. unless score #countdown_active pillars_of_fortune.variables matches 1.. run function pillars_of_fortune:game/pre_game/countdown/start_countdown
