# say try_rejoin_game
execute if score #current_player_count pillars_of_fortune.variables matches 8.. run return run function pillars_of_fortune:party/leave_party
execute if score #game_active pillars_of_fortune.variables matches 1 run return run function pillars_of_fortune:game/make_spectator
execute if score #pre_game_active pillars_of_fortune.variables matches 1 run return run function pillars_of_fortune:party/join_party