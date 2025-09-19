# Weapons Clear
clear @a crossbow
clear @a egg
clear @a silverfish_spawn_egg
clear @a minecraft:arrow
clear @a endermite_spawn_egg

# Weapons Give

# Automatic Rifle
item replace entity @a hotbar.0 with crossbow[custom_name='"AK47"', enchantments={levels:{'minecraft:power':3,'minecraft:knockback':255,'minecraft:flame':1,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:unbreaking':255,'minecraft:quick_charge':255}}]

# Shotgun
item replace entity @a hotbar.1 with crossbow[custom_name='"Shotgun"', enchantments={levels:{'minecraft:power':6,'minecraft:knockback':255,'minecraft:flame':1,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:multishot':2,'minecraft:unbreaking':255,'minecraft:quick_charge':1}}]

# Sniper
function crossbow:sniper

# Airstrike
function crossbow:airstrike_reload

# arrow
item replace entity @a container.9 with arrow



