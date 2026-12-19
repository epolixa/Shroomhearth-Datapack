# Context: A harmony mushroom interaction entity that has been attacked and should drop an item before being removed.
# Position: The harmony mushroom interaction entity that was attacked.

tellraw @a[tag=debug_harmony] "[shroomhearth:harmony/harmony_cap/drop_item] dropping harmony cap item"


# Spawn items
loot spawn ~ ~ ~ loot shroomhearth:harmony/harmony_cap_entity

# Play a breaking sound effect
playsound minecraft:block.small_dripleaf.break block @a ~ ~ ~ 1 0.9

# Breaking particles
particle minecraft:end_rod ~ ~0.1875 ~ 0.2 0.2 0.2 0.03 3

# Spawn experience
execute as @s[tag=player_hurt_harmony_cap] run summon minecraft:experience_orb

# Remove the harmony mushroom interaction entity and attached display entity
execute on passengers run kill @s[tag=harmony_cap]
kill @s