tellraw @s {text:"Have a flower!",color:yellow}
scoreboard objectives add pillars_of_fortune.flower dummy
execute store result score @s pillars_of_fortune.flower run random value 1..12

setblock ~ ~-1 ~ grass_block
execute at @s[scores={pillars_of_fortune.flower=1}] run setblock ~ ~ ~ dandelion
execute at @s[scores={pillars_of_fortune.flower=2}] run setblock ~ ~ ~ poppy
execute at @s[scores={pillars_of_fortune.flower=3}] run setblock ~ ~ ~ blue_orchid
execute at @s[scores={pillars_of_fortune.flower=4}] run setblock ~ ~ ~ allium
execute at @s[scores={pillars_of_fortune.flower=5}] run setblock ~ ~ ~ azure_bluet
execute at @s[scores={pillars_of_fortune.flower=6}] run setblock ~ ~ ~ red_tulip
execute at @s[scores={pillars_of_fortune.flower=7}] run setblock ~ ~ ~ orange_tulip
execute at @s[scores={pillars_of_fortune.flower=8}] run setblock ~ ~ ~ white_tulip
execute at @s[scores={pillars_of_fortune.flower=9}] run setblock ~ ~ ~ pink_tulip
execute at @s[scores={pillars_of_fortune.flower=10}] run setblock ~ ~ ~ oxeye_daisy
execute at @s[scores={pillars_of_fortune.flower=11}] run setblock ~ ~ ~ cornflower
execute at @s[scores={pillars_of_fortune.flower=12}] run setblock ~ ~ ~ lily_of_the_valley