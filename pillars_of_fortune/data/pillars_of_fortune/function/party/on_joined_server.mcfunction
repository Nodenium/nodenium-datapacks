#say on_joined_server
scoreboard players reset @s pillars_of_fortune.just_joined_server
scoreboard players enable @s pillars_of_fortune.join
scoreboard players enable @s pillars_of_fortune.leave

execute unless score @s pillars_of_fortune.is_in_party matches 1 run return fail 
execute if score @s pillars_of_fortune.is_online matches 1 run return fail

function pillars_of_fortune:party/try_rejoin_game
scoreboard players set @s pillars_of_fortune.is_online 1