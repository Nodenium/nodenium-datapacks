summon minecraft:tnt ~ ~ ~ {Tags:["pillars_of_fortune.new_tnt"]}
# execute as @e[type=minecraft:tnt,tag=pillars_of_fortune.new_tnt] store result entity @s fuse short 1 run random value 40..80
tag @e[type=minecraft:tnt,tag=pillars_of_fortune.new_tnt] remove pillars_of_fortune.new_tnt
playsound entity.tnt.primed block