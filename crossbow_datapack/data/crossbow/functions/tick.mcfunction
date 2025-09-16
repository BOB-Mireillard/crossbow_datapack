

# Format hotbar
execute as @a unless data entity @s Inventory[{Slot:2b,id:"minecraft:egg"}] run item replace entity @s hotbar.2 with minecraft:egg
execute as @a unless data entity @s Inventory[{Slot:3b,id:"minecraft:endermite_spawn_egg"}] run item replace entity @s hotbar.3 with minecraft:endermite_spawn_egg
# EGG to bomb
execute as @e[type=minecraft:egg] at @s unless block ~-1 ~-1 ~-1 air run summon minecraft:chicken ~ ~ ~ {CustomName:"bomb"}
execute at @e[name="bomb"] run summon minecraft:tnt ~ ~ ~

# ENDERMITE block pattern
execute as @e[type=minecraft:endermite] at @s run setblock ~ ~ ~ stone_pressure_plate
execute as @e[type=minecraft:endermite] at @s run setblock ~ ~-1 ~ dispenser[facing=down]{Items:[{id:"silverfish_spawn_egg"}]}
execute as @e[type=minecraft:endermite] at @s run setblock ~ ~-2 ~ air
execute as @e[type=minecraft:endermite] at @s run setblock ~ ~-3 ~ stone
kill @e[type=minecraft:endermite]

# SILVERFISH to TNT
execute at @e[type=minecraft:silverfish] at @s run summon minecraft:tnt ~ ~ ~

