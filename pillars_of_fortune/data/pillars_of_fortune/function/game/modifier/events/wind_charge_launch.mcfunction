tellraw @s {text:"You have been launched!",color:yellow}
summon wind_charge ~ ~ ~ {Motion:[0,-1,0]}
summon armor_stand ~ ~-2 ~ {Invisible:true, Tags:["pillars_of_fortune.wind_charge_sacrifice"]}

schedule function pillars_of_fortune:game/modifier/events/clear/wind_charge_launch 2t
