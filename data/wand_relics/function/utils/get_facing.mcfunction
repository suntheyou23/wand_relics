execute store result score @s player_yaw run data get entity @s Rotation[0]
$execute if score @s player_yaw matches -45..44 run data modify storage $(target) $(target_path) set value south
$execute if score @s player_yaw matches 45..134 run data modify storage $(target) $(target_path) set value west
$execute if score @s player_yaw matches 135..180 run data modify storage $(target) $(target_path) set value north
$execute if score @s player_yaw matches -180..-136 run data modify storage $(target) $(target_path) set value north
$execute if score @s player_yaw matches -135..-46 run data modify storage $(target) $(target_path) set value east
