tellraw @s {text:"You have been put in a boat!",color:yellow}
scoreboard objectives add pillars_of_fortune.boat dummy
execute store result score @s pillars_of_fortune.boat run random value 0..8

data modify storage pillars_of_fortune:temp summon.rotation set from entity @s Rotation
function pillars_of_fortune:game/modifier/events/helper/summon_boat with storage pillars_of_fortune:temp summon

ride @s dismount
ride @s mount @e[type=#boat,limit=1,tag=pillars_of_fortune.unclaimed_boat] 
tag @e[type=#boat] remove pillars_of_fortune.unclaimed_boat

# Cleanup
scoreboard objectives remove pillars_of_fortune.boat
data remove storage pillars_of_fortune:temp summon