#tellraw @a ["main: ",{entity:"@s",nbt:"SelectedItem.components"}]

advancement revoke @s only cbp:shot_crossbow

function cbp:shot/set_tmp_data with entity @s

#给玩家添加标签防止选中错误玩家
tag @s add cbp.player

scoreboard players reset #headwear cbp.tmp
scoreboard players reset #explosive cbp.tmp
data remove storage cbp cache

execute if items entity @s weapon.mainhand crossbow[enchantments~[{enchantments:"cbp:headwear"}]] run scoreboard players set #headwear cbp.tmp 1
execute if items entity @s weapon.mainhand crossbow[enchantments~[{enchantments:"cbp:instantaneous_explosion"}]] run scoreboard players set #explosive cbp.tmp 1

#清除缓存的create类型
scoreboard players reset #create_type cbp.tmp

execute as @e[type=arrow,distance=..10,predicate=cbp:item_arrow] at @s run function cbp:create_projectiles/_
item modify entity @s weapon.mainhand {function:"set_custom_data",tag:{ignore:false,item_projectiles:false}}

tag @s remove cbp.player
#data remove storage cbp tmp_projectile_id