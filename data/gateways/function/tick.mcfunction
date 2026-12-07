schedule function gateways:tick 1

# bottle_gateway
execute as @e[type=item,nbt={OnGround: 1b},nbt={Item: {id: "minecraft:amethyst_shard", count: 1, components: {"minecraft:custom_name": "Gateway Essence"}}}] at @s unless data entity @s Item.components."minecraft:custom_data".Placement if block ~ ~ ~ air run function gateways:bottle_gateway
execute as @e[type=item,nbt={OnGround: 1b},nbt={Item: {id: "minecraft:amethyst_shard", count: 1, components: {"minecraft:custom_name": "Gateway Extract"}}}] at @s unless data entity @s Item.components."minecraft:custom_data".Placement if block ~ ~ ~ air run function gateways:bottle_gateway

# unbottle_gateway
execute as @e[type=item,nbt={Item: {id: "minecraft:amethyst_shard"}}] at @s unless data entity @s Item.components."minecraft:enchantment_glint_override" if data entity @s Item.components."minecraft:custom_data".Placement run function gateways:unbottle_gateway

# place_gateway
execute as @e[type=item,nbt={OnGround: 1b},predicate=gateways:in_overworld,nbt={Item: {id: "minecraft:amethyst_shard", count: 1, components: {"minecraft:custom_data": {Dimension: "minecraft:overworld"}}}}] at @s if data entity @s Item.components."minecraft:custom_data".Placement if block ~ ~-1 ~ minecraft:lodestone run function gateways:place_gateway
execute as @e[type=item,nbt={OnGround: 1b},predicate=gateways:in_the_nether,nbt={Item: {id: "minecraft:amethyst_shard", count: 1, components: {"minecraft:custom_data": {Dimension: "minecraft:the_nether"}}}}] at @s if data entity @s Item.components."minecraft:custom_data".Placement if block ~ ~-1 ~ minecraft:lodestone run function gateways:place_gateway
execute as @e[type=item,nbt={OnGround: 1b},predicate=gateways:in_the_end,nbt={Item: {id: "minecraft:amethyst_shard", count: 1, components: {"minecraft:custom_data": {Dimension: "minecraft:the_end"}}}}] at @s if data entity @s Item.components."minecraft:custom_data".Placement if block ~ ~-1 ~ minecraft:lodestone run function gateways:place_gateway
# Experimental; for custom dimensions (untested ^^; )
execute as @e[type=item,nbt={OnGround: 1b},predicate=!gateways:in_overworld,predicate=!gateways:in_the_nether,predicate=!gateways:in_the_end,nbt={Item: {id: "minecraft:amethyst_shard", count: 1}}] at @s if data entity @s Item.components."minecraft:custom_data".Placement if block ~ ~-1 ~ minecraft:lodestone run function gateways:place_gateway

# tnt_gateway
execute as @e[type=tnt] at @s if block ~ ~-0.01 ~ minecraft:end_gateway positioned ~ ~-0.01 ~ run function gateways:tnt_gateway
