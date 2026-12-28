tellraw @s {text:"Summoned arrow rain!",color:yellow}
playsound entity.arrow.hit block @s
title @s title {text:"Incoming arrow rain!",color:red}

summon minecraft:arrow ~ ~50 ~ {pickup:0b}
summon minecraft:arrow ~1 ~60 ~ {pickup:0b}
summon minecraft:arrow ~-1 ~70 ~ {pickup:0b}
summon minecraft:arrow ~ ~80 ~1 {pickup:0b}
summon minecraft:arrow ~ ~90 ~-1 {pickup:0b}
summon minecraft:arrow ~1 ~100 ~1 {pickup:0b}
summon minecraft:arrow ~1 ~110 ~-1 {pickup:0b}
summon minecraft:arrow ~-1 ~55 ~1 {pickup:0b}
summon minecraft:arrow ~-1 ~65 ~-1 {pickup:0b}
summon minecraft:arrow ~2 ~75 ~ {pickup:0b}
summon minecraft:arrow ~-2 ~85 ~ {pickup:0b}
summon minecraft:arrow ~ ~95 ~2 {pickup:0b}
summon minecraft:arrow ~ ~105 ~-2 {pickup:0b}
summon minecraft:arrow ~1.5 ~115 ~1.5 {pickup:0b}
summon minecraft:arrow ~-1.5 ~45 ~-1.5 {pickup:0b}