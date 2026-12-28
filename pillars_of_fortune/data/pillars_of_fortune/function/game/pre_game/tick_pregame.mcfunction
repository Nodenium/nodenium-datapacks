scoreboard players remove @a[scores={pillars_of_fortune.leave_party_timer=1..}] pillars_of_fortune.leave_party_timer 1
execute as @a[scores={pillars_of_fortune.leave_party_timer=0}] run function pillars_of_fortune:party/leave_party
scoreboard players set @a[scores={pillars_of_fortune.leave_party_timer=0}] pillars_of_fortune.leave_party_timer -1

execute as @a[scores={pillars_of_fortune.is_in_party=1..}] if items entity @s player.cursor *[minecraft:custom_data~{leave_party:true}] run function pillars_of_fortune:party/on_bed_right_clicked
execute as @a[scores={pillars_of_fortune.is_in_party=1..}] if items entity @s player.cursor *[minecraft:custom_data~{change_gamemode:true}] run function pillars_of_fortune:party/on_change_gamemode_right_clicked
execute as @a[scores={pillars_of_fortune.is_in_party=1..}] unless items entity @s hotbar.8 *[minecraft:custom_data~{leave_party:true}] run function pillars_of_fortune:game/pre_game/items/set_pre_game_items
execute as @a[scores={pillars_of_fortune.is_in_party=1..}] unless items entity @s hotbar.7 *[minecraft:custom_data~{change_gamemode:true}] run function pillars_of_fortune:game/pre_game/items/set_pre_game_items
execute positioned 0 -129 0 in pillars_of_fortune:main run kill @e[type=item, distance=0..]