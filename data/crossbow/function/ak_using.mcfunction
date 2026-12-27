# Run every tick while a player holds right click with the AK47 (ak_shoot advancement)
# Shot from eye height - 0.1, same spot as a vanilla crossbow

advancement revoke @s only crossbow:ak_shoot
execute unless score @s ak_cd matches 1.. at @s anchored eyes positioned ^ ^ ^ positioned ~ ~-0.1 ~ run function crossbow:ak_fire
