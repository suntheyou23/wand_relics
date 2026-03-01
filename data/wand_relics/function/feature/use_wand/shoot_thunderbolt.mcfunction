execute store result score #min_x shoot_thunderbolt_pos run data get entity @s Pos[0]
execute store result score #max_x shoot_thunderbolt_pos run data get entity @s Pos[0]
execute store result score #min_z shoot_thunderbolt_pos run data get entity @s Pos[2]
execute store result score #max_z shoot_thunderbolt_pos run data get entity @s Pos[2]

execute store result storage wand_relics:temp shoot_thunderbolt_x_range.min double 1 \
  run scoreboard players remove #min_x shoot_thunderbolt_pos 15
execute store result storage wand_relics:temp shoot_thunderbolt_x_range.max double 1 \
  run scoreboard players add #max_x shoot_thunderbolt_pos 15
execute store result storage wand_relics:temp shoot_thunderbolt_z_range.min double 1 \
  run scoreboard players remove #min_z shoot_thunderbolt_pos 15
execute store result storage wand_relics:temp shoot_thunderbolt_z_range.max double 1 \
  run scoreboard players add #max_z shoot_thunderbolt_pos 15

execute store result storage wand_relics:temp shoot_thunderbolt_args.x double 1 run function wand_relics:utils/random_generator with storage wand_relics:temp shoot_thunderbolt_x_range
execute store result storage wand_relics:temp shoot_thunderbolt_args.z double 1 run function wand_relics:utils/random_generator with storage wand_relics:temp shoot_thunderbolt_z_range
execute store result storage wand_relics:temp shoot_thunderbolt_args.y double 1 run data get entity @s Pos[1]

function wand_relics:macro/use_wand/shoot_thunderbolt with storage wand_relics:temp shoot_thunderbolt_args

data remove storage wand_relics:temp shoot_thunderbolt_x_range
data remove storage wand_relics:temp shoot_thunderbolt_z_range
data remove storage wand_relics:temp shoot_thunderbolt_args
