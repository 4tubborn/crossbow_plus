data modify entity @s Motion set from storage cbp motion

data modify entity @s {} merge from storage cbp merge_data

tag @s add cbp.shot_item_projectiles
tag @s remove item_projectiles