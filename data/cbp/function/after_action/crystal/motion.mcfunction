#data modify entity @s ShowBottom set value false
summon item ~ ~ ~ {"PickupDelay":32767,Tags:["cbp.vehicle","cbp.init"],Item:{"id":"structure_void",components:{"item_model":"air"}}}

data modify entity @n[tag=cbp.vehicle,tag=cbp.init,type=item,distance=..5] Motion set from storage cbp motion
ride @s mount @n[tag=cbp.vehicle,tag=cbp.init,type=item,distance=..5]
tag @n[tag=cbp.vehicle,tag=cbp.init,type=item,distance=..5] remove cbp.init