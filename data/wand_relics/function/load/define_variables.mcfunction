# for checking that can play game
scoreboard objectives add can_play_game dummy

# for setting player color
scoreboard objectives add player_color_index dummy
execute store result score #max player_color_index run data get storage wand_relics:config player_colors

# for place chest
scoreboard objectives add chest_index dummy
execute store result score #max chest_index run data get storage wand_relics:config chest_items

# for thunder_wand
scoreboard objectives add shoot_thunderbolt_pos dummy

# for swap_wand
scoreboard objectives add search_entity_index dummy
scoreboard players set #max search_entity_index 10
scoreboard objectives add is_swapped dummy

# for quiz_wand
scoreboard objectives add quiz_index dummy
execute store result score #max quiz_index run data get storage wand_relics:config quizzes
scoreboard players remove #max quiz_index 1
scoreboard objectives add correct_answer dummy
scoreboard objectives add quiz_timer dummy

# for reflection_wand
scoreboard objectives add damage_token minecraft.custom:minecraft.damage_taken
scoreboard objectives add prev_damage_token dummy
scoreboard objectives add hit_damage dummy

# for deliver_wand
scoreboard objectives add delivery_count dummy
scoreboard objectives add delivery_flag dummy
scoreboard objectives add player_yaw dummy
scoreboard objectives add display_wand_pos_y dummy
scoreboard objectives add wand_stand dummy

# for finishing game
scoreboard objectives add is_finished_game dummy
