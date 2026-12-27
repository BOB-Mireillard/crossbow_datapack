# Give the AK47: a stick that looks like a crossbow, holding right click shoots (see ak_shoot advancement)
# consumable with a huge consume time = "using item" as long as right click is held, never consumed

clear @s stick[custom_data~{ak47:1b}]
item replace entity @s hotbar.0 with stick[custom_name='"AK47"',custom_data={ak47:1b},item_model="minecraft:crossbow",max_stack_size=1,consumable={consume_seconds:1000000,animation:"none",has_consume_particles:false}]
