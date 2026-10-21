## Here's the main loop of the datapack, run every tick ##

# Handle the scoreboards
execute as @a if entity @s[scores={black_screen=1}] run schedule function crossbow:black_screen 0.5

# Give players effect
execute as @a at @s unless entity @s[nbt={active_effects:[{id:"minecraft:saturation"}]}] run effect give @s saturation infinite
# Format hotbar
function crossbow:format_hotbar with storage crossbow:settings
function crossbow:kill_entities

# EGG and snowball securities 
execute as @e[type=minecraft:egg] at @s if block ~-1 ~-1 ~-1 water run kill @s
execute as @e[type=minecraft:egg] at @s if block ~1 ~-1 ~1 water run kill @s
execute as @e[type=minecraft:snowball] at @s if block ~-1 ~-1 ~-1 water run kill @s
execute as @e[type=minecraft:snowball] at @s if block ~1 ~-1 ~1 water run kill @s
# EGG and Snowball spawn
execute as @e[type=minecraft:egg] at @s unless block ~-1 ~-1 ~-1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
execute as @e[type=minecraft:egg] at @s unless block ~1 ~-1 ~1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
execute as @e[type=minecraft:snowball] at @s unless block ~-1 ~-1 ~-1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"napalm"'}
execute as @e[type=minecraft:snowball] at @s unless block ~1 ~-1 ~1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"napalm"'}
# EGG and snowball explosion
$execute at @e[name="bomb"] run summon minecraft:tnt ~ ~ ~ {explosion_power:$(egg_power)}
execute at @e[name="napalm"] run function crossbow:bomb with storage crossbow:settings

#

# ENDERMITE block pattern
execute at @e[type=endermite] run function crossbow:generate_mine

# SILVERFISH to TNT
execute at @e[name="explosif"] run summon minecraft:tnt ~ ~4 ~

# Sniper arrow
execute as @e[name="bullet"] run data merge entity @s {NoGravity:1b}

# Handle the Air Striker
execute at @e[name="bullet_strike"] run function crossbow:airstrike
execute as @e[name="air_strike"] at @s unless block ~ ~-2 ~ air run function crossbow:summon_airstrike
execute as @e[name="air_strike"] at @s unless block ~ ~-1 ~ air run function crossbow:summon_airstrike

#################################
########### TEST ZONE ###########
#################################

# # sounds
# execute at @e[type=arrow] run playsound entity.firework_rocket.launch ambient @s ~ ~ ~ 100 1 1 
# execute at @e[type=arrow] run playsound entity.firework_rocket.blast ambient @p ~ ~ ~ 100 0 1

#########################

# shih to test:
