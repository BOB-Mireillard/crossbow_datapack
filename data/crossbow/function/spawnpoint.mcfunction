# Function to automaticaly set a spawnpoint

execute at @a[scores={do_spawnpoint=1}] as @s run spawnpoint @s ~ ~ ~
execute at @a[scores={do_spawnpoint=1}] as @s run tellraw @s "Automatic spawnpoint set !"

schedule function crossbow:spawnpoint 30s
