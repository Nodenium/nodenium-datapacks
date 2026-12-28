function pillars_of_fortune:game/pre_game/helper/get_player_name

data modify storage pillars_of_fortune:party players append value {name:"placeholder"}
data modify storage pillars_of_fortune:party players[-1].name set from storage pillars_of_fortune:player_name name