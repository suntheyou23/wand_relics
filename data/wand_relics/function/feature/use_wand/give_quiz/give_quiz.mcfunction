# Stop player movement

attribute @s minecraft:movement_speed base set 0
attribute @s minecraft:jump_strength base set 0

data modify storage wand_relics:temp quiz_index_range.min set value 0
execute store result storage wand_relics:temp quiz_index_range.max int 1 run scoreboard players get #max quiz_index

execute store result storage wand_relics:temp get_quiz_args.index int 1 run function wand_relics:utils/random_generator with storage wand_relics:temp quiz_index_range

function wand_relics:macro/use_wand/give_quiz/get_quiz with storage wand_relics:temp get_quiz_args

function wand_relics:macro/use_wand/give_quiz/display_quiz with storage wand_relics:temp display_quiz_args
function wand_relics:feature/use_wand/give_quiz/set_quiz_timer

data remove storage wand_relics:temp quiz_index_range
data remove storage wand_relics:temp get_quiz_args
data remove storage wand_relics:temp display_quiz_args
