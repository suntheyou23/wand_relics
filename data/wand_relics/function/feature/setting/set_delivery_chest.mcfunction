function wand_relics:utils/get_facing { target: "wand_relics:temp", target_path: set_delivery_chest_args.facing }

function wand_relics:macro/setting/set_delivery_chest with storage wand_relics:temp set_delivery_chest_args
summon minecraft:interaction ^ ^ ^ { width: 2, height: 2, Tags: ["delivery_chest"] }

execute store result storage wand_relics:config delivery_chest_pos.x int 1 run data get entity @s Pos[0]
execute store result storage wand_relics:config delivery_chest_pos.y int 1 run data get entity @s Pos[1]
execute store result storage wand_relics:config delivery_chest_pos.z int 1 run data get entity @s Pos[2]

data remove storage wand_relics:temp set_delivery_chest_args
