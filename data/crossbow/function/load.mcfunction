
# Init the game
gamerule doImmediateRespawn true
gamerule keepInventory true
gamerule spawnChunkRadius 10
scoreboard objectives add black_screen deathCount
scoreboard objectives add do_spawnpoint dummy {"text": "do_spawn"}

# give guns when DP is load
function crossbow:guns
function crossbow:kill
function crossbow:spawnpoint

# Confirm reload
say "Reloaded !"