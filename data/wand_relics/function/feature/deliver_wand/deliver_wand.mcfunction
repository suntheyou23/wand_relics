# Get player color
execute if entity @s[ tag=color_red ] run data modify storage wand_relics:temp deliver_wand_args.color set value "red"
execute if entity @s[ tag=color_orange ] run data modify storage wand_relics:temp deliver_wand_args.color set value "orange"
execute if entity @s[ tag=color_yellow ] run data modify storage wand_relics:temp deliver_wand_args.color set value "yellow"
execute if entity @s[ tag=color_green ] run data modify storage wand_relics:temp deliver_wand_args.color set value "green"
execute if entity @s[ tag=color_light_blue ] run data modify storage wand_relics:temp deliver_wand_args.color set value "light_blue"
execute if entity @s[ tag=color_blue ] run data modify storage wand_relics:temp deliver_wand_args.color set value "blue"
execute if entity @s[ tag=color_purple ] run data modify storage wand_relics:temp deliver_wand_args.color set value "purple"
execute if entity @s[ tag=color_pink ] run data modify storage wand_relics:temp deliver_wand_args.color set value "pink"

# Check delivery target item
execute store result score @s delivery_flag unless score @s delivery_flag matches 1 \
  run function wand_relics:macro/deliver_wand/is_deliver_target_item { item_id: "fire_wand" }
execute store result score @s delivery_flag unless score @s delivery_flag matches 1 \
  run function wand_relics:macro/deliver_wand/is_deliver_target_item { item_id: "thunder_wand" }
execute store result score @s delivery_flag unless score @s delivery_flag matches 1 \
  run function wand_relics:macro/deliver_wand/is_deliver_target_item { item_id: "wind_wand" }
execute store result score @s delivery_flag unless score @s delivery_flag matches 1 \
  run function wand_relics:macro/deliver_wand/is_deliver_target_item { item_id: "swap_wand" }
execute store result score @s delivery_flag unless score @s delivery_flag matches 1 \
  run function wand_relics:macro/deliver_wand/is_deliver_target_item { item_id: "quiz_wand" }
execute store result score @s delivery_flag unless score @s delivery_flag matches 1 \
  run function wand_relics:macro/deliver_wand/is_deliver_target_item { item_id: "reflection_wand" }

execute if score @s delivery_flag matches 1 run function wand_relics:macro/deliver_wand/deliver_wand with storage wand_relics:temp deliver_wand_args

execute unless score @s delivery_flag matches 1 unless items entity @s weapon.mainhand * \
  run tellraw @s "納品する杖を持ってチェストを右クリックしてください。"
execute unless score @s delivery_flag matches 1 if items entity @s weapon.mainhand * \
  run tellraw @s "納品対象外のアイテムです。納品する杖を持ってチェストを右クリックしてください。"

scoreboard players set @s delivery_flag 0
data remove storage wand_relics:temp deliver_wand_args
