$execute unless items entity @s weapon.mainhand minecraft:carrot_on_a_stick[ minecraft:custom_data~{ wand_relics: { id: $(item_id) } } ] \
  run return 0

$data modify storage wand_relics:temp deliver_wand_args.item_id set value $(item_id)
return 1

