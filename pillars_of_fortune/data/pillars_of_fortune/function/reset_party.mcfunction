execute as @a[scores={pillars_of_fortune.is_in_party=1}] run function pillars_of_fortune:party/leave_party
scoreboard players reset @a pillars_of_fortune.is_in_party
scoreboard players reset @a pillars_of_fortune.is_online
scoreboard players reset @a pillars_of_fortune.is_alive