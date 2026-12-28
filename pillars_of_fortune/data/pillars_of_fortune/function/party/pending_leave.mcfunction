scoreboard players set @s pillars_of_fortune.leave_party_timer 60
tellraw @s {color:"green", bold:true, text:"Returning to lobby in 3 seconds..."}
tellraw @s {color:"green", bold:true, text:"Right-click again to cancel!"}
tellraw @s {color:"red", text:"Leaving queue!"}