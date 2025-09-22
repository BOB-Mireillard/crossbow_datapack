## Here's the main loop of the datapack, run every tick ##

# Handle the scoreboards
execute at @a[scores={black_screen=1}] as @s run function crossbow:black_screen

# Give players effect
execute as @a at @s unless entity @s[nbt={active_effects:[{id:"minecraft:saturation"}]}] run effect give @s saturation infinite
# Format hotbar
function crossbow:format_hotbar
function crossbow:kill_entities

# EGG to bomb
execute as @e[type=minecraft:egg] at @s unless block ~-1 ~-1 ~-1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
execute as @e[type=minecraft:egg] at @s unless block ~1 ~-1 ~1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
execute at @e[name="bomb"] run summon minecraft:tnt ~ ~ ~ {explosion_power:8}

# ENDERMITE block pattern
execute at @e[type=endermite] run function crossbow:generate_mine

# SILVERFISH to TNT
execute at @e[type=minecraft:silverfish] run summon minecraft:tnt ~ ~4 ~

# Sniper arrow
execute as @e[name="bullet"] run data merge entity @s {NoGravity:1b}

# Handle the Air Striker
execute at @e[name="bullet_strike"] run function crossbow:airstrike
execute as @e[name="air_strike"] at @s unless block ~ ~-2 ~ air run summon tnt ~ ~-2 ~ {explosion_power:10}

#################################
########### TEST ZONE ###########
#################################
# execute at @e[name="bullet"] as @s run effect give @s speed infinite 
# # sounds
# playsound entity.firework_rocket.blast master @s ~ ~ ~

#########################

# shih to test:
# - Spawnpoint
# - black dead