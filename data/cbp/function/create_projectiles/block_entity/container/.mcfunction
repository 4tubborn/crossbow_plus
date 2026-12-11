data modify storage cbp tmp_container set from storage cbp tmp_projectile_id.components."minecraft:container"
data modify storage cbp cache.falling_block.TileEntityData.CustomName set from storage cbp tmp_projectile_id.components."minecraft:custom_name"
data modify storage cbp cache.falling_block.TileEntityData.Items set value []
function cbp:create_projectiles/block_entity/container/p