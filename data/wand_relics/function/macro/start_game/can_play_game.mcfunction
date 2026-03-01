execute unless entity @e[ tag=delivery_chest ] \
  run tellraw @a { text: "納品用チェストを設置してからゲームを開始してください。", color: "red" }
execute unless entity @e[ tag=delivery_chest ] run return 0

execute store result score #count wand_stand run data get storage wand_relics:config wand_stand_pos
execute unless score #count wand_stand = #max chest_index \
  run tellraw @a { text: "杖用台座の設置数が足りません。全ての台座を設置してからゲームを開始してください。", color: "red" }
execute unless score #count wand_stand = #max chest_index \
  run tellraw @a [\
    { text: "現在の設置数: ", color: "red" }, \
    { score: { name: "#count", objective: "wand_stand" }, color: "red" }, \
    { text: "台", color: "red" }, \
  ]
execute unless score #count wand_stand = #max chest_index run return 0

scoreboard players set #player_count player_color_index 0
execute as @a run scoreboard players add #player_count player_color_index 1

execute if score #player_count player_color_index > #max player_color_index \
  run tellraw @a [\
    { text: "プレイ可能人数を超えています、プレイヤー数を ", color: "red" }, \
    { score: { name: "#max", objective: "player_color_index" }, color: "red" }, \
    { text: "人 に減らしてからゲームを開始してください。", color: "red" }, \
  ]
execute if score #player_count player_color_index > #max player_color_index \
  run tellraw @a [\
    { text: "現在のプレイヤー人数: ", color: "red" }, \
    { score: { name: "#player_count", objective: "player_color_index" }, color: "red" }, \
    { text: "人", color: "red" }, \
  ]
execute if score #player_count player_color_index > #max player_color_index run return 0

return 1
