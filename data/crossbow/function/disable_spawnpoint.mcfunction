# Run this command to disable the automatic spawnpoint

scoreboard players set @s do_spawnpoint 0
tellraw @s {"text":"Automatic Spawnpoint disabled ! Your spawnpoint will nolonger be set automatically.","color":"yellow"}
function crossbow:spawnpoint