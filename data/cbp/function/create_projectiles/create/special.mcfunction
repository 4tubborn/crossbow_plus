$summon $(id) ^ ^ ^ {"Tags":["item_projectiles"],"Item":{id:"$(id)",components:$(components)},pickup:1b,ShowBottom:false}
execute if score #explosive cbp.tmp matches 1 as @n[tag=item_projectiles,type=tnt,distance=..5] run data modify entity @s fuse set value -1s
execute as @n[tag=item_projectiles,type=end_crystal,distance=..5] run function cbp:after_action/crystal/motion
#data modify entity @n[tag=item_projectiles,type=trident,distance=..5] pickup set value 1b
#data modify storage cbp tmp_create_cmd set value 0
scoreboard players set #create_type cbp.tmp 0

function cbp:after_action/rm_falling_block