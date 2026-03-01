scoreboard objectives add const dummy

scoreboard players set #inverter const -1
scoreboard players set #half_divider const 2
scoreboard players set #convert_damage_divider const 10

scoreboard players set #debug_mode const 0
scoreboard players set #world_border_size const 301

scoreboard players operation #max_coordinate const = #world_border_size const
scoreboard players operation #max_coordinate const /= #half_divider const
scoreboard players operation #min_coordinate const = #max_coordinate const
scoreboard players operation #min_coordinate const *= #inverter const
execute store result storage wand_relics:config place_chest_range.min int 1 run scoreboard players get #min_coordinate const
execute store result storage wand_relics:config place_chest_range.max int 1 run scoreboard players get #max_coordinate const
