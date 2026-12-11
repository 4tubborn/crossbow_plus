#执行者为箭矢

#tellraw @a ["START: ",{score:{name:"#create_type",objective:"cbp.tmp"}}]
#tellraw @a {storage:cbp,nbt:"tmp_projectile_id"}
data modify storage cbp motion set from entity @s Motion

kill @s
#使用缓存的create类型直接生成
execute if score #create_type cbp.tmp matches 0 run return run function cbp:create_projectiles/create/special with storage cbp tmp_projectile_id
execute if score #create_type cbp.tmp matches 1 run return run function cbp:create_projectiles/create/egg with storage cbp
execute if score #create_type cbp.tmp matches 2 run return run function cbp:create_projectiles/create/item with storage cbp
execute if score #create_type cbp.tmp matches 3 run return run function cbp:create_projectiles/create/ray with storage cbp tmp_projectile_id
execute if score #create_type cbp.tmp matches 4 run return run function cbp:create_projectiles/create/spawn_egg with storage cbp tmp_projectile_id
#生成falling_block，然后再对特殊projectile处理

#say 1

function cbp:create_projectiles/summon with storage cbp tmp_projectile_id

execute as @n[type=falling_block,tag=item_projectiles,distance=..1] run function cbp:create_projectiles/as_falling_block

#tellraw @a ["END: ",{score:{name:"#create_type",objective:"cbp.tmp"}}]