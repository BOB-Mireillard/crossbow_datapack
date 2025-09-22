# Function to automaticaly set a spawnpoint

execute at @a[scores={do_spawnpoint=1}] as @s run spawnpoint @s ~ ~ ~
tellraw @s "Automatic spawnpoint set !"

schedule function crossbow:spawnpoint 30s
