execute unless entity @s[scores={pillars_of_fortune.is_alive=1}] run return 0
tellraw @s {text:"You have been swapped with another player!",color:yellow}
execute if entity @s[tag=pillars_of_fortune.swapped_player_2] run return run tag @s remove pillars_of_fortune.swapped_player_2
execute if entity @s[tag=pillars_of_fortune.swapped] run return 0


summon marker ~ ~ ~ {Tags:["pillars_of_fortune.swap_marker"]}
tag @s add pillars_of_fortune.self

# If uneven player count, tag last player
execute unless entity @a[tag=!pillars_of_fortune.self,tag=!pillars_of_fortune.swapped,scores={pillars_of_fortune.is_alive=1}] run tag @a[limit=1,sort=random,tag=!pillars_of_fortune.self,scores={pillars_of_fortune.is_alive=1}] add pillars_of_fortune.last_to_swap
tag @a[limit=1,tag=pillars_of_fortune.last_to_swap] remove pillars_of_fortune.swapped

# Tag random player to swap with
tag @a[limit=1,sort=random,tag=!pillars_of_fortune.self,tag=!pillars_of_fortune.swapped,scores={pillars_of_fortune.is_alive=1}] add pillars_of_fortune.to_swap

# tp marker to player B
tp @e[type=marker,tag=pillars_of_fortune.swap_marker,limit=1] @a[tag=pillars_of_fortune.to_swap,limit=1]

# tp player B to player A
tp @a[tag=pillars_of_fortune.to_swap, limit=1] @s
playsound minecraft:entity.player.tp player @a[tag=pillars_of_fortune.to_swap, limit=1]
execute at @a[tag=pillars_of_fortune.to_swap, limit=1] run particle minecraft:portal ~ ~ ~ 0.3 0.8 0.3 0.1 200
# tp player A to marker
tp @s @e[type=marker,tag=pillars_of_fortune.swap_marker,limit=1]
playsound minecraft:entity.player.tp player @s
execute at @s run particle minecraft:portal ~ ~ ~ 0.3 0.8 0.3 0.1 200
# Cleanup
kill @e[type=marker,tag=pillars_of_fortune.swap_marker]
tag @s remove pillars_of_fortune.self

tag @s add pillars_of_fortune.swapped
tag @a[tag=pillars_of_fortune.to_swap, limit=1] add pillars_of_fortune.swapped
tag @a[tag=pillars_of_fortune.to_swap, tag=!pillars_of_fortune.last_to_swap, limit=1] add pillars_of_fortune.swapped_player_2
tag @a[tag=pillars_of_fortune.to_swap, limit=1] remove pillars_of_fortune.to_swap
tag @a[tag=pillars_of_fortune.last_to_swap, limit=1] remove pillars_of_fortune.last_to_swap

# If everyone swapped, remove swapped tag from everyone
execute unless entity @a[tag=!pillars_of_fortune.swapped] run tag @a remove pillars_of_fortune.swapped

# In case the function is run for one player, reset the tags
schedule function pillars_of_fortune:game/modifier/events/clear/swap_players 1t