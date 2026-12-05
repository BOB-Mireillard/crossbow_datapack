# Handle the air_strike reloading

clear @a crossbow[custom_name='{"text":"Air Striker"}']
$item replace entity @a hotbar.8 with crossbow[custom_name='{"text":"Air Striker"}',damage=500,use_cooldown={seconds:$(airstrike_reload_time)f,cooldown_group:"crossbow:airstrike"},charged_projectiles=[{id:"minecraft:arrow",count:1,components:{custom_name='{"text":"bullet_strike"}'}}],enchantments={power:255,knockback:255,infinity:1,punch:255,piercing:255,quick_charge:1}]
schedule function crossbow:airstrike_relais 30s
