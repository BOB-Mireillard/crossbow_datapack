# End of an airstrike: runs 5s after the last landing, one cleanup and one "All clear !" per airstrike

# Creepers still falling (blown up by explosions, other player's airstrike): check again in 5s
# 3 checks max without any landing, a creeper frozen in a far chunk would block the cleanup forever
scoreboard players add #strike_wait crossbow_tmp 1
execute if entity @e[type=creeper,name="air_strike"] if score #strike_wait crossbow_tmp matches ..2 run return run schedule function crossbow:airstrike_end 5s

# Leftover creepers would land later and start another cleanup
kill @e[type=creeper,name="air_strike"]
function crossbow:kill
