execute as @e[type=item,tag=cbp.shot_item_projectiles,predicate=cbp:totem_of_undying] at @s run function cbp:after_action/undying/detect

execute as @e[tag=cbp.undying_protection] at @s unless entity @e[predicate=cbp:totem_of_undying,distance=..5] run function cbp:after_action/undying/entity/leave