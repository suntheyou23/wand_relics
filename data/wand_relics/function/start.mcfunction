execute if score #debug_mode const matches 1 run gamerule minecraft:send_command_feedback true
execute unless score #debug_mode const matches 1 run gamerule minecraft:send_command_feedback false

execute store result score #flag can_play_game run function wand_relics:macro/start_game/can_play_game
execute if score #flag can_play_game matches 0 run return -1

function wand_relics:cleanup

scoreboard players set #index player_color_index 0
execute unless score #flag can_play_game matches 0 as @a run function wand_relics:feature/start_game/setting_player

function wand_relics:feature/start_game/init_worldborder

scoreboard players set #index chest_index 0
function wand_relics:feature/start_game/place_chest

function wand_relics:feature/start_game/display_start


