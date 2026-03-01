scoreboard players set @a delivery_count 0
scoreboard players set #total delivery_count 0
scoreboard players set #flag is_finished_game 0

tag @a[ tag=color_red ] remove color_red
tag @a[ tag=color_orange ] remove color_orange
tag @a[ tag=color_yellow ] remove color_yellow
tag @a[ tag=color_green ] remove color_green
tag @a[ tag=color_light_blue ] remove color_light_blue
tag @a[ tag=color_blue ] remove color_blue
tag @a[ tag=color_purple ] remove color_purple
tag @a[ tag=color_pink ] remove color_pink

kill @e[type=minecraft:item_display]

function wand_relics:macro/cleanup/update_wand_stand { item_id: "fire_wand" }
function wand_relics:macro/cleanup/update_wand_stand { item_id: "thunder_wand" }
function wand_relics:macro/cleanup/update_wand_stand { item_id: "wind_wand" }
function wand_relics:macro/cleanup/update_wand_stand { item_id: "swap_wand" }
function wand_relics:macro/cleanup/update_wand_stand { item_id: "quiz_wand" }
function wand_relics:macro/cleanup/update_wand_stand { item_id: "reflection_wand" }

scoreboard objectives setdisplay sidebar

scoreboard players set #index chest_index 0
execute if data storage wand_relics:config item_chest_pos run function wand_relics:feature/start_game/remove_chest
data remove storage wand_relics:config item_chest_pos

clear @a
