$kill @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}}]
summon marker ~ ~ ~ {Tags:["pillars_of_fortune.claiming","pillars_of_fortune.return"]}
execute if entity @e[type=marker,tag=pillars_of_fortune.return] run say return marker found
data modify entity @e[type=marker,tag=pillars_of_fortune.claiming,tag=pillars_of_fortune.return,limit=1] data.player_uuid set from entity @s UUID
function pillars_of_fortune:game/pre_game/return_marker/save_return_state with entity @s
$tp @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}},limit=1] @s
function pillars_of_fortune:game/pre_game/helper/name_marker
$tag @e[type=marker,tag=pillars_of_fortune.return,nbt={data:{player_uuid:$(UUID)}},limit=1] remove pillars_of_fortune.claiming
