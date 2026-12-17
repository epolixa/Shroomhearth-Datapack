# Executor: A player or mount that should have Spores of Swiftness removed
# Location: Root

tellraw @a[tag=debug_harmony] [{"text":"[shroomhearth:harmony/spores/swiftness/remove] removing spores.swiftness attribute modifier from "},{"selector":"@s"}]

# Remove Spores of Swiftness attribute modifier
attribute @s minecraft:movement_speed modifier remove shroomhearth:spores_of_swiftness.movement_speed
attribute @s minecraft:flying_speed modifier remove shroomhearth:spores_of_swiftness.flying_speed

# Tag the entity to indicate it no longer has Spores of Swiftness
tag @s remove spores_of_swiftness
