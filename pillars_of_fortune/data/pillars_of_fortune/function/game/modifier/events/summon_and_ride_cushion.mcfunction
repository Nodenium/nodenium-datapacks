tellraw @s {text:"You have been put on a cushion!",color:yellow}
scoreboard objectives add pillars_of_fortune.cushion dummy
execute store result score @s pillars_of_fortune.cushion run random value 0..15

data modify storage pillars_of_fortune:temp summon.rotation set from entity @s Rotation
function pillars_of_fortune:game/modifier/events/helper/summon_cushion with storage pillars_of_fortune:temp summon
execute if block ~ ~-1 ~ #air run setblock ~ ~-1 ~ glass
ride @s dismount
ride @s mount @e[type=cushion,limit=1,tag=pillars_of_fortune.unclaimed_cushion] 
tag @e[type=cushion] remove pillars_of_fortune.unclaimed_cushion

# Cleanup
scoreboard objectives remove pillars_of_fortune.cushion
data remove storage pillars_of_fortune:temp summon