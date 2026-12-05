execute as @e[name=n2] run effect give @s glowing infinite
$execute at @e[name=n2] run fill ~$(egg_power) ~ ~$(egg_power) ~-$(egg_power) ~-$(egg_power) ~-$(egg_power) fire keep
kill @e[name=n2]
