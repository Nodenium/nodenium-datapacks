$execute if score $(name) pillars_of_fortune.is_in_party matches 0 run function pillars_of_fortune:party/remove_from_party_list {name:"$(name)"}
$execute unless entity $(name) run function pillars_of_fortune:party/remove_from_party_list {name:"$(name)"}
# say try_remove_from_party_list_offline