execute if score #create_type cbp.tmp matches 5 run return run function cbp:create_projectiles/create/falling_block

#处理特殊projectile：若传入的BlockState无效（即传入的数据不是方块id），falling_block会变成沙子
execute unless data storage cbp {"tmp_projectile_id":{"id":"minecraft:sand"}} if data entity @s {BlockState:{Name:"minecraft:sand"}} run return run function cbp:create_projectiles/dispatch
#tnt有对应方块所以falling_block不会变成沙子，上述判断失效，故单独做判断
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:tnt"}} run return run function cbp:create_projectiles/create/special with storage cbp tmp_projectile_id
#转换components
function cbp:create_projectiles/block_entity/_

function cbp:create_projectiles/create/falling_block