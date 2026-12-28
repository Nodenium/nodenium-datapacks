execute if score #current_player_count pillars_of_fortune.variables matches ..1 run function pillars_of_fortune:game/pre_game/pillars/mark_random_pillar
execute if score #current_player_count pillars_of_fortune.variables matches 2.. run function pillars_of_fortune:game/pre_game/pillars/mark_nearest_pillar_to_random_player

function pillars_of_fortune:game/pre_game/helper/name_marker
tp @s @e[type=marker,tag=pillars_of_fortune.claiming, tag=!pillars_of_fortune.claimed,limit=1]
tag @e[type=marker,tag=pillars_of_fortune.claiming, tag=!pillars_of_fortune.claimed] add pillars_of_fortune.claimed
tag @e[type=marker,tag=pillars_of_fortune.claimed] remove pillars_of_fortune.claiming