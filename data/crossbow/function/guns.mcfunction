# Clear all the weapons
clear @a crossbow
clear @a stick[custom_data~{ak47:1b}]
clear @a egg
clear @a snowball
clear @a silverfish_spawn_egg
clear @a minecraft:arrow
clear @a endermite_spawn_egg

########################
# Give all the weapons #
########################

function crossbow:format_hotbar with storage crossbow:settings
# Sniper
scoreboard players reset @a sniper_cd
execute as @a run function crossbow:sniper with storage crossbow:settings
# Airstrike
scoreboard players reset @a airstrike_cd
execute as @a run function crossbow:airstrike_reload with storage crossbow:settings
# arrow
item replace entity @a container.9 with arrow



