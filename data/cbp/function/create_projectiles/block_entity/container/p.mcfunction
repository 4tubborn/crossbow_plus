data modify storage cbp tmp_container[0].item.Slot set from storage cbp tmp_container[0].slot
data modify storage cbp cache.falling_block.TileEntityData.Items append from storage cbp tmp_container[0].item

data remove storage cbp tmp_container[0]
execute unless data storage cbp {tmp_container:[]} run return run function cbp:create_projectiles/block_entity/container/p
data remove storage cbp tmp_container