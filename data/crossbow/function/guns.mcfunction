# Keep the settings in their limits (napalm fire above 19 = too many blocks, reload time below 1 = never reloads)
execute store result score #value crossbow_tmp run data get storage crossbow:settings egg_power
execute if score #value crossbow_tmp matches 19.. run data modify storage crossbow:settings egg_power set value 19
execute if score #value crossbow_tmp matches ..-1 run data modify storage crossbow:settings egg_power set value 0
execute store result score #value crossbow_tmp run data get storage crossbow:settings sniper_reload_time
execute if score #value crossbow_tmp matches ..0 run data modify storage crossbow:settings sniper_reload_time set value 1
execute store result score #value crossbow_tmp run data get storage crossbow:settings airstrike_reload_time
execute if score #value crossbow_tmp matches ..0 run data modify storage crossbow:settings airstrike_reload_time set value 1

# Clear all the weapons
clear @a crossbow
clear @a stick[custom_data~{ak47:1b}]
clear @a egg
clear @a snowball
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



