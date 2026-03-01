title @s times 0 20s 0
title @s subtitle "チャット欄の問題に回答せよ"
title @s title "問題"

tellraw @s "------------------------------"
$tellraw @s "問題: $(question)"
tellraw @s "以下から正解をクリックしてください。"
$tellraw @s [{ text: "1. $(option1)", underline: true, \
  click_event: { action: "run_command", command: "function wand_relics:macro/use_wand/give_quiz/answer_quiz { answer: 1 }" } }]
$tellraw @s [{ text: "2. $(option2)", underline: true, \
  click_event: { action: "run_command", command: "function wand_relics:macro/use_wand/give_quiz/answer_quiz { answer: 2 }" } }]
$tellraw @s [{ text: "3. $(option3)", underline: true, \
  click_event: { action: "run_command", command: "function wand_relics:macro/use_wand/give_quiz/answer_quiz { answer: 3 }" } }]
$tellraw @s [{ text: "4. $(option4)", underline: true, \
  click_event: { action: "run_command", command: "function wand_relics:macro/use_wand/give_quiz/answer_quiz { answer: 4 }" } }]
tellraw @s "------------------------------"
