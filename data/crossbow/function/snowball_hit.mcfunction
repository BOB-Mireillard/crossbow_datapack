# Run as the player hit by a snowball, uses the same explosion as a ground impact (tick handles the "napalm" chicken)

advancement revoke @s only crossbow:snowball_hit
execute at @s run summon minecraft:chicken ~ ~ ~ {CustomName:'"napalm"'}
