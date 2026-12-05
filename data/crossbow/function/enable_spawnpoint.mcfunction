# Run this command to unable the automatic spawnpoint

scoreboard players set @s do_spawnpoint 1
tellraw @s {"text":"Automatic Spawnpoint enabled ! your spawnpoint will be set every 30 sec.","color":"yellow"}

function crossbow:spawnpoint