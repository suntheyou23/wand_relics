execute if score @s search_entity_index >= #max search_entity_index run return 0

execute as @e[ distance=0.001..1 ] if data entity @s Health run tag @s add swap_target_candidate_entity
execute if entity @e[ tag=swap_target_candidate_entity ] \
  run execute as @e[ tag=swap_target_candidate_entity, sort=nearest, limit=1 ] \
  run tag @s add swap_target_entity

execute if entity @e[ tag=swap_target_entity ] \
  run execute store result storage wand_relics:temp swap_coordinate_args.target_x double 1 \
  run data get entity @e[ tag=swap_target_entity, limit=1 ] Pos[0]
execute if entity @e[ tag=swap_target_entity ] \
  run execute store result storage wand_relics:temp swap_coordinate_args.target_y double 1 \
  run data get entity @e[ tag=swap_target_entity, limit=1 ] Pos[1]
execute if entity @e[ tag=swap_target_entity ] \
  run execute store result storage wand_relics:temp swap_coordinate_args.target_z double 1 \
  run data get entity @e[ tag=swap_target_entity, limit=1 ] Pos[2]

execute store result score @s is_swapped if entity @e[ tag=swap_target_entity ] \
  run function wand_relics:macro/use_wand/swap_coordinate with storage wand_relics:temp swap_coordinate_args

execute if score @s is_swapped matches 1 run return 0

scoreboard players add @s search_entity_index 1
execute positioned ^ ^ ^1 run function wand_relics:feature/use_wand/swap_coordinate/search_entity
