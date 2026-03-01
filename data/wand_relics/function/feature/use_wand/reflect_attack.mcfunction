scoreboard players operation @s hit_damage = @s damage_token
scoreboard players operation @s hit_damage -= @s prev_damage_token
scoreboard players operation @s hit_damage /= #convert_damage_divider const
scoreboard players operation @s hit_damage /= #half_divider const
execute store result storage wand_relics:temp reflect_attack_args.damage int 1 run scoreboard players get @s hit_damage

execute on attacker run function wand_relics:macro/use_wand/reflect_attack with storage wand_relics:temp reflect_attack_args

data remove storage wand_relics:temp reflect_attack_args
