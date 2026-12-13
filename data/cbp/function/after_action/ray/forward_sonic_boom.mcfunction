#say forward
particle sonic_boom ~ ~ ~ 0.0 0.0 0.0 0 1 force
execute as @e[distance=..2] run damage @s 5 sonic_boom by @p[tag=cbp.player]
scoreboard players add #ray_step cbp.tmp 1
execute if score #ray_step cbp.tmp matches 50.. run return run function cbp:after_action/ray/end
execute positioned ^ ^ ^-0.5 unless block ~ ~ ~ #cbp:can_pass run return run function cbp:after_action/ray/end
execute positioned ^ ^ ^-0.5 run function cbp:after_action/ray/forward_sonic_boom