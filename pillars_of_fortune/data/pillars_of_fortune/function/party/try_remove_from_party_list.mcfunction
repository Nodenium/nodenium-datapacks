function pillars_of_fortune:party/try_remove_from_party_list_offline with storage pillars_of_fortune:temp players[-1]
scoreboard players remove #list_size pillars_of_fortune.variables 1
execute if score #list_size pillars_of_fortune.variables matches 1.. run data remove storage pillars_of_fortune:temp players[-1]
execute if score #list_size pillars_of_fortune.variables matches 1.. run function pillars_of_fortune:party/try_remove_from_party_list

#say try_remove_from_party_list