$data modify storage wand_relics:temp assign_player_color_args.color set from storage wand_relics:config player_colors[$(index)]

function wand_relics:macro/start_game/setting_player/assign_player_color with storage wand_relics:temp assign_player_color_args

data remove storage wand_relics:temp assign_player_color_args
