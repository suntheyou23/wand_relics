title @a title "ゲーム終了"
playsound minecraft:ui.toast.challenge_complete master @a ~ ~ ~

scoreboard objectives setdisplay sidebar delivery_count

scoreboard players set #flag is_finished_game 1
