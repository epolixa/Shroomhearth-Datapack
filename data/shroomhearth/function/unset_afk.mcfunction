# Executor: A player who is tagged as afk and has become active
# Position: The player entity

tellraw @a[tag=debug_shroomhearth] [{"text":"[shroomhearth:unset_afk] "},{"selector":"@s"},{"text":" is no longer afk"}]


# Remove afk tag
tag @s remove afk

# Send message to the player
tellraw @s [{"text":"You are no longer AFK"}]
