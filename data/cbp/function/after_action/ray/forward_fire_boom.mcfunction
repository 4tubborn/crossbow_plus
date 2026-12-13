#say forward
particle flame ~ ~ ~ 0.0 0.0 0.0 0 1 force
execute as @e[distance=..2] run damage @s 1 on_fire by @p[tag=cbp.player]
execute as @e[distance=..2] run data modify entity @p[tag=cbp.player] Fire set value 100
scoreboard players add #ray_step cbp.tmp 1
execute if score #ray_step cbp.tmp matches 50.. run return run function cbp:after_action/ray/end
execute positioned ^ ^ ^-0.5 unless block ~ ~ ~ #cbp:can_pass run return run function cbp:after_action/ray/end
execute positioned ^ ^ ^-0.5 run function cbp:after_action/ray/forward_fire_boom