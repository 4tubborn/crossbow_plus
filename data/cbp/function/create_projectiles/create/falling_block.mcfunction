data modify entity @s {} merge from storage cbp cache.falling_block

execute if score #headwear cbp.tmp matches 1 run tag @s add cbp.headwear

data modify entity @s Motion set from storage cbp motion

tag @s add cbp.shot_item_projectiles
tag @s remove item_projectiles

scoreboard players set #create_type cbp.tmp 5