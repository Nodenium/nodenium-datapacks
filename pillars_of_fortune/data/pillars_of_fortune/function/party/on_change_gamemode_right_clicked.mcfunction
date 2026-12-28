execute store result score @s pillars_of_fortune.lobby_item_use_cooldown run time query gametime
scoreboard players add @s pillars_of_fortune.lobby_item_use_cooldown 6
schedule function pillars_of_fortune:party/reset_right_click_cooldown 6t append

execute unless score #pre_game_active pillars_of_fortune.variables matches 1 run return 0

scoreboard players add @s pillars_of_fortune.preferred_gamemode 1
scoreboard players set @s[scores={pillars_of_fortune.preferred_gamemode=3..}] pillars_of_fortune.preferred_gamemode 0

playsound minecraft:ui.button.click record @s ~ ~ ~ 0.4 1.7
function pillars_of_fortune:game/pre_game/items/set_change_gamemode_item
function pillars_of_fortune:game/pre_game/items/gamemode_voted_message