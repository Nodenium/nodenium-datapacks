execute as @a[scores={pillars_of_fortune.is_in_party=1..},x=24,y=-46,z=-23,dx=1,dy=384,dz=48] at @s run tp @s 23 ~ ~
execute as @a[scores={pillars_of_fortune.is_in_party=1..},x=-25,y=-46,z=-23,dx=1,dy=384,dz=48] at @s run tp @s -23 ~ ~
execute as @a[scores={pillars_of_fortune.is_in_party=1..},x=-23,y=-46,z=24,dx=48,dy=384,dz=1] at @s run tp @s ~ ~ 23
execute as @a[scores={pillars_of_fortune.is_in_party=1..},x=-23,y=-46,z=-25,dx=48,dy=384,dz=1] at @s run tp @s ~ ~ -23

execute as @a[scores={pillars_of_fortune.is_in_party=1..},x=-24,y=-90,z=-24,dx=48,dy=10,dz=48] run damage @s 10000 minecraft:out_of_world

function pillars_of_fortune:game/reset_ceiling
function pillars_of_fortune:game/reset_walls

execute as @a[scores={pillars_of_fortune.is_alive=1..}] if score @s pillars_of_fortune.deaths matches 1.. run function pillars_of_fortune:game/make_spectator
execute as @a[scores={pillars_of_fortune.is_alive=1..}] if score @s pillars_of_fortune.deaths matches 1.. run function pillars_of_fortune:game/on_death
execute if score #game_ticks pillars_of_fortune.variables matches 0.. run scoreboard players remove #game_ticks pillars_of_fortune.variables 1
execute store result bossbar pillars_of_fortune:timer value run scoreboard players get #game_ticks pillars_of_fortune.variables

# execute if score #game_ticks pillars_of_fortune.variables matches ..0 run function pillars_of_fortune:reset_game
execute if score #game_ticks pillars_of_fortune.variables matches 600 run function pillars_of_fortune:game/sudden_death/almost_sudden_death_message
execute if score #game_ticks pillars_of_fortune.variables matches 0 run function pillars_of_fortune:game/sudden_death/start_sudden_death

execute if score #selected_gamemode pillars_of_fortune.variables matches 1 run function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block

execute if score #selected_gamemode pillars_of_fortune.variables matches 2 as @a[scores={pillars_of_fortune.is_alive=1}] run function pillars_of_fortune:game/modifier/one_slot/enforce_locked_slots
execute if score #selected_gamemode pillars_of_fortune.variables matches 2 in pillars_of_fortune:main run kill @e[type=minecraft:item]
execute if score #selected_gamemode pillars_of_fortune.variables matches 2 as @a[scores={pillars_of_fortune.is_alive=1}] at @s unless items entity @s hotbar.0 * run function pillars_of_fortune:game/give_random_item

# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block
# function pillars_of_fortune:game/modifier/random_block_spawning/place_random_block

