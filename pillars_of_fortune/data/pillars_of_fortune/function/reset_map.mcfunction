fill -25 -17 -25 25 -64 25 air
# fill -25 319 -25 25 -64 25 air
# kill @e[type=marker,tag=pillars_of_fortune.pillar]
execute positioned 0 -129 0 in pillars_of_fortune:main run kill @e[type=!player, distance=0..]
execute unless score #map_id pillars_of_fortune.variables matches 1.. run scoreboard players set #map_id pillars_of_fortune.variables 1
execute unless score #map_id pillars_of_fortune.variables matches 5 run time set 6000

execute if score #map_id pillars_of_fortune.variables matches 1 in pillars_of_fortune:main run place template pillars_of_fortune:void -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 2 in pillars_of_fortune:main run place template pillars_of_fortune:birch_forest -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 3 in pillars_of_fortune:main run place template pillars_of_fortune:conduit -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 4 in pillars_of_fortune:main run place template pillars_of_fortune:desert_well -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 5 in pillars_of_fortune:main run place template pillars_of_fortune:end_pillars -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 6 in pillars_of_fortune:main run place template pillars_of_fortune:huge_mushrooms -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 7 in pillars_of_fortune:main run place template pillars_of_fortune:ice_spikes -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 8 in pillars_of_fortune:main run place template pillars_of_fortune:ancient_city -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 9 in pillars_of_fortune:main run place template pillars_of_fortune:enchanting_table -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 10 in pillars_of_fortune:main run place template pillars_of_fortune:mineshaft -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 11 in pillars_of_fortune:main run place template pillars_of_fortune:monster_spawner -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 12 in pillars_of_fortune:main run place template pillars_of_fortune:nether_fortress -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 13 in pillars_of_fortune:main run place template pillars_of_fortune:basalt_deltas -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 14 in pillars_of_fortune:main run place template pillars_of_fortune:fossil -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 15 in pillars_of_fortune:main run place template pillars_of_fortune:badlands -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 16 in pillars_of_fortune:main run place template pillars_of_fortune:trial_chamber -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 17 in pillars_of_fortune:main run place template pillars_of_fortune:minecraft -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 18 in pillars_of_fortune:main run place template pillars_of_fortune:village -23 -64 -23
execute if score #map_id pillars_of_fortune.variables matches 19 in pillars_of_fortune:main run place template pillars_of_fortune:sulfur_spring -23 -64 -23

execute if score #map_id pillars_of_fortune.variables matches 5 in pillars_of_fortune:main run time set midnight
execute if score #map_id pillars_of_fortune.variables matches 11 in pillars_of_fortune:main run time set midnight
execute if score #map_id pillars_of_fortune.variables matches 8 in pillars_of_fortune:main run time set midnight

execute at @e[type=marker,tag=pillars_of_fortune.pillar] in pillars_of_fortune:main run function pillars_of_fortune:game/pre_game/cages/build_cages

