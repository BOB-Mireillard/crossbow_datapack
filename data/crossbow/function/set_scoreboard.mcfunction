# Set all the scoreboard 
scoreboard objectives add black_screen deathCount
scoreboard objectives add do_spawnpoint dummy
scoreboard objectives add kill playerKillCount
scoreboard objectives add death_count deathCount

# Display the scoreboard
scoreboard objectives setdisplay below_name kill
scoreboard objectives setdisplay list death_count
scoreboard objectives setdisplay sidebar black_screen

# Internal scoreboards (weapons cooldown and temp values)
scoreboard objectives add crossbow_tmp dummy
scoreboard objectives add sniper_cd dummy
scoreboard objectives add airstrike_cd dummy
