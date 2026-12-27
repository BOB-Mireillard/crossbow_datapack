# Run every tick as a flying egg or snowball: tag it "impact" when it is about to hit a block or a player
# It must explode BEFORE the hit: Minecraft removes it on contact, without explosion

# Next move = (speed - 0.03 gravity) * 0.99 drag, cut in 10 steps (speed is read x10000: 0.99 / 10 / 10000 = 0.0000099)
execute store result storage crossbow:projectile x double 0.0000099 run data get entity @s Motion[0] 10000
execute store result score #value crossbow_tmp run data get entity @s Motion[1] 10000
scoreboard players remove #value crossbow_tmp 300
execute store result storage crossbow:projectile y double 0.0000099 run scoreboard players get #value crossbow_tmp
execute store result storage crossbow:projectile z double 0.0000099 run data get entity @s Motion[2] 10000
scoreboard players set #steps crossbow_tmp 10
function crossbow:projectile_step with storage crossbow:projectile

# Player in a 3x3x3 box around the projectile
# The thrower is ignored until the projectile has left him once (tag armed), otherwise it would explode in his hand
execute unless entity @s[tag=armed] on origin run tag @s add thrower
execute positioned ~-1.5 ~-1.5 ~-1.5 unless entity @e[type=player,tag=thrower,dx=2,dy=2,dz=2] run tag @s add armed
execute positioned ~-1.5 ~-1.5 ~-1.5 if entity @e[type=player,tag=!thrower,gamemode=!spectator,dx=2,dy=2,dz=2] run tag @s add impact
execute on origin run tag @s remove thrower
