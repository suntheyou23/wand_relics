execute anchored eyes run summon minecraft:wind_charge ^ ^ ^2 { Tags: ["wind_charge"], ExplosionPower: 3 }
execute rotated as @s positioned 0.0 0.0 0.0 positioned ^ ^ ^1 summon minecraft:marker \
  run function wand_relics:utils/get_direction_vector { tag: wind_charge }

playsound minecraft:entity.wind_charge.throw neutral @s ~ ~ ~

tag @e[ tag=wind_charge ] remove wind_charge
