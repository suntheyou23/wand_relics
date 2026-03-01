execute if score #index chest_index >= #max chest_index run return 0

$data modify storage wand_relics:temp remove_chest_args set from storage wand_relics:config item_chest_pos[$(index)]
data modify storage wand_relics:temp remove_chest_args.item_id set value "minecraft:air"

function wand_relics:utils/set_block with storage wand_relics:temp remove_chest_args

data remove storage wand_relics:temp remove_chest_args
