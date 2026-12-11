#tp @s ~ ~ ~ 0.0 0.0
scoreboard players set @s cbp.ray_steps 0

tag @e[distance=..5] add cbp.undying_protection

effect give @e[tag=cbp.undying_protection,distance=..5] resistance infinite 4 true

function cbp:after_action/undying/visual