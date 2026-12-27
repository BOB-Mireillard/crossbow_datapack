# Function to handle the good functionement of the airstrike (don't execute it yourself pls)

$summon tnt ~ ~-2 ~ {explosion_power:$(airstrike_power)}
kill @s[name="air_strike"]
scoreboard players set #strike_wait crossbow_tmp 0
schedule function crossbow:airstrike_end 5s