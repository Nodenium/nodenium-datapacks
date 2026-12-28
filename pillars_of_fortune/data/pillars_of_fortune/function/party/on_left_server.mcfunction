data modify storage pillars_of_fortune:temp players set from storage pillars_of_fortune:party players
execute store result score #list_size pillars_of_fortune.variables if data storage pillars_of_fortune:temp players[]
function pillars_of_fortune:party/try_remove_from_party_list
scoreboard players reset #list_size
data remove storage pillars_of_fortune:temp players

#say on_left_server