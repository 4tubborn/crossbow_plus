#用于 after_action/entity
data modify storage cbp merge_data.Owner set from entity @s UUID
data modify storage cbp merge_data.owner set from storage cbp merge_data.Owner
data modify storage cbp merge_data.Thrower set from storage cbp merge_data.Owner

execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:water_bucket"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:water"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:lava_bucket"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:lava"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:fire_charge"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:small_fireball"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:dragon_breath"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:dragon_fireball"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:ghast_tear"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:llama_spit"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:shulker_shell"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:shulker_bullet"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:wither_skeleton_skull"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:wither_skull"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:powder_snow_bucket"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:powder_snow"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:flint_and_steel"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:fire"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:lightning_rod"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:lightning"
execute if data storage cbp {"tmp_projectile_id":{"id":"minecraft:waxed_lightning_rod"}} run return run data modify storage cbp tmp_projectile_id.id set value "minecraft:lightning"