scoreboard players set @s pillars_of_fortune.is_in_party 1
execute as @s unless dimension pillars_of_fortune:main run function pillars_of_fortune:game/pre_game/return_marker/set_return_marker with entity @s

function pillars_of_fortune:party/add_to_party_list
function pillars_of_fortune:party/join_game
# say joined