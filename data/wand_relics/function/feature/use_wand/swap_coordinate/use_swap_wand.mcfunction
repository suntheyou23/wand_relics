scoreboard players set @s search_entity_index 0
scoreboard players set @s is_swapped 0

execute store result storage wand_relics:temp swap_coordinate_args.own_x double 1 run data get entity @s Pos[0]
execute store result storage wand_relics:temp swap_coordinate_args.own_y double 1 run data get entity @s Pos[1]
execute store result storage wand_relics:temp swap_coordinate_args.own_z double 1 run data get entity @s Pos[2]

execute anchored eyes run execute positioned ^ ^ ^ run function wand_relics:feature/use_wand/swap_coordinate/search_entity

data remove storage wand_relics:temp swap_coordinate_args
