$execute in pillars_of_fortune:main run fill -23 $(lava_y) -23 23 -64 23 lava keep
$execute in pillars_of_fortune:main run fill -23 $(replace_lava_y) -23 23 -64 23 lava
playsound minecraft:block.lava.pop block @a[scores={pillars_of_fortune.is_in_party=1}]