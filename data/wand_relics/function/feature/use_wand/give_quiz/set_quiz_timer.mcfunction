tag @s add quiz_in_progress
bossbar add wand_relics:quiz_timer "残り時間"
bossbar set wand_relics:quiz_timer players @s
scoreboard players set @s quiz_timer 200
execute store result bossbar wand_relics:quiz_timer max run scoreboard players get @s quiz_timer
execute store result bossbar wand_relics:quiz_timer value run scoreboard players get @s quiz_timer
