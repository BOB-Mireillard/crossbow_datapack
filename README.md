# Crossbow Warfare Datapack V.0.4 (For 1.21.4)
*(December 27th 2026 update)*

**/!\ THIS DataPack is NOT made to be compatible with other datapacks as it kills**
**constantly entities such as tnt, arrows, and items, especially if you do /reload**

***If you want a version compatible with other datapacks contact me and I'll try my best.***

Here's a litle datapack I first made for my friends and me to automatise a minigame I "invented"
I was tired of making the command blocks again and again so I made a Datapack.

# DESCRIPTION
**Minecraft Version: __1.21.4__**

This datapack uses custom crossbows and custom items to recreate weapons such as:
- Automatic rifle (hold right click to shoot, 5 shots/s)
- Shotgun
- Sniper rifle
- Grenades and Napalm Grenades
- Landmines
- Air Strike
- *Saturn*

# USEFUL COMMANDS
- `crossbow:enable_spawnpoint` : **Enable the automatic respawn (every 30sec)**
- `crossbow:disable_spawnpoint` : **Disable the  automatic respawn**
- `crossbow:load` : **Clear the custom items, give them back, kill all arrows and dropped items, and reset the scores**
- `crossbow:guns` : **Give back all the weapons and apply the settings**
- `crossbow:kill` : **Kill all arrows and dropped items to prevent lag**
- `crossbow:tick` : **Main Loop**
- `crossbow:saturn` : **Give you the ultimate weappon**
- `crossbow:debug` : **Display the current settings in the chat**
- `crossbow:reset_values` : **Reset all the settings to their default values**

***Some other functions shouldn't be used, here's what happens if you run them:***
- `crossbow:airstrike` : **Summon a creeper that will instantly kill you**
- `crossbow:generate_mine` : **Generate a landmine directly at your feet (you don't want to step on it.)**
- `crossbow:black_screen` : **Will make you blind for a moment**


# SETTINGS
Some values can be changed with this command (they are kept after a /reload):

`/data modify storage crossbow:settings <setting> set value <value>`

| Setting | Default | Description |
|---|---|---|
| `egg_power` | 5 | Explosion power of the grenades, also the size of the napalm fire (0 to 19) |
| `crossbow_damage` | 3 | Power of the automatic rifle (1 to 255, any other value removes it) |
| `is_flame` | 1 | `1` = flaming arrows for the rifle and the shotgun, `0` = no fire |
| `sniper_reload_time` | 10 | Sniper reload time in seconds (at least 1) |
| `airstrike_reload_time` | 30 | Air Strike reload time in seconds (at least 1) |
| `airstrike_power` | 10 | Explosion power of the Air Strike |

Then run `/function crossbow:guns` to get the weapons with the new settings.
Values out of the limits are brought back to the closest allowed one.

`/reload` also works, but it resets the kills, the deaths and the automatic spawnpoint.

# CREDITS
*This Datapacks was made by BOB_Mireillard for* ***Marphys Studio.***

*This work is free to use on your server but credit me if possible*

*With the association of:*

*- Romanng*

*- Comium*

*- Eyel_art*

*You can find them on Instagram as well as BOB_Mireillard and Marphys Studio*


# ***CONTACT***

BOB_Mireillard: 
  - @bob_mireillard (almost everywhere)
  - bob.mireillard@gmail.com

Marphys Studio:
  - @marphysstudio (instagram)
