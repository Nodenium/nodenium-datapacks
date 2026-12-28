data remove storage pillars_of_fortune:player_name name
summon item_display 0 100 0 {Tags:["pillars_of_fortune.player_item_display"]}
loot replace entity @e[type=item_display,tag=pillars_of_fortune.player_item_display,limit=1] container.0 loot pillars_of_fortune:fill_player_head
data modify storage pillars_of_fortune:player_name name set from entity @e[type=item_display,tag=pillars_of_fortune.player_item_display,limit=1] item.components."minecraft:profile".name
kill @e[type=item_display,tag=pillars_of_fortune.player_item_display]
