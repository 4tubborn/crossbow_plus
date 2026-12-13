$summon item ^ ^ ^ {"Tags":["item_projectiles"],"Item":$(tmp_projectile_id),"PickupDelay":40}

execute as @n[type=item,tag=item_projectiles,predicate=cbp:totem_of_undying,predicate=!cbp:on_ground,distance=..5] run function cbp:after_action/undying/init
#data modify storage cbp tmp_create_cmd set value 2
scoreboard players set #create_type cbp.tmp 2
function cbp:after_action/rm_falling_block