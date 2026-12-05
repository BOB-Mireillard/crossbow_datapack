# Give the AK47 without power (crossbow_damage outside 1..255)

execute if data storage crossbow:settings {is_flame:1} run item replace entity @a hotbar.0 with crossbow[custom_name='"AK47"', enchantments={levels:{'minecraft:knockback':255,'minecraft:flame':1,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:unbreaking':255,'minecraft:quick_charge':255}}]
execute unless data storage crossbow:settings {is_flame:1} run item replace entity @a hotbar.0 with crossbow[custom_name='"AK47"', enchantments={levels:{'minecraft:knockback':255,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:unbreaking':255,'minecraft:quick_charge':255}}]
