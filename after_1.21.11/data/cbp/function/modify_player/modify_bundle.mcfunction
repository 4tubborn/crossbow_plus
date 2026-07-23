#25w43a及以后
say bundle

$item modify entity @s weapon.offhand {"function":"modify_contents",component:"bundle_contents",modifier:{function:"filtered",item_filter:{items:"$(id)"},on_pass:{"function":"reference",name:"cbp:consume_projectile"}}}