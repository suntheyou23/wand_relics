title @s reset

# Restart player movement
attribute @s minecraft:jump_strength base reset
attribute @s minecraft:movement_speed base reset

$execute if score @s correct_answer matches $(answer) run function wand_relics:feature/use_wand/give_quiz/correct_action
$execute unless score @s correct_answer matches $(answer) run function wand_relics:feature/use_wand/give_quiz/incorrect_action
