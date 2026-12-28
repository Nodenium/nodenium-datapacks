tellraw @s {text:"Given enchanting supplies!",color:yellow}
setblock ~ ~-1 ~ enchanting_table
# setblock ~ ~-1 ~ anvil
summon experience_orb ~ ~ ~ {Value:2920}
give @s lapis_lazuli 9
# loot give @s loot {pools:[{rolls:1,entries:[{type:"minecraft:item",name:"minecraft:book",modifier:{type:"minecraft:enchant_with_levels",levels:30}}]}]}