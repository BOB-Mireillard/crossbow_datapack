# Handle the sniper and Air Striker reload, per player
# The cooldown only starts once the weapon has been shot (slot not holding a loaded crossbow anymore)

# Cooldown ended -> give a loaded weapon
execute as @a[scores={sniper_cd=1}] run function crossbow:sniper with storage crossbow:settings
execute as @a[scores={airstrike_cd=1}] run function crossbow:airstrike_reload with storage crossbow:settings

# Count down (in ticks)
scoreboard players remove @a[scores={sniper_cd=1..}] sniper_cd 1
scoreboard players remove @a[scores={airstrike_cd=1..}] airstrike_cd 1

# Weapon shot (or missing) and no cooldown running -> start the cooldown (reload_time in seconds * 20 ticks)
execute as @a unless score @s sniper_cd matches 1.. unless items entity @s hotbar.7 crossbow[charged_projectiles] store result score @s sniper_cd run data get storage crossbow:settings sniper_reload_time 20
execute as @a unless score @s airstrike_cd matches 1.. unless items entity @s hotbar.8 crossbow[charged_projectiles] store result score @s airstrike_cd run data get storage crossbow:settings airstrike_reload_time 20
