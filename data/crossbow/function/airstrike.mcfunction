# Generate an airstrike line
summon creeper ~ ~50 ~ {powered:true,CustomName:"\"air_strike\"",PersistenceRequired:1b,Silent:true,ExplosionRadius:10, Fuse:1}
effect give @e[name="air_strike"] invisibility infinite
