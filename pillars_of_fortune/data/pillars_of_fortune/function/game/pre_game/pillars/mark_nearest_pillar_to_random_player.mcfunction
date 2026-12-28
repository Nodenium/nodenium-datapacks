tag @s add pillars_of_fortune.self
execute at @a[tag=!pillars_of_fortune.self, scores={pillars_of_fortune.is_in_party=1}, limit=1, sort=random] align xyz as @e[type=marker,tag=pillars_of_fortune.pillar, tag=!pillars_of_fortune.claimed, limit=1,sort=nearest] run tag @s add pillars_of_fortune.claiming
tag @s remove pillars_of_fortune.self