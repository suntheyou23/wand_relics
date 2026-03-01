execute if score @s quiz_timer matches 0 run title @s title "時間切れ..."
execute unless score @s quiz_timer matches 0 run title @s title "不正解..."

bossbar remove wand_relics:quiz_timer
tag @s remove quiz_in_progress

playsound minecraft:entity.villager.no master @s

# Give a penalty
effect give @s minecraft:nausea 15
