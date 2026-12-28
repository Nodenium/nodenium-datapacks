tellraw @s {text:"You have been randomly scaled!",color:yellow}
scoreboard objectives add pillars_of_fortune.random_scale dummy
execute store result score @s pillars_of_fortune.random_scale run random value 0..5

attribute @s[scores={pillars_of_fortune.random_scale=0}] scale base set 0.2
attribute @s[scores={pillars_of_fortune.random_scale=1}] scale base set 0.5
attribute @s[scores={pillars_of_fortune.random_scale=2}] scale base set 0.7
attribute @s[scores={pillars_of_fortune.random_scale=3}] scale base set 1.2
attribute @s[scores={pillars_of_fortune.random_scale=4}] scale base set 1.3
attribute @s[scores={pillars_of_fortune.random_scale=5}] scale base set 1.5

scoreboard objectives remove pillars_of_fortune.random_scale

schedule function pillars_of_fortune:game/modifier/events/scale_randomly 400t