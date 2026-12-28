# summon ender_dragon 0 -64 0
title @a[scores={pillars_of_fortune.is_in_party=1..}] times 0 60 20
title @a[scores={pillars_of_fortune.is_in_party=1..}] title [{"text":"Sudden Death!","color":"red"}]
tellraw @a[scores={pillars_of_fortune.is_in_party=1..}] [{"text":"Sudden Death!","color":"red"}]
scoreboard players set #game_ticks pillars_of_fortune.variables -1
scoreboard players set #cycle pillars_of_fortune.variables 100