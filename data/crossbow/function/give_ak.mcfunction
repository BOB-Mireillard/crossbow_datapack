# Give the AK47, power enchantment must be between 1 and 255 or the item is invalid

execute store result score #dmg crossbow_tmp run data get storage crossbow:settings crossbow_damage
execute if score #dmg crossbow_tmp matches 1..255 run function crossbow:give_ak_power with storage crossbow:settings
execute unless score #dmg crossbow_tmp matches 1..255 run function crossbow:give_ak_nopower
