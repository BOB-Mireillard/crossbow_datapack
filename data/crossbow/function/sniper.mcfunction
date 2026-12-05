# handle the sniper reloading

clear @a crossbow[custom_name='{"text":"Sniper"}']
$item replace entity @a hotbar.7 with crossbow[custom_name='{"text":"Sniper"}',damage=500,use_cooldown={seconds:$(sniper_reload_time)f,cooldown_group:"crossbow:sniper"},charged_projectiles=[{id:"minecraft:arrow",count:1,components:{custom_name='{"text":"bullet"}'}}],enchantments={power:255,knockback:255,infinity:1,punch:255,piercing:255,quick_charge:1}]
schedule function crossbow:sniper 10s
