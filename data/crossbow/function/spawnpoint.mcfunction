# Function to automaticaly set a spawnpoint
execute as @a if entity @s[scores={do_spawnpoint=1}] at @s run spawnpoint
execute as @a if entity @s[scores={do_spawnpoint=1}] at @s run say "Automatic spawnpoint set !"

schedule function crossbow:spawnpoint 30s
