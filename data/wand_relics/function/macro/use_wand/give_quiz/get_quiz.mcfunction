$data modify storage wand_relics:temp display_quiz_args set from storage wand_relics:config quizzes[$(index)]
execute store result score @s correct_answer run data get storage wand_relics:temp display_quiz_args.correct_answer
