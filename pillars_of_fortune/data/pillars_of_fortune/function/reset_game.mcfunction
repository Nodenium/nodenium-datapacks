schedule clear pillars_of_fortune:game/game_loop
function pillars_of_fortune:game/pre_game/countdown/stop_countdown
function pillars_of_fortune:game/reset_walls
function pillars_of_fortune:game/reset_ceiling
scoreboard players set #timer pillars_of_fortune.variables 1
scoreboard players set #cycle pillars_of_fortune.variables 0
scoreboard players set #game_active pillars_of_fortune.variables 0
scoreboard players set #pre_game_active pillars_of_fortune.variables 0
scoreboard players set #current_player_count pillars_of_fortune.variables 0
scoreboard players set #alive_player_count pillars_of_fortune.variables 0
scoreboard players set #countdown_active pillars_of_fortune.variables 0
scoreboard players set #countdown pillars_of_fortune.variables 0
scoreboard players set #lava_y pillars_of_fortune.variables -64
scoreboard players set #border_size pillars_of_fortune.variables 32

execute at @e[type=marker,tag=pillars_of_fortune.pillar] run fill ~-1 ~ ~-1 ~1 ~2 ~1 air replace barrier

title @a[scores={pillars_of_fortune.is_in_party=1..}] actionbar ""
bossbar remove pillars_of_fortune:timer

# kill @e[type=marker,tag=pillars_of_fortune.pillar]
execute as @a[scores={pillars_of_fortune.is_in_party=1..}] run function pillars_of_fortune:reset_attributes