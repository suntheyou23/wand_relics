execute if score #index chest_index >= #max chest_index run return 0

execute store result storage wand_relics:temp pick_item_args.index int 1 run scoreboard players get #index chest_index
function wand_relics:macro/start_game/place_chest/pick_item with storage wand_relics:temp pick_item_args

scoreboard players add #index chest_index 1
function wand_relics:feature/start_game/place_chest

