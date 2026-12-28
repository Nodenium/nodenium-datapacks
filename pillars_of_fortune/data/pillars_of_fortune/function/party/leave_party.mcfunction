
execute unless score @s pillars_of_fortune.is_in_party matches 1.. run return run tellraw @s {text:"You already left the game!", color:"red"}
function pillars_of_fortune:game/pre_game/return_marker/return_to_marker with entity @s

scoreboard players set @s pillars_of_fortune.is_in_party 0

function pillars_of_fortune:party/on_left_server
title @s actionbar ""
bossbar remove pillars_of_fortune:timer

function pillars_of_fortune:reset_attributes