# Run as the player hit by a egg, uses the same explosion as a ground impact (tick handles the "bomb" chicken)

advancement revoke @s only crossbow:egg_hit
execute at @s run summon minecraft:chicken ~ ~ ~ {CustomName:'"bomb"'}
