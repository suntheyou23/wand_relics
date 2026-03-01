$execute positioned $(x) 0 $(z) positioned over motion_blocking run summon minecraft:marker ~ ~ ~ { Tags: ["get_ground_pos_marker"] }
$execute store result storage wand_relics:config item_chest_pos[$(index)].y int 1 \
  run data get entity @e[ type=minecraft:marker, tag=get_ground_pos_marker, limit=1 ] Pos[1]

kill @e[ type=minecraft:marker, tag=get_ground_pos_marker ]
