execute as @a[scores={pillars_of_fortune.join=1..}] at @s run function pillars_of_fortune:party/on_join_trigger
execute as @a[scores={pillars_of_fortune.leave=1..}] at @s run function pillars_of_fortune:party/on_leave_trigger

execute as @a[scores={pillars_of_fortune.just_joined_server=1..}] at @s run function pillars_of_fortune:party/on_joined_server

execute store result score #current_player_count pillars_of_fortune.variables if entity @a[scores={pillars_of_fortune.is_in_party=1..}]
execute if score #previous_player_count pillars_of_fortune.variables > #current_player_count pillars_of_fortune.variables run function pillars_of_fortune:party/on_left_server
scoreboard players operation #previous_player_count pillars_of_fortune.variables = #current_player_count pillars_of_fortune.variables

execute if score #game_active pillars_of_fortune.variables matches 1 in pillars_of_fortune:main run function pillars_of_fortune:game/tick_game
execute if score #pre_game_active pillars_of_fortune.variables matches 1 in pillars_of_fortune:main run function pillars_of_fortune:game/pre_game/tick_pregame

execute unless entity @e[type=marker,tag=pillars_of_fortune.world_spawn, distance=..0.9] run kill @e[type=marker,tag=pillars_of_fortune.world_spawn]
execute if entity @e[type=marker,tag=pillars_of_fortune.world_spawn, distance=0.9..] run summon marker ~ ~ ~ {Tags: ["pillars_of_fortune.world_spawn"]}
