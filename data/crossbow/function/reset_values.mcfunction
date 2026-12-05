# Fichier : reset_values.mcfunction
# Force la réinitialisation de toutes les variables aux valeurs d'origine

data modify storage crossbow:settings egg_power set value 5
data modify storage crossbow:settings crossbow_damage set value 3
data modify storage crossbow:settings airstrike_power set value 10
data modify storage crossbow:settings is_flame set value 1
data modify storage crossbow:settings airstrike_reload_time set value 30
data modify storage crossbow:settings sniper_reload_time set value 10

tellraw @a {"text":"Factory Reset.","color":"yellow"}