tellraw @s {text:"Placed a treasure chest!",color:yellow}

scoreboard objectives add pillars_of_fortune.chest dummy
execute store result score @s pillars_of_fortune.chest run random value 0..4

execute as @s[scores={pillars_of_fortune.chest=0}] run setblock ~ ~ ~ chest{LootTable:"chests/buried_treasure"}
execute as @s[scores={pillars_of_fortune.chest=1}] run setblock ~ ~ ~ chest{LootTable:"chests/end_city_treasure"}
execute as @s[scores={pillars_of_fortune.chest=2}] run setblock ~ ~ ~ chest{LootTable:"chests/ancient_city"}
execute as @s[scores={pillars_of_fortune.chest=3}] run setblock ~ ~ ~ chest{LootTable:"chests/shipwreck_treasure"}
execute as @s[scores={pillars_of_fortune.chest=4}] run setblock ~ ~ ~ chest{LootTable:"chests/village/village_toolsmith"}