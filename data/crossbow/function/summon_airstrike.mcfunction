# Function to handle the good functionement of the airstrike (don't execute it yourself pls)

$summon tnt ~ ~-2 ~ {explosion_power:$(airstrike_power)}
kill @s[name="air_strike"]
schedule function crossbow:kill 5s