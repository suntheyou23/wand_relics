execute as @a[ tag=quiz_in_progress ] store result bossbar wand_relics:quiz_timer value \
  if score @s quiz_index matches 1.. \
  run scoreboard players remove @s quiz_timer 1
