tellraw @s {text:"Summoned TNT Minecart!",color:yellow}
setblock ~ ~ ~ rail
summon tnt_minecart ~ ~ ~
setblock ~ ~ ~ rail[shape=east_west]
execute as @s[y_rotation=-45..45] run setblock ~ ~ ~ rail
execute as @s[y_rotation=135..180] run setblock ~ ~ ~ rail
execute as @s[y_rotation=-180..-135] run setblock ~ ~ ~ rail