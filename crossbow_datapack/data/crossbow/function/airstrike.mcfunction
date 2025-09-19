# Generate an airstrike line
summon oak_boat ~ ~50 ~ {CustomName:"\"boat_strike\"", Passengers:[{id:creeper, powered:true,CustomName:"\"air_strike\"",NoAI:1b,PersistenceRequired:1b,Silent:true,Invulnerable:true,ExplosionRadius:20,Fuse:0}]}
effect give @e[name="air_strike"] invisibility infinite