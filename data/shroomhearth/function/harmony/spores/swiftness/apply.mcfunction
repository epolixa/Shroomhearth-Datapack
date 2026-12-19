# Executor: A player or mount that should have Spores of Swiftness applied
# Location: Root

tellraw @a[tag=debug_harmony] [{"text":"[shroomhearth:harmony/spores/swiftness/apply] applying spores.swiftness attribute modifier to "},{"selector":"@s"}]

# Apply Spores of Swiftness attribute modifier
attribute @s minecraft:movement_speed modifier add shroomhearth:spores_of_swiftness.movement_speed 0.4 add_multiplied_base
attribute @s minecraft:flying_speed modifier add shroomhearth:spores_of_swiftness.flying_speed 0.4 add_multiplied_base

# Tag the entity to indicate it has Spores of Swiftness
tag @s add spores_of_swiftness
