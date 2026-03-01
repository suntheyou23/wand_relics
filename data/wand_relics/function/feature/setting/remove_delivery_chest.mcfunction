kill @e[ tag=delivery_chest ]

data modify storage wand_relics:config delivery_chest_pos.item_id set value "minecraft:air"
function wand_relics:utils/set_block with storage wand_relics:config delivery_chest_pos

data remove storage wand_relics:config delivery_chest_pos
