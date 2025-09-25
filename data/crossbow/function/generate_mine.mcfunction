# Function executed when an endermite is placed

# Bloc placing pattern

setblock ~ ~ ~ stone_pressure_plate
setblock ~ ~-1 ~ dispenser[facing=down]{Items:[{id:"rabbit_spawn_egg", components:{custom_name:"\"explosif\""}}]}
setblock ~ ~-2 ~ air
setblock ~ ~-3 ~ stone
kill @e[type=minecraft:endermite]