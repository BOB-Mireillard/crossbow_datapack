# Shoot one AK47 arrow from the player's eyes (@s = shooter), 5 shots/s (ak_cd = 4 ticks)
# The whole arrow is built in storage BEFORE the summon: clients receive an arrow as it is when summoned,
# changing Motion or Rotation afterwards makes it look sideways and stuck in front of the camera

scoreboard players set @s ak_cd 4

# weapon = enchantments applied on hit (power, knockback, punch)
data modify storage crossbow:ak arrow set value {crit:1b,pickup:2b,Rotation:[0.0f,0.0f],weapon:{id:"minecraft:crossbow",count:1,components:{"minecraft:enchantments":{levels:{"minecraft:knockback":255,"minecraft:punch":255}}}}}

# Direction: a marker at 0 0 0 moved by ^ ^ ^3.15 gives the look vector (3.15 = crossbow arrow speed), 0 0 is forceloaded in load
execute positioned 0.0 0.0 0.0 rotated as @s run summon marker ^ ^ ^3.15 {Tags:["ak_dir"]}
data modify storage crossbow:ak arrow.Motion set from entity @e[type=marker,tag=ak_dir,limit=1] Pos
kill @e[type=marker,tag=ak_dir]
# Arrow model faces its Rotation, which is the shooter's rotation negated (yaw and pitch)
execute store result storage crossbow:ak arrow.Rotation[0] float -0.01 run data get entity @s Rotation[0] 100
execute store result storage crossbow:ak arrow.Rotation[1] float -0.01 run data get entity @s Rotation[1] 100

# Owner = shooter (kills count for him, and the arrow can't hit him when it spawns)
data modify storage crossbow:ak arrow.Owner set from entity @s UUID
execute store result score #dmg crossbow_tmp run data get storage crossbow:settings crossbow_damage
execute if score #dmg crossbow_tmp matches 1..255 run data modify storage crossbow:ak arrow.weapon.components."minecraft:enchantments".levels."minecraft:power" set from storage crossbow:settings crossbow_damage
# Flame only acts when the arrow is shot, so set the arrow on fire directly (100 s like flame)
execute if data storage crossbow:settings {is_flame:1} run data modify storage crossbow:ak arrow.Fire set value 2000s

# Path clear (no block for 2 blocks, nobody close): start 2 blocks ahead, so the arrow doesn't cover the bottom of the screen
# Otherwise start at the vanilla spot, so it never spawns inside a block or behind a target
tag @s add ak_shooter
# Reset first: when an "if block" fails, execute stops there and stores nothing, the previous result would stay
scoreboard players set #clear crossbow_tmp 0
execute store success score #clear crossbow_tmp if block ^ ^ ^0.5 air if block ^ ^ ^1 air if block ^ ^ ^1.5 air if block ^ ^ ^2 air unless entity @e[type=!arrow,type=!item,type=!marker,tag=!ak_shooter,distance=..4]
tag @s remove ak_shooter
execute if score #clear crossbow_tmp matches 1 positioned ^ ^ ^2 run function crossbow:ak_summon with storage crossbow:ak
execute unless score #clear crossbow_tmp matches 1 run function crossbow:ak_summon with storage crossbow:ak
# 2 blocks ahead: played right on the head, the sound seems to come from a random side
playsound minecraft:item.crossbow.shoot player @a ^ ^ ^2
