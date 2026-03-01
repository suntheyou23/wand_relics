$execute as @a[ scores={ on_use_carrot_on_a_stick=1..} ] \
  if items entity @s weapon.mainhand minecraft:carrot_on_a_stick[minecraft:custom_data~{ wand_relics: { id: $(item_id) } }] \
  $(target) run function wand_relics:feature/use_wand/$(event_handler)
