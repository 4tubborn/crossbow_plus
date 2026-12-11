#去掉_spawn_egg，只保留前面的实体id
data modify storage cbp tmp_projectile_id.id set string storage cbp tmp_projectile_id.id 0 -10

#data modify storage cbp tmp_create_cmd set value 4
scoreboard players set #create_type cbp.tmp 4

#tellraw @a {storage:cbp,nbt:tmp_create_cmd}
function cbp:create_projectiles/create/special with storage cbp tmp_projectile_id