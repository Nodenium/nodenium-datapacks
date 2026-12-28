clear @s
data remove storage pillars_of_fortune:temp return_state
$execute if data entity @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}},limit=1] data.experience_points run data modify storage pillars_of_fortune:temp return_state set from entity @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}},limit=1] data
execute if data storage pillars_of_fortune:temp return_state.experience_points run function pillars_of_fortune:game/pre_game/return_marker/restore_return_state with storage pillars_of_fortune:temp return_state
execute if data storage pillars_of_fortune:temp return_state.spawn_dimension run function pillars_of_fortune:game/pre_game/return_marker/restore_spawnpoint with storage pillars_of_fortune:temp return_state
data remove storage pillars_of_fortune:temp return_state
$kill @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}}]

$execute unless entity @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}},limit=1] run function pillars_of_fortune:game/pre_game/return_marker/no_return_marker_fallback
$tp @s @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}},limit=1]