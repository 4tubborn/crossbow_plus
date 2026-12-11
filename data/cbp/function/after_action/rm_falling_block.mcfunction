#执行者为falling_block（无缓存时），或为空（有缓存时）
#后续处理，复制motion,owner等

execute as @n[type=!falling_block,type=!arrow,tag=item_projectiles,distance=..5] run function cbp:after_action/entity

kill @s