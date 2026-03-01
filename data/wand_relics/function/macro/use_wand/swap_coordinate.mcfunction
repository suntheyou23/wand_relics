$tp @e[ tag=swap_target_entity ] $(own_x) $(own_y) $(own_z)
$tp @s $(target_x) $(target_y) $(target_z)

tag @e[ tag=swap_target_entity ] remove swap_target_entity
tag @e[ tag=swap_target_candidate_entity ] remove swap_target_candidate_entity
return 1
