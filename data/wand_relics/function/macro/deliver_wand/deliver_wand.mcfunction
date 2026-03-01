$data modify storage wand_relics:temp update_wand_stand_args set from storage wand_relics:config wand_stand_pos.$(item_id)
$data modify storage wand_relics:temp update_wand_stand_args.item_id set value "minecraft:$(color)_concrete"

function wand_relics:utils/set_block with storage wand_relics:temp update_wand_stand_args

execute store result score @s display_wand_pos_y run data get storage wand_relics:temp update_wand_stand_args.y
execute store result storage wand_relics:temp update_wand_stand_args.y int 1.013 run scoreboard players add @s display_wand_pos_y 1

function wand_relics:macro/deliver_wand/display_wand with storage wand_relics:temp update_wand_stand_args

tellraw @s "杖を納品しました!!"
playsound minecraft:entity.player.levelup master @s ~ ~ ~

scoreboard players add @s delivery_count 1
scoreboard players add #total delivery_count 1

item replace entity @s weapon.mainhand with minecraft:air
data remove storage wand_relics:temp update_wand_stand_args
