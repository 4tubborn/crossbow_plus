execute in overworld run summon text_display 0.0 0.0 0.0 {Tags:["cbp.ray"]}
data modify entity @n[type=text_display,tag=cbp.ray] Pos set from storage cbp motion
execute as @n[type=text_display,tag=cbp.ray] at @s run tp @s ~ ~ ~ facing 0.0 0.0 0.0
#tp @n[type=text_display,tag=cbp.ray] ~ ~ ~
#tag @n[type=text_display,tag=cbp.tmp_ray] add cbp.ray
#tag @n[type=text_display,tag=cbp.tmp_ray] remove cbp.tmp_ray

#scoreboard players set @n[type=text_display,tag=cbp.ray] cbp.ray_steps 0

kill @s

#data modify storage cbp tmp_create_cmd set value 3
scoreboard players set #create_type cbp.tmp 3

scoreboard players set #ray_step cbp.tmp 0

execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:blaze_powder"}} rotated as @n[type=text_display,tag=cbp.ray] run return run function cbp:after_action/ray/forward_fire_boom
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:echo_shard"}} rotated as @n[type=text_display,tag=cbp.ray] run return run function cbp:after_action/ray/forward_sonic_boom
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:lightning"}} rotated as @n[type=text_display,tag=cbp.ray] run return run function cbp:after_action/ray/forward_lightning_bolt
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:clay_ball"}} rotated as @n[type=text_display,tag=cbp.ray] run return run function cbp:after_action/ray/forward_evoker_fangs