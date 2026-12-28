function pillars_of_fortune:game/pre_game/countdown/stop_countdown

tellraw @a[scores={pillars_of_fortune.is_in_party=1..}] {"text":"Waiting for more players to join before starting...","color":"yellow"}

scoreboard players set #long_countdown pillars_of_fortune.variables 1