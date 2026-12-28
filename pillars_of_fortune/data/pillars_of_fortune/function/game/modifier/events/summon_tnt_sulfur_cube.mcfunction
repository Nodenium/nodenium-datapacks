tellraw @s {text:"Summoned a Sulfur Cube!",color:yellow}
execute positioned ~ ~ ~ rotated ~ 0 run summon sulfur_cube ^ ^ ^1.5 {equipment:{body:{id:"minecraft:tnt",count:1}},fuse:50,Size:1}
playsound minecraft:entity.tnt.primed block @s