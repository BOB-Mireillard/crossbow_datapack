# Function to automaticaly set a spawnpoint
execute as @a if entity @s[scores={do_spawnpoint=1}] at @s run spawnpoint
execute as @a if entity @s[scores={do_spawnpoint=1}] at @s run tellraw @s {"text":"Automatic spawnpoint set !","color": "yellow"}

schedule function crossbow:spawnpoint 30s
