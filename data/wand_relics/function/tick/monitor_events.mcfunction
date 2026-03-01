execute if score #total delivery_count >= #max chest_index unless score #flag is_finished_game matches 1 \
  run function wand_relics:feature/finish_game

execute as @e[ tag=delivery_chest ] \
  if data entity @s interaction \
  unless score #flag is_finished_game matches 1 \
  at @s as @a[ distance=..5 ] run function wand_relics:feature/deliver_wand/deliver_wand
data remove entity @e[ tag=delivery_chest, limit=1 ] interaction

function wand_relics:tick/register_use_wand_event { item_id: "fire_wand", target: "at @s", event_handler: "shoot_fireball" }
function wand_relics:tick/register_use_wand_event { item_id: "wind_wand", target: "at @s", event_handler: "shoot_windcharge" }
function wand_relics:tick/register_use_wand_event { item_id: "thunder_wand", target: "at @s", event_handler: "shoot_thunderbolt" }
function wand_relics:tick/register_use_wand_event { item_id: "swap_wand", target: "at @s", event_handler: "swap_coordinate/use_swap_wand" }
function wand_relics:tick/register_use_wand_event { item_id: "quiz_wand", target: "as @r at @s", event_handler: "give_quiz/give_quiz" }

scoreboard players reset @a on_use_carrot_on_a_stick

execute as @a[ tag=quiz_in_progress ] \
  if score @s quiz_timer matches 0 \
  run function wand_relics:macro/use_wand/give_quiz/answer_quiz { answer: -1 }

execute as @a if score @s damage_token > @s prev_damage_token \
  if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[ minecraft:custom_data~{ wand_relics: { id: "reflection_wand" } } ] \
  at @s run function wand_relics:feature/use_wand/reflect_attack
execute as @a run scoreboard players operation @s prev_damage_token = @s damage_token
