execute if score #game_active pillars_of_fortune.variables matches 0 run return 0
scoreboard players operation #last_cycle pillars_of_fortune.variables = #cycle pillars_of_fortune.variables
# Decrement bar
scoreboard players remove #timer pillars_of_fortune.variables 1

execute if score #timer pillars_of_fortune.variables matches ..0 if score #game_ticks pillars_of_fortune.variables matches ..-1 run scoreboard players remove #tnt_timer pillars_of_fortune.variables 1
execute if score #timer pillars_of_fortune.variables matches ..0 if score #game_ticks pillars_of_fortune.variables matches ..-1 if score #tnt_timer pillars_of_fortune.variables matches ..0 as @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] at @s run function pillars_of_fortune:game/sudden_death/bomb_player
execute if score #timer pillars_of_fortune.variables matches ..0 if score #game_ticks pillars_of_fortune.variables matches ..-1 if score #tnt_timer pillars_of_fortune.variables matches ..0 run scoreboard players set #tnt_timer pillars_of_fortune.variables 2
# Reset bar when empty
execute if score #timer pillars_of_fortune.variables matches ..0 as @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run function pillars_of_fortune:game/give_random_item
execute if score #timer pillars_of_fortune.variables matches ..0 run scoreboard players add #cycle pillars_of_fortune.variables 1
execute if score #timer pillars_of_fortune.variables matches ..0 run scoreboard players set #timer pillars_of_fortune.variables 10

# Cap pillars_of_fortune.variables
execute if score #cycle pillars_of_fortune.variables matches 101.. run scoreboard players set #cycle pillars_of_fortune.variables 100

# Display bar state
execute if score #timer pillars_of_fortune.variables matches 10 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌▌▌▌▌▌▌▌","color":"green"},{"text":"","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 9 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌▌▌▌▌▌▌","color":"green"},{"text":"▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 8 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌▌▌▌▌▌","color":"green"},{"text":"▌▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 7 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌▌▌▌▌","color":"green"},{"text":"▌▌▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 6 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌▌▌▌","color":"green"},{"text":"▌▌▌▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 5 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌▌▌","color":"green"},{"text":"▌▌▌▌▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 4 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌▌","color":"green"},{"text":"▌▌▌▌▌▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 3 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌▌","color":"green"},{"text":"▌▌▌▌▌▌▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 2 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌▌","color":"green"},{"text":"▌▌▌▌▌▌▌▌","color":"dark_gray"}]
execute if score #timer pillars_of_fortune.variables matches 1 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] actionbar ["Next item in: ",{"text":"▌","color":"green"},{"text":"▌▌▌▌▌▌▌▌▌","color":"dark_gray"}]

# Schedule next call based on pillars_of_fortune.variables stage
execute if score #cycle pillars_of_fortune.variables matches 0..9 run schedule function pillars_of_fortune:game/game_loop 8t
execute if score #cycle pillars_of_fortune.variables matches 10..21 run schedule function pillars_of_fortune:game/game_loop 7t
execute if score #cycle pillars_of_fortune.variables matches 22..35 run schedule function pillars_of_fortune:game/game_loop 6t
execute if score #cycle pillars_of_fortune.variables matches 36.. run schedule function pillars_of_fortune:game/game_loop 5t

scoreboard players set #cycles_per_event pillars_of_fortune.variables 5
scoreboard players operation #check_play_event pillars_of_fortune.variables = #cycle pillars_of_fortune.variables
scoreboard players operation #check_play_event pillars_of_fortune.variables %= #cycles_per_event pillars_of_fortune.variables

execute unless score #cycle pillars_of_fortune.variables = #last_cycle pillars_of_fortune.variables \
if score #cycle pillars_of_fortune.variables matches 10.. if score #check_play_event pillars_of_fortune.variables matches 0 run \
function pillars_of_fortune:game/play_random_event


# execute if score #cycle pillars_of_fortune.variables matches 10 unless score #last_cycle pillars_of_fortune.variables matches 10 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 16 unless score #last_cycle pillars_of_fortune.variables matches 16 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 22 unless score #last_cycle pillars_of_fortune.variables matches 22 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 29 unless score #last_cycle pillars_of_fortune.variables matches 29 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 36 unless score #last_cycle pillars_of_fortune.variables matches 36 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 44 unless score #last_cycle pillars_of_fortune.variables matches 44 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 53 unless score #last_cycle pillars_of_fortune.variables matches 53 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 64 unless score #last_cycle pillars_of_fortune.variables matches 64 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 74 unless score #last_cycle pillars_of_fortune.variables matches 74 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 84 unless score #last_cycle pillars_of_fortune.variables matches 84 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 94 unless score #last_cycle pillars_of_fortune.variables matches 94 run function pillars_of_fortune:game/play_random_event
# execute if score #cycle pillars_of_fortune.variables matches 10.. run scoreboard players operation #cycle pillars_of_fortune.variables %= 5 pillars_of_fortune.variables
# execute unless score #lava_y pillars_of_fortune.variables matches -35.. run function pillars_of_fortune:game/modifier/lava_rising/rise_lava

# scoreboard players set #two pillars_of_fortune.variables 2
# scoreboard players operation #divisible_by_two pillars_of_fortune.variables = #cycle pillars_of_fortune.variables
# scoreboard players operation #divisible_by_two pillars_of_fortune.variables %= #two pillars_of_fortune.variables

# execute unless score #last_cycle pillars_of_fortune.variables = #cycle pillars_of_fortune.variables if score #divisible_by_two pillars_of_fortune.variables matches 0 run function pillars_of_fortune:game/modifier/lava_rising/rise_lava

# scoreboard players set #three pillars_of_fortune.variables 3
# scoreboard players operation #divisible_by_three pillars_of_fortune.variables = #cycle pillars_of_fortune.variables
# scoreboard players operation #divisible_by_three pillars_of_fortune.variables %= #three pillars_of_fortune.variables

# execute unless score #last_cycle pillars_of_fortune.variables = #cycle pillars_of_fortune.variables if score #divisible_by_three pillars_of_fortune.variables matches 0 run function pillars_of_fortune:game/modifier/lava_rising/rise_lava

# scoreboard players set #one pillars_of_fortune.variables 1
# scoreboard players operation #divisible_by_one pillars_of_fortune.variables = #cycle pillars_of_fortune.variables
# scoreboard players operation #divisible_by_one pillars_of_fortune.variables %= #one pillars_of_fortune.variables

# execute unless score #last_cycle pillars_of_fortune.variables = #cycle pillars_of_fortune.variables if score #divisible_by_one pillars_of_fortune.variables matches 0 run function pillars_of_fortune:game/modifier/lava_rising/rise_lava


# scoreboard players set #three pillars_of_fortune.variables 3
# scoreboard players operation #divisible_by_three pillars_of_fortune.variables = #cycle pillars_of_fortune.variables
# scoreboard players operation #divisible_by_three pillars_of_fortune.variables %= #three pillars_of_fortune.variables

# execute unless score #last_cycle pillars_of_fortune.variables = #cycle pillars_of_fortune.variables if score #divisible_by_three pillars_of_fortune.variables matches 0 run function pillars_of_fortune:game/modifier/border_shrinking/shrink_border
# execute unless score #last_cycle pillars_of_fortune.variables = #cycle pillars_of_fortune.variables if score #divisible_by_three pillars_of_fortune.variables matches 0 run tell deborn hi deborn
# function pillars_of_fortune:game/modifier/border_shrinking/shrink_border