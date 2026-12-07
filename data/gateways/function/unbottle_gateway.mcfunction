# Remove lore
#! Would also remove lore from other sources, not sure how to address.
data remove entity @s Item.components."minecraft:lore"

# Rename
data modify entity @s Item.components."minecraft:custom_name" set value {"text":"Gateway Essence"}
execute if data entity @s {Item: {components: {"minecraft:custom_data": {Placement: "Exact"}}}} run data modify entity @s Item.components."minecraft:custom_name" set value {"text":"Gateway Extract"}

# Remove custom tags
data remove entity @s Item.components."minecraft:custom_data".Dimension
data remove entity @s Item.components."minecraft:custom_data".X
data remove entity @s Item.components."minecraft:custom_data".Y
data remove entity @s Item.components."minecraft:custom_data".Z
data remove entity @s Item.components."minecraft:custom_data".Placement

# potentially remove custom_data root, so can stack with vanilla named items,
# but may intefere with other datapacks?
# currently results in {"minecraft:custom_data": {}}

# Remove enchantment_glint_override (guard condition)
data remove entity @s Item.components."minecraft:enchantment_glint_override"

# Allow immediate pickup
data modify entity @s PickupDelay set value 0

# Play sound for feedback
playsound minecraft:block.amethyst_cluster.break master @a ~ ~ ~
