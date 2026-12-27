# Follow the next move step by step (called by projectile, don't run it yourself)

# Block on the next step: explode here, just before it
$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~ ~ #crossbow:passable run tag @s add impact
execute if entity @s[tag=impact] run return run tp @s ~ ~ ~

scoreboard players remove #steps crossbow_tmp 1
$execute if score #steps crossbow_tmp matches 1.. positioned ~$(x) ~$(y) ~$(z) run function crossbow:projectile_step with storage crossbow:projectile
