#只会在有charged_projectiles了之后才真正生效
$item modify entity @s weapon.mainhand {function:"modify_contents",component:"charged_projectiles",modifier:[{"function":"set_item","item":"$(id)"},{function:"set_components",components:$(components)}]}
#$say $(id)
#tellraw @a ["enti: ",{entity:"@s",nbt:"SelectedItem.components"}]

item modify entity @s weapon.mainhand {function:"set_components",components:{custom_data:{item_projectiles:true}}}
#生存模式的处理
execute as @s[gamemode=creative] run return 1

execute if items entity @s weapon.mainhand crossbow[enchantments~[{enchantments:infinity}]] run return fail
#不论消耗什么箭矢，返回的都是普通箭矢（bug）
give @s arrow
execute if items entity @s weapon.offhand #bundles run return run function cbp:modify_player/modify_bundle with entity @s equipment.offhand.components."minecraft:bundle_contents".[0]
item modify entity @s weapon.offhand cbp:consume_projectile