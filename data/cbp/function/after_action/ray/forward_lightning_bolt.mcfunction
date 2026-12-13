#say forward
particle block{block_state:{Name:diamond_block}} ~ ~ ~ 0.0 0.0 0.0 0 10 force
summon lightning_bolt ^ ^ ^-1
scoreboard players add #ray_step cbp.tmp 1
execute if score #ray_step cbp.tmp matches 50.. run return run function cbp:after_action/ray/end
execute positioned ^ ^ ^-0.5 unless block ~ ~ ~ #cbp:can_pass run return run function cbp:after_action/ray/end
execute positioned ^ ^ ^-1 run function cbp:after_action/ray/forward_lightning_bolt
