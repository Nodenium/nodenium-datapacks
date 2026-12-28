scoreboard players set @s pillars_of_fortune.is_alive 1
scoreboard players set @s pillars_of_fortune.deaths 0

scoreboard players add #current_player_count pillars_of_fortune.variables 1
scoreboard players add #alive_player_count pillars_of_fortune.variables 1

tellraw @a[scores={pillars_of_fortune.is_in_party=1..}] ["",{"selector":"@s","color":"yellow"},{"text":" has joined (","color":"yellow"},{"score":{"name":"#current_player_count","objective":"pillars_of_fortune.variables"},"color":"aqua"},{"text":"/","color":"yellow"},{"text":"8","color":"aqua"},{"text":")!","color":"yellow"}]

function pillars_of_fortune:party/check_if_game_can_start

execute in pillars_of_fortune:main run spawnpoint @s 0 -16 0
execute as @s run attribute @s minecraft:fall_damage_multiplier base set 0
gamemode adventure
clear
xp set @s 0 levels
xp set @s 0 points
function pillars_of_fortune:game/pre_game/items/set_pre_game_items

effect give @s minecraft:instant_health 1 3 true
effect give @s minecraft:saturation 1 255 true
effect give @s minecraft:hunger 2 200 true

forceload add -2 -2 2 2
function pillars_of_fortune:game/pre_game/pillars/claim_pillar