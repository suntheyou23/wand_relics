$execute unless data storage wand_relics:config item_name_map.$(item_id) \
  run tellraw @s { text: "不正なパラメーター: $(item_id)", color: "red" }
$execute unless data storage wand_relics:config item_name_map.$(item_id) run return -1

setblock ^ ^ ^ minecraft:light_gray_concrete

$data modify storage wand_relics:temp set_wand_stand_sign_args.item_name set from storage wand_relics:config item_name_map.$(item_id)
function wand_relics:utils/get_facing { target: "wand_relics:temp", target_path: set_wand_stand_sign_args.facing }

function wand_relics:macro/setting/set_wand_stand_sign with storage wand_relics:temp set_wand_stand_sign_args

$execute store result storage wand_relics:config wand_stand_pos.$(item_id).x int 1 run data get entity @s Pos[0]
$execute store result storage wand_relics:config wand_stand_pos.$(item_id).y int 1 run data get entity @s Pos[1]
$execute store result storage wand_relics:config wand_stand_pos.$(item_id).z int 1 run data get entity @s Pos[2]

data remove storage wand_relics:temp set_wand_stand_sign_args
