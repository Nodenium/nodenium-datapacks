function pillars_of_fortune:game/pre_game/helper/get_player_name

data modify entity @e[type=marker,tag=pillars_of_fortune.claiming,tag=!pillars_of_fortune.claimed,limit=1] CustomName set from storage pillars_of_fortune:player_name name