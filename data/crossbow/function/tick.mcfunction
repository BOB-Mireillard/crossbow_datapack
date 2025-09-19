

# Format hotbar
kill @e[type=tnt]
execute as @a unless data entity @s Inventory[{Slot:2b,id:"minecraft:egg"}] run item replace entity @s hotbar.2 with minecraft:egg
execute as @a unless data entity @s Inventory[{Slot:3b,id:"minecraft:endermite_spawn_egg"}] run item replace entity @s hotbar.3 with minecraft:endermite_spawn_egg

# EGG to bomb
execute as @e[type=minecraft:egg] at @s unless block ~-1 ~-1 ~-1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
execute as @e[type=minecraft:egg] at @s unless block ~1 ~-1 ~1 air run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
# execute as @e[type=minecraft:egg,nbt={OnGround:1b}] run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
execute at @e[name="bomb"] run summon minecraft:tnt ~ ~ ~ {explosion_power:8}

# ENDERMITE block pattern
execute at @e[type=endermite] run function crossbow:generate_mine

# SILVERFISH to TNT
execute at @e[type=minecraft:silverfish] run summon minecraft:tnt ~ ~4 ~


#################################
########### TEST ZONE ###########
#################################

# Sniper arrow

execute as @e[name="bullet"] run data merge entity @s {NoGravity:1b}
# # sounds
# playsound entity.firework_rocket.blast master @s ~ ~ ~

#[type=arrow] ~ ~ ~
#execute as @e[type=armor_stand] at @s run summon tnt_minecart

execute at @e[name="bullet_strike"] run function crossbow:airstrike

execute as @e[name="air_strike"] at @s unless block ~ ~-1 ~ air run summon tnt ~ ~ ~ {explosion_power:10}
execute as @e[type=arrow] at @s unless block ~ ~-0.1 ~ air run kill @s
#########################
# test to made#
# egg working: true but to update
# mine working :true
# Sniper working : but one arrow