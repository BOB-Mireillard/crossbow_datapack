
# Kill laggy entity

# Kill the laggiest first
kill @e[type=arrow]
kill @e[type=tnt]
say "tnt clear"

# Multiple Kill (prevent from duplicating tnt, ex: in water)
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
kill @e[type=!player]
say "all clear"