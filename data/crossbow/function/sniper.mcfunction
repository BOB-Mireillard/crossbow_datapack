# handle the sniper reloading

clear @a crossbow[custom_name="\"sniper\""]
item replace entity @a hotbar.7 with crossbow[custom_name='"Sniper"',damage=500 ,charged_projectiles=[{id:"minecraft:arrow",count:1b,components:{custom_name:'"bullet"'}}],enchantments={levels:{'minecraft:power':255,'minecraft:knockback':255,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:quick_charge':1}}]
$ schedule function crossbow:sniper $(sniper_reload_time)s
