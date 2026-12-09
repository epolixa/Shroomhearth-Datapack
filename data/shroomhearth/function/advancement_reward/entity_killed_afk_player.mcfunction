# Executor: An afk player that was kiled by an entity
# Position: The player

tellraw @a[tag=debug_shroomhearth] [{"text":"[shroomhearth:advancement_reward/entity_killed_afk_player] "},{"selector":"@s"},{"text":" died while AFK"}]


# Revoke advancment
advancement revoke @s only shroomhearth:entity_killed_afk_player

# Kick the player
kick @s You were killed while AFK
