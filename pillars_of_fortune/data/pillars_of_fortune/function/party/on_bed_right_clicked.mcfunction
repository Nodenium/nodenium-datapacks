execute store result score @s pillars_of_fortune.lobby_item_use_cooldown run time query gametime
scoreboard players add @s pillars_of_fortune.lobby_item_use_cooldown 6
schedule function pillars_of_fortune:party/reset_right_click_cooldown 6t append

execute unless score #pre_game_active pillars_of_fortune.variables matches 1 run return 0

playsound minecraft:block.wool.place record
execute unless score @s pillars_of_fortune.leave_party_timer matches 1.. run return run function pillars_of_fortune:party/pending_leave
execute if score @s pillars_of_fortune.leave_party_timer matches 1.. run return run function pillars_of_fortune:party/cancel_leave