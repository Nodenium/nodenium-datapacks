tellraw @s {text:"Summoned one warden!",color:yellow}
execute unless score #warden_spawned pillars_of_fortune.variables matches 1 at @a[limit=1,sort=random] run summon minecraft:warden ~ ~ ~ {Brain: {memories: {"minecraft:dig_cooldown":{value: {}, ttl: 1200L}, "minecraft:is_emerging": {value: {}, ttl: 85L}}}}

scoreboard players set #warden_spawned pillars_of_fortune.variables 1
schedule function pillars_of_fortune:game/modifier/events/helper/remove_warden_spawned_score 1t