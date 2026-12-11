$summon egg ^ ^ ^ {"Tags":["item_projectiles"],"Item":$(tmp_projectile_id)}
#data modify storage cbp tmp_create_cmd set value 1
scoreboard players set #create_type cbp.tmp 1
function cbp:after_action/rm_falling_block