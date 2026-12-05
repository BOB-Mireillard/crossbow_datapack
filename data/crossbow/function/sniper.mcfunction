# Give a loaded sniper to the player (@s), called by guns and when the sniper cooldown ends

clear @s crossbow[custom_name='"Sniper"']
$item replace entity @s hotbar.7 with crossbow[custom_name='"Sniper"',damage=500,use_cooldown={seconds:$(sniper_reload_time)f,cooldown_group:"crossbow:sniper"},charged_projectiles=[{id:"minecraft:arrow",count:1,components:{custom_name:'"bullet"'}}],enchantments={levels:{'minecraft:power':255,'minecraft:knockback':255,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:quick_charge':1}}]
