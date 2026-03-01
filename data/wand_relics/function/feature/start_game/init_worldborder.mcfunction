data modify storage wand_relics:temp init_worldborder_args set value { x: 0, z: 0 }
execute store result storage wand_relics:temp init_worldborder_args.size int 1 run scoreboard players get #world_border_size const

function wand_relics:macro/start_game/init_worldborder with storage wand_relics:temp init_worldborder_args

data remove storage wand_relics:temp init_worldborder_args
