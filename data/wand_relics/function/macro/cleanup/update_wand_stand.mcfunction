$data modify storage wand_relics:temp update_wand_stand_args set from storage wand_relics:config wand_stand_pos.$(item_id)
data modify storage wand_relics:temp update_wand_stand_args.item_id set value "minecraft:light_gray_concrete"

function wand_relics:utils/set_block with storage wand_relics:temp update_wand_stand_args

data remove storage wand_relics:temp update_wand_stand_args
