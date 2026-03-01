execute anchored eyes run summon minecraft:fireball ^ ^ ^2 { Tags: ["fireball"], ExplosionPower: 3 }
execute rotated as @s positioned 0.0 0.0 0.0 positioned ^ ^ ^1 summon minecraft:marker \
  run function wand_relics:utils/get_direction_vector { tag: fireball }

playsound minecraft:item.firecharge.use neutral @s ~ ~ ~

tag @e[ type=minecraft:fireball, tag=fireball ] remove fireball
