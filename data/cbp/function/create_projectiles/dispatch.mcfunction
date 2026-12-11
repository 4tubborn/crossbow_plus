scoreboard players reset #success cbp.tmp
execute store success score #success cbp.tmp run function cbp:create_projectiles/check/special with storage cbp tmp_projectile_id
execute if score #success cbp.tmp matches 1 run return run function cbp:create_projectiles/create/special with storage cbp tmp_projectile_id
execute store success score #success cbp.tmp run function cbp:create_projectiles/check/egg with storage cbp tmp_projectile_id
execute if score #success cbp.tmp matches 1 run return run function cbp:create_projectiles/create/egg with storage cbp
execute store success score #success cbp.tmp run function cbp:create_projectiles/check/ray with storage cbp tmp_projectile_id
execute if score #success cbp.tmp matches 1 run return run function cbp:create_projectiles/create/ray with storage cbp tmp_projectile_id
execute store success score #success cbp.tmp run function cbp:create_projectiles/check/spawn_egg with storage cbp tmp_projectile_id
execute if score #success cbp.tmp matches 1 run return run function cbp:create_projectiles/create/spawn_egg with storage cbp tmp_projectile_id

#若都不满足则为掉落物
function cbp:create_projectiles/create/item with storage cbp