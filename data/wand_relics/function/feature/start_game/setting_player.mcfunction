execute store result storage wand_relics:temp get_player_color_args.index int 1 run scoreboard players get #index player_color_index
function wand_relics:macro/start_game/setting_player/get_player_color with storage wand_relics:temp get_player_color_args

scoreboard players add #index player_color_index 1
