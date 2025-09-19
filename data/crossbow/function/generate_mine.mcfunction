# Function executed when an endermite is placed

# Bloc placing pattern

execute at @s run setblock ~ ~ ~ stone_pressure_plate
setblock ~ ~-1 ~ dispenser[facing=down]{Items:[{id:"silverfish_spawn_egg"}]}
setblock ~ ~-2 ~ air
setblock ~ ~-3 ~ stone
kill @s
# kill @e[type=minecraft:endermite]