
# Init the game
function crossbow:init_values
# AK47 aiming uses a marker at 0 0 0, the chunk must stay loaded
forceload add 0 0
function crossbow:reset_scoreboard
function crossbow:gamerule
function crossbow:set_scoreboard

# give guns when DP is load
function crossbow:guns
function crossbow:kill
function crossbow:spawnpoint

# Confirm reload
tellraw @a "Reloaded !"