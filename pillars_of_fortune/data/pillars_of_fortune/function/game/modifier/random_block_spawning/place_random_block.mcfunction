data merge storage pillars_of_fortune:temp {block:"minecraft:air"}
execute store result score #rx pillars_of_fortune.variables run random value -23..23
execute store result score #rz pillars_of_fortune.variables run random value -23..23
execute store result score #ry pillars_of_fortune.variables run random value -64..-18
execute store result storage pillars_of_fortune:temp x int 1 run scoreboard players get #rx pillars_of_fortune.variables
execute store result storage pillars_of_fortune:temp y int 1 run scoreboard players get #ry pillars_of_fortune.variables
execute store result storage pillars_of_fortune:temp z int 1 run scoreboard players get #rz pillars_of_fortune.variables
loot spawn 0 -100 0 loot pillars_of_fortune:block
execute positioned 0 -100 0 run tag @e[type=item,distance=..1,limit=1] add pillars_of_fortune.item_to_place
execute positioned 0 -100 0 as @e[type=item,tag=pillars_of_fortune.item_to_place] run data modify storage pillars_of_fortune:temp block set from entity @s Item.id
kill @e[type=item,tag=pillars_of_fortune.item_to_place]

function pillars_of_fortune:game/modifier/random_block_spawning/place_block with storage pillars_of_fortune:temp
data remove storage pillars_of_fortune:temp x
data remove storage pillars_of_fortune:temp y
data remove storage pillars_of_fortune:temp z
data remove storage pillars_of_fortune:temp block