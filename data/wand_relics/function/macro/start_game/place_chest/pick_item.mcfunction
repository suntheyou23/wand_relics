data modify storage wand_relics:config item_chest_pos append value {}
$execute store result storage wand_relics:config item_chest_pos[$(index)].x int 1 \
  run function wand_relics:utils/random_generator with storage wand_relics:config place_chest_range
$execute store result storage wand_relics:config item_chest_pos[$(index)].z int 1 \
  run function wand_relics:utils/random_generator with storage wand_relics:config place_chest_range

$data modify storage wand_relics:temp get_ground_pos_args set from storage wand_relics:config item_chest_pos[$(index)]
$data modify storage wand_relics:temp get_ground_pos_args.index set value $(index)

function wand_relics:macro/start_game/place_chest/get_ground_pos with storage wand_relics:temp get_ground_pos_args

$data modify storage wand_relics:temp place_chest_args set from storage wand_relics:config item_chest_pos[$(index)]
$data modify storage wand_relics:temp place_chest_args.loot_table_id set from storage wand_relics:config chest_items[$(index)]

function wand_relics:macro/start_game/place_chest/place_chest with storage wand_relics:temp place_chest_args

data remove storage wand_relics:temp get_ground_pos_args
data remove storage wand_relics:temp place_chest_args
