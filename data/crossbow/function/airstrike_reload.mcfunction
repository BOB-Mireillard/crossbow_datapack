# Give a loaded Air Striker to the player (@s), called by guns and when the airstrike cooldown ends

clear @s crossbow[custom_name='"Air Striker"']
$item replace entity @s hotbar.8 with crossbow[custom_name='"Air Striker"',damage=500,use_cooldown={seconds:$(airstrike_reload_time)f,cooldown_group:"crossbow:airstrike"},charged_projectiles=[{id:"minecraft:arrow",count:1,components:{custom_name:'"bullet_strike"'}}],enchantments={levels:{'minecraft:power':255,'minecraft:knockback':255,'minecraft:infinity':1,'minecraft:punch':255,'minecraft:piercing':255,'minecraft:quick_charge':1}}]
