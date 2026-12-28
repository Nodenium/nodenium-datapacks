tellraw @s {text:"Summoned Anvil!",color:yellow}
setblock ~ ~48 ~ anvil
playsound minecraft:block.anvil.place block @s
title @s title {text:"Anvil Incoming!",color:red}