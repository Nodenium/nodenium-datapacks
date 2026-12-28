kill @e[type=marker,tag=pillars_of_fortune.pillar,distance=..20]
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~ {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.center"]}

execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~19 {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~13 ~ ~13 {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~19 ~ ~ {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~13 ~ ~-13 {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~ ~ ~-19 {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~-13 ~ ~-13 {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~-19 ~ ~ {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}
execute at @s align xyz positioned ~0.5 ~ ~0.5 run summon marker ~-13 ~ ~13 {Tags:["pillars_of_fortune.pillar","pillars_of_fortune.to_be_rotated"]}

execute as @e[type=marker,tag=pillars_of_fortune.to_be_rotated] at @s facing entity @e[type=marker,tag=pillars_of_fortune.center,limit=1] feet run tp @s ~ ~ ~ ~ ~
tag @e[type=marker,tag=pillars_of_fortune.to_be_rotated] remove pillars_of_fortune.to_be_rotated
kill @e[tag=pillars_of_fortune.center]