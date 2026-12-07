# Store data into storage (use storage rather than directly to item in order to access from sign)
# @p can reach across dimensions, but is intended to be overwritten unless in a custom dimension (experimental)
data modify storage schwer:sgw_store Dimension set from entity @p Dimension
execute as @s[predicate=gateways:in_overworld] run data modify storage schwer:sgw_store Dimension set value "minecraft:overworld"
execute as @s[predicate=gateways:in_the_nether] run data modify storage schwer:sgw_store Dimension set value "minecraft:the_nether"
execute as @s[predicate=gateways:in_the_end] run data modify storage schwer:sgw_store Dimension set value "minecraft:the_end"
data modify storage schwer:sgw_store Placement set value "Default"
execute if data entity @s {Item: {components: {"minecraft:custom_name": "Gateway Extract"}}} run data modify storage schwer:sgw_store Placement set value "Exact"
execute store result storage schwer:sgw_store X int 1 run data get entity @s Pos[0]
execute store result storage schwer:sgw_store Y int 1 run data get entity @s Pos[1]
execute store result storage schwer:sgw_store Z int 1 run data get entity @s Pos[2]

# Store data into item
data modify entity @s Item.components."minecraft:custom_data".Dimension set from storage schwer:sgw_store Dimension
data modify entity @s Item.components."minecraft:custom_data".Placement set from storage schwer:sgw_store Placement
data modify entity @s Item.components."minecraft:custom_data".X set from storage schwer:sgw_store X
data modify entity @s Item.components."minecraft:custom_data".Y set from storage schwer:sgw_store Y
data modify entity @s Item.components."minecraft:custom_data".Z set from storage schwer:sgw_store Z

# Need to use a sign for dynamic lore (pre 1.20 (pack ver 15))
setblock ~ ~ ~ oak_sign{Text1:'[{"text":"Dimension: ","color":"gray","italic":false}, {"nbt":"Dimension","storage":"schwer:sgw_store","color":"gray","italic":false}]', Text2:'[{"text":"Destination: ","color":"gray","italic":false}, {"nbt":"X","storage":"schwer:sgw_store","color":"gray","italic":false}, {"text":" / ","color":"gray","italic":false}, {"nbt":"Y","storage":"schwer:sgw_store","color":"gray","italic":false}, {"text":" / ","color":"gray","italic":false}, {"nbt":"Z","storage":"schwer:sgw_store","color":"gray","italic":false}]', Text3:'[{"text":"Placement: ","color":"gray","italic":false}, {"nbt":"Placement","storage":"schwer:sgw_store","color":"gray","italic":false}]'}
# Append lore for Dimension, Destination, and Placement
data modify entity @s Item.tag.display.Lore append from block ~ ~ ~ Text1
data modify entity @s Item.tag.display.Lore append from block ~ ~ ~ Text2
data modify entity @s Item.tag.display.Lore append from block ~ ~ ~ Text3

# Need to use a sign for dynamic lore (1.20+ (pack ver 15)); use birch_sign since setblock to same block won't replace, even if different nbt data??
setblock ~ ~ ~ birch_sign{allow_op_features:1b, front_text:{messages:[[{"text":"Dimension: ","color":"gray","italic":false}, {"nbt":"Dimension","storage":"schwer:sgw_store","interpret":true,"color":"gray","italic":false}], [{"text":"Destination: ","color":"gray","italic":false}, {"nbt":"X","storage":"schwer:sgw_store","interpret":false,"color":"gray","italic":false}, {"text":" / ","color":"gray","italic":false}, {"nbt":"Y","storage":"schwer:sgw_store","interpret":false,"color":"gray","italic":false}, {"text":" / ","color":"gray","italic":false}, {"nbt":"Z","storage":"schwer:sgw_store","interpret":false,"color":"gray","italic":false}], [{"text":"Placement: ","color":"gray","italic":false}, {"nbt":"Placement","storage":"schwer:sgw_store","interpret":true,"color":"gray","italic":false}], {"text":""}]}}
# Text resolves with extra nested styling in some update?? Manually restructure (XYZ)
data modify block ~ ~ ~ front_text.messages[1].extra[0].text set from block ~ ~ ~ front_text.messages[1].extra[0].extra[].text
data modify block ~ ~ ~ front_text.messages[1].extra[2].text set from block ~ ~ ~ front_text.messages[1].extra[2].extra[].text
data modify block ~ ~ ~ front_text.messages[1].extra[4].text set from block ~ ~ ~ front_text.messages[1].extra[4].extra[].text
data remove block ~ ~ ~ front_text.messages[1].extra[].extra
# Append lore for Dimension, Destination, and Placement
data modify entity @s Item.components."minecraft:lore" append from block ~ ~ ~ front_text.messages[0]
data modify entity @s Item.components."minecraft:lore" append from block ~ ~ ~ front_text.messages[1]
data modify entity @s Item.components."minecraft:lore" append from block ~ ~ ~ front_text.messages[2]

# Remove dynamic lore sign
setblock ~ ~ ~ air

# Change name and color based on dimension
data modify entity @s Item.components."minecraft:custom_name" set value {"text":"Gateway Charge","color":"#C77AFF","italic":false}
execute if data entity @s {Item: {components: { "minecraft:custom_data": {Dimension: "minecraft:overworld"}}}} run data modify entity @s Item.components."minecraft:custom_name" set value {"text":"Gateway Charge","color":"green","italic":false}
execute if data entity @s {Item: {components: { "minecraft:custom_data": {Dimension: "minecraft:the_nether"}}}} run data modify entity @s Item.components."minecraft:custom_name" set value {"text":"Gateway Charge","color":"red","italic":false}
execute if data entity @s {Item: {components: { "minecraft:custom_data": {Dimension: "minecraft:the_end"}}}} run data modify entity @s Item.components."minecraft:custom_name" set value {"text":"Gateway Charge","color":"light_purple","italic":false}

# Add enchantment glint
data modify entity @s Item.components."minecraft:enchantment_glint_override" set value 1b

# Play sound for feedback
playsound minecraft:block.amethyst_cluster.place master @a ~ ~ ~


function gateways:clean
