schedule clear pillars_of_fortune:game/pre_game/countdown/countdown_loop

title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] times 0 20 20
title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] title {"text":"GO!","color":"green"}
scoreboard players set #game_active pillars_of_fortune.variables 1
scoreboard players set #pre_game_active pillars_of_fortune.variables 0

# difficulty normal
clear @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}]

# execute as @a to surpress command feedback
execute as @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run gamemode survival @s
execute at @e[type=marker,tag=pillars_of_fortune.pillar] in pillars_of_fortune:main run function pillars_of_fortune:game/pre_game/cages/remove_cages
execute as @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run attribute @s minecraft:fall_damage_multiplier base reset

kill @e[type=marker,tag=pillars_of_fortune.pillar]

# total game ticks
scoreboard players set #1000 pillars_of_fortune.variables 1000
scoreboard players operation #game_ticks pillars_of_fortune.variables = #current_player_count pillars_of_fortune.variables
scoreboard players operation #game_ticks pillars_of_fortune.variables *= #800 pillars_of_fortune.variables

bossbar remove pillars_of_fortune:timer
bossbar add pillars_of_fortune:timer {"text":"Time Remaining"}
bossbar set pillars_of_fortune:timer color green
execute store result bossbar pillars_of_fortune:timer max run scoreboard players get #game_ticks pillars_of_fortune.variables
execute store result bossbar pillars_of_fortune:timer value run scoreboard players get #game_ticks pillars_of_fortune.variables
bossbar set pillars_of_fortune:timer players @a[scores={pillars_of_fortune.is_in_party=1..}]

# pick a random players preferred gamemode
execute as @r[scores={pillars_of_fortune.is_in_party=1..}] run scoreboard players operation #selected_gamemode pillars_of_fortune.variables = @s pillars_of_fortune.preferred_gamemode
execute if score #selected_gamemode pillars_of_fortune.variables matches 0 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"Selected gamemode: ","color":"yellow"},{"text":"Classic","color":"green"},{"text":"!","color":"yellow"}]
execute if score #selected_gamemode pillars_of_fortune.variables matches 1 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"Selected gamemode: ","color":"yellow"},{"text":"Apocalpyse","color":"light_purple"},{"text":"!","color":"yellow"}]
execute if score #selected_gamemode pillars_of_fortune.variables matches 2 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"Selected gamemode: ","color":"yellow"},{"text":"One Slot","color":"gold"},{"text":"!","color":"yellow"}]

execute if score #selected_gamemode pillars_of_fortune.variables matches 1 run effect give @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] minecraft:glowing infinite 0 true

execute unless score #selected_gamemode pillars_of_fortune.variables matches 2 run function pillars_of_fortune:game/game_loop
