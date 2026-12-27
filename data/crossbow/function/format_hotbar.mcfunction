# Function to maintain the hotbar
# Prevent from duplicate items and get an advantage.

execute as @a unless items entity @s hotbar.0 stick[custom_data~{ak47:1b}] run function crossbow:give_ak
execute as @a unless data entity @s Inventory[{Slot:1b,id:"minecraft:crossbow"}] run clear @s crossbow[custom_name='"Shotgun"']
execute if data storage crossbow:settings {is_flame:1} as @a unless data entity @s Inventory[{Slot:1b,id:"minecraft:crossbow"}] run item replace entity @s hotbar.1 with crossbow[custom_name='"Shotgun"', enchantments={levels:{'minecraft:power':6,'minecraft:knockback':255,'minecraft:flame':1,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:multishot':2,'minecraft:unbreaking':255,'minecraft:quick_charge':1}}]
execute unless data storage crossbow:settings {is_flame:1} as @a unless data entity @s Inventory[{Slot:1b,id:"minecraft:crossbow"}] run item replace entity @s hotbar.1 with crossbow[custom_name='"Shotgun"', enchantments={levels:{'minecraft:power':6,'minecraft:knockback':255,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:multishot':2,'minecraft:unbreaking':255,'minecraft:quick_charge':1}}]
execute as @a unless data entity @s Inventory[{Slot:2b,id:"minecraft:egg"}] run item replace entity @s hotbar.2 with minecraft:egg
execute as @a unless data entity @s Inventory[{Slot:5b,id:"minecraft:endermite_spawn_egg"}] run item replace entity @s hotbar.5 with minecraft:endermite_spawn_egg[custom_name="\"Landmine\""]
execute as @a unless data entity @s Inventory[{Slot:6b,id:"minecraft:snowball"}] run item replace entity @s hotbar.6 with minecraft:snowball[custom_name="\"Napalm\""]
execute as @a unless data entity @s Inventory[{Slot:7b,id:"minecraft:crossbow"}] run item replace entity @s hotbar.7 with barrier[custom_name="\"Sniper\"",can_place_on={blocks:"structure_void"}]
execute as @a unless data entity @s Inventory[{Slot:8b,id:"minecraft:crossbow"}] run item replace entity @s hotbar.8 with barrier[custom_name="\"Air Striker\"",can_place_on={blocks:"structure_void"}]
execute as @a unless data entity @s Inventory[{Slot:9b,id:"minecraft:arrow"}] run item replace entity @s container.9 with arrow