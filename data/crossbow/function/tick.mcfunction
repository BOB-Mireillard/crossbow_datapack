## Here's the main loop of the datapack, run every tick ##

# Handle the scoreboards
execute as @e[type=player,scores={black_screen=1..}] run function crossbow:black_screen

# Give players effect
execute as @a at @s unless entity @s[nbt={active_effects:[{id:"minecraft:saturation"}]}] run effect give @s saturation infinite
# Format hotbar
function crossbow:format_hotbar with storage crossbow:settings
function crossbow:kill_entities

# EGG and snowball securities 

execute as @e[type=minecraft:egg,tag=!impact] at @s if block ~ ~-1 ~ water run kill @s
execute as @e[type=minecraft:egg,tag=!impact] at @s if block ~ ~1 ~ water run kill @s
execute as @e[type=minecraft:egg,tag=!impact] at @s if block ~1 ~ ~ water run kill @s
execute as @e[type=minecraft:egg,tag=!impact] at @s if block ~-1 ~ ~ water run kill @s
execute as @e[type=minecraft:egg,tag=!impact] at @s if block ~ ~ ~1 water run kill @s
execute as @e[type=minecraft:egg,tag=!impact] at @s if block ~ ~ ~-1 water run kill @s

execute as @e[type=minecraft:snowball,tag=!impact] at @s if block ~ ~-1 ~ water run kill @s
execute as @e[type=minecraft:snowball,tag=!impact] at @s if block ~ ~1 ~ water run kill @s
execute as @e[type=minecraft:snowball,tag=!impact] at @s if block ~1 ~ ~ water run kill @s
execute as @e[type=minecraft:snowball,tag=!impact] at @s if block ~-1 ~ ~ water run kill @s
execute as @e[type=minecraft:snowball,tag=!impact] at @s if block ~ ~ ~1 water run kill @s
execute as @e[type=minecraft:snowball,tag=!impact] at @s if block ~ ~ ~-1 water run kill @s

# EGG and Snowball spawn
execute as @e[type=minecraft:egg,tag=!impact] at @s unless block ~ ~-1 ~ air run tag @s add impact
execute as @e[type=minecraft:egg,tag=!impact] at @s unless block ~ ~1 ~ air run tag @s add impact
execute as @e[type=minecraft:egg,tag=!impact] at @s unless block ~1 ~ ~ air run tag @s add impact
execute as @e[type=minecraft:egg,tag=!impact] at @s unless block ~-1 ~ ~ air run tag @s add impact
execute as @e[type=minecraft:egg,tag=!impact] at @s unless block ~ ~ ~1 air run tag @s add impact
execute as @e[type=minecraft:egg,tag=!impact] at @s unless block ~ ~ ~-1 air run tag @s add impact

execute as @e[type=minecraft:snowball,tag=!impact] at @s unless block ~ ~-1 ~ air run tag @s add impact
execute as @e[type=minecraft:snowball,tag=!impact] at @s unless block ~ ~1 ~ air run tag @s add impact
execute as @e[type=minecraft:snowball,tag=!impact] at @s unless block ~1 ~ ~ air run tag @s add impact
execute as @e[type=minecraft:snowball,tag=!impact] at @s unless block ~-1 ~ ~ air run tag @s add impact
execute as @e[type=minecraft:snowball,tag=!impact] at @s unless block ~ ~ ~1 air run tag @s add impact
execute as @e[type=minecraft:snowball,tag=!impact] at @s unless block ~ ~ ~-1 air run tag @s add impact

# ENTITY SPAWN
execute at @e[type=minecraft:egg,tag=impact] run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
execute at @e[type=minecraft:snowball,tag=impact] run summon minecraft:chicken ~ ~ ~ {CustomName:'"napalm"'}

# ENTITY KILL
kill @e[type=minecraft:egg,tag=impact]
kill @e[type=minecraft:snowball,tag=impact]

# EGG and snowball explosion

execute as @e[name="bomb"] at @s run function crossbow:summon_tnt with storage crossbow:settings
execute as @e[name="napalm"] at @s run function crossbow:bomb with storage crossbow:settings

#

# ENDERMITE block pattern
execute at @e[type=endermite] run function crossbow:generate_mine

# SILVERFISH to TNT
execute at @e[name="explosif"] run summon minecraft:tnt ~ ~4 ~

# Sniper and Air Striker reload
function crossbow:reload_weapons
scoreboard players remove @a[scores={ak_cd=1..}] ak_cd 1

# Sniper arrow
execute as @e[name="bullet"] run data merge entity @s {NoGravity:1b}

# Handle the Air Striker
execute at @e[name="bullet_strike"] run function crossbow:airstrike
execute as @e[name="air_strike"] at @s unless block ~ ~-2 ~ air run function crossbow:summon_airstrike with storage crossbow:settings
execute as @e[name="air_strike"] at @s unless block ~ ~-1 ~ air run function crossbow:summon_airstrike with storage crossbow:settings

#################################
########### TEST ZONE ###########
#################################

# # sounds
# execute at @e[type=arrow] run playsound entity.firework_rocket.launch ambient @s ~ ~ ~ 100 1 1 
# execute at @e[type=arrow] run playsound entity.firework_rocket.blast ambient @p ~ ~ ~ 100 0 1

#########################

# shih to test:
