# UPDATES (Latest: V.0.4)

**V.0.1**
# September 18th 2025
First stable version, includes the following weapons:
- Automatic rifle
- Shotgun
- Grenade
- Landmine

**V.0.2**
# April 20th 2026
Optimizing currents features
Adding new weapons:
- Sniper rifle
- Air Strike
Adding some features:
- Saturation effect all the time
- Black screen when you die
- Automatic spawnpoint
- Setting some scoreboards such as :
    - Death count
    - Kill count
    - Death count but to trigger the black screen
- Testing on some soundeffect
- Adding Saturn
- Added Napalm grenades
- Fixed lags with water collision
- Fixed crossbow MP-deletion and MP-reload

**V.0.3**
# October 21th 2026
- put a schedule for the blackscreen to test if it solve the bug
- setting default values for variables such as explosion power
   - damage
   - is fire (ak and shotgun)
   - egg power
- refacto napalm function, adding a relais to bypass shedule unable to load settings

# October 22nd 2026
- Fixed Egg and Snowballs by increasing detecting zone (testing)
- Test to implement custom variable
    - failed to reload sniper and airstrike, new solution involved, might not keep this one)
- changed positions of landmines and napalm as well as changing their name for those
- preaparing custom variable by adding a function to a better handling of eggs

# December 5th 2026
- Fixed sniper and airstrike not given (barrier stuck in the hotbar)
    - fixed item syntax for 1.21.4 (enchantments levels, arrow custom_name)
    - added sniper_relais and airstrike_relais to bypass shedule unable to load settings
- Sniper and airstrike cooldown now only starts when the weapon is shot (per player, uses sniper_reload_time and airstrike_reload_time)
    - default reload time set to 10s for the sniper and 30s for the airstrike
- Fixed is_flame, can now be set to 0 to disable fire (ak and shotgun)
- Fixed crossbow_damage, a value outside 1-255 doesn't break the hotbar anymore
- Fixed black screen not applied (no more schedule, only on alive players)
- Fixed automatic spawnpoint set for every players instead of only the ones with the score
- Fixed napalm glowing effect
- Fixed napalm triggering multiple times
- say_values now display the settings in yellow and doesn't break if a value is missing
- airstrike_power setting now changes the Air Strike explosion power
.

**V.0.4**
# December 27th 2026
- Grenades and napalm now explode when they hit a player
- Automatic rifle (AK47) now shoots 5 arrows/s while holding right click, no autoclick needed
    - kills with the AK47 now count for the shooter
- Fixed "All clear !" repeated after an airstrike (one cleanup and one message, once every creeper has landed)
- Fixed grenades and napalm not exploding on players (the first version never triggered)
    - also explode on the thrower, but only once the projectile has left him
- Fixed grenades and napalm disappearing without exploding on some blocks (now checks the whole next move instead of 1 block around)
    - no more early explosion when throwing while sneaking
    - goes through grass, flowers, torches... (list in tags/block/passable.json) and works in caves
- Fixed AK47 and shotgun given back to every players when only one loses his
- Fixed AK47 and shotgun duplication, the old one is cleared when moved out of its slot
- Fixed arrow given back every tick
- AK47 sound is now played in front of the player
- crossbow:guns now keeps the settings in their limits (egg_power 0 to 19, reload times at least 1)
- deleted sniper_relais, airstrike_relais and other useless lines
