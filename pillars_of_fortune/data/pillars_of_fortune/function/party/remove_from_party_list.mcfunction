#say remove_from_party_list

$data remove storage pillars_of_fortune:party players[{name:"$(name)"}]
$execute if score #countdown_active pillars_of_fortune.variables matches 1 run tellraw @a {"text": "$(name) has left the party!","color":"yellow"}

# $scoreboard players set $(name) pillars_of_fortune.is_in_party 0
# $scoreboard players set $(name) pillars_of_fortune.is_alive 0
$execute if score $(name) pillars_of_fortune.is_alive matches 1 run function pillars_of_fortune:game/on_death

$scoreboard players reset $(name) pillars_of_fortune.is_online

$execute if score #game_active pillars_of_fortune.variables matches 1 run tellraw @a[scores={pillars_of_fortune.is_in_party=1}] {"color":"yellow","text":"$(name) was killed"}

execute if score #pre_game_active pillars_of_fortune.variables matches 1 if score #alive_player_count pillars_of_fortune.variables matches ..1 run function pillars_of_fortune:game/pre_game/countdown/not_enough_players


$tag @e[type=marker,name=$(name),limit=1,tag=pillars_of_fortune.pillar] remove pillars_of_fortune.claimed
$data remove entity @e[type=marker,name=$(name),limit=1,tag=pillars_of_fortune.pillar] CustomName