# Executor: A player who has a non-zero movement tracking score
# Position: The player entity

tellraw @a[tag=debug_shroomhearth] [{"text":"[shroomhearth:advancement_reward/player_is_not_active] "},{"selector":"@s"},{"text":" is not active"}]


# Increment player_inactive
scoreboard players add @s player_inactive 1

# Add afk tag after 20 minutes of inactivity
execute if score detect_afk shroomhearth matches 1 as @s[tag=!afk,scores={player_inactive=1200..}] run function shroomhearth:set_afk

# Revoke advancement
advancement revoke @s only shroomhearth:player_is_not_active