forceload add 0 0

scoreboard objectives add cbp.ray_steps dummy

scoreboard objectives add cbp.special_entity dummy
scoreboard objectives add cbp.spawn_egg dummy
scoreboard objectives add cbp.egg dummy
scoreboard objectives add cbp.ray dummy
scoreboard objectives add cbp.tmp dummy
scoreboard players set #success cbp.tmp 0

function cbp:load/table

tellraw @a [{"color":"gold","translate":"Crossbow Plus Datapack loaded successfully! You can click %s to delete the data of the pack.","with":[\
{"text":"[here]","color":"green","click_event":{"action":"run_command","command":"/function cbp:remove"}}\
]}]