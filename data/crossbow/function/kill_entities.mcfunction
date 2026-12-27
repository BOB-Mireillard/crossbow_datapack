# Kill all the droped entities
kill @e[type=tnt]
kill @e[type=item,nbt={Item:{id:"minecraft:barrier"}}]
kill @e[type=item,nbt={Item:{id:"minecraft:endermite_spawn_egg"}}]
kill @e[type=item,nbt={Item:{id:"minecraft:egg"}}]
kill @e[type=item,nbt={Item:{id:"minecraft:crossbow"}}]
kill @e[type=item,nbt={Item:{id:"minecraft:stick"}}]
execute as @e[type=arrow, name="bullet_strike",nbt={inGround:true}] at @s run kill @s
execute as @e[type=arrow, name="bullet",nbt={inGround:true}] at @s run kill @s
