clear
item replace entity @s hotbar.8 with red_bed[item_name=[{text:"Leave Game ", color:red, bold: true},{text:"(Right Click)", color:gray, bold: false}], custom_data={leave_party:true},food={nutrition:0,saturation:0,can_always_eat:true},consumable={consume_seconds:2147483647}] 1
function pillars_of_fortune:game/pre_game/items/set_change_gamemode_item