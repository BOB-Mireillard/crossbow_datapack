# Generate an airstrike line
summon creeper ~ 200 ~ {powered:true,CustomName:"\"air_strike\"",PersistenceRequired:1b,Silent:true,ExplosionRadius:10, Fuse:1, Invulnerable:true}
effect give @e[name="air_strike"] invisibility infinite
