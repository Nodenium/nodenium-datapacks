scoreboard players remove #countdown pillars_of_fortune.variables 1


execute if score #countdown pillars_of_fortune.variables matches 10 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] times 0 20 20
execute if score #countdown pillars_of_fortune.variables matches 15 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] times 0 20 20


execute if score #countdown pillars_of_fortune.variables matches 15 at @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run playsound minecraft:block.note_block.hat record @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}]
execute if score #countdown pillars_of_fortune.variables matches 10 at @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run playsound minecraft:block.note_block.hat record @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}]
execute if score #countdown pillars_of_fortune.variables matches 1..5 at @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run playsound minecraft:block.note_block.hat record @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}]
execute if score #countdown pillars_of_fortune.variables matches 0 at @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] run playsound minecraft:block.note_block.pling record @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] ~ ~ ~ 1 2

execute if score #countdown pillars_of_fortune.variables matches 10 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] title {"text":"10","color":"yellow"}
execute if score #countdown pillars_of_fortune.variables matches 5 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] title {"text":"5","color":"red"}
execute if score #countdown pillars_of_fortune.variables matches 4 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] title {"text":"4","color":"red"}
execute if score #countdown pillars_of_fortune.variables matches 3 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] title {"text":"3","color":"red"}
execute if score #countdown pillars_of_fortune.variables matches 2 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] title {"text":"2","color":"red"}
execute if score #countdown pillars_of_fortune.variables matches 1 run title @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] title {"text":"1","color":"red"}


execute if score #countdown pillars_of_fortune.variables matches 15 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game starts in ","color":"yellow"},{"text":"15","color":"gold"},{"text":" seconds!","color":"yellow"}]
execute if score #countdown pillars_of_fortune.variables matches 10 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game starts in ","color":"yellow"},{"text":"10","color":"gold"},{"text":" seconds!","color":"yellow"}]
execute if score #countdown pillars_of_fortune.variables matches 5 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game starts in ","color":"yellow"},{"text":"5","color":"red"},{"text":" seconds!","color":"yellow"}]
execute if score #countdown pillars_of_fortune.variables matches 4 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game starts in ","color":"yellow"},{"text":"4","color":"red"},{"text":" seconds!","color":"yellow"}]
execute if score #countdown pillars_of_fortune.variables matches 3 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game starts in ","color":"yellow"},{"text":"3","color":"red"},{"text":" seconds!","color":"yellow"}]
execute if score #countdown pillars_of_fortune.variables matches 2 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game starts in ","color":"yellow"},{"text":"2","color":"red"},{"text":" seconds!","color":"yellow"}]
execute if score #countdown pillars_of_fortune.variables matches 1 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game starts in ","color":"yellow"},{"text":"1","color":"red"},{"text":" second!","color":"yellow"}]
execute if score #countdown pillars_of_fortune.variables matches 0 run tellraw @a[scores={pillars_of_fortune.is_in_party=1.., pillars_of_fortune.is_alive=1..}] [{"text":"The game has started! Good luck! ","color":"green"}]

execute if score #countdown pillars_of_fortune.variables matches 1.. run schedule function pillars_of_fortune:game/pre_game/countdown/countdown_loop 20t

execute if score #countdown pillars_of_fortune.variables matches 0 run function pillars_of_fortune:game/pre_game/countdown/go
execute if score #countdown pillars_of_fortune.variables matches 0 run scoreboard players set #countdown_active pillars_of_fortune.variables 0