# Executor: Server
# Location: Spawn

tellraw @a[tag=debug_harmony] [{"text":"[shroomhearth:harmony/spores/saturation/deactivate] deactivating "},{"translate":"event.shroomhearth.spores_of_saturation"}]

# Remove bossbar
bossbar remove shroomhearth:spores_of_saturation

# Announce expiration
tellraw @a [{"color":"#F82421","text":"["},{"translate":"event.shroomhearth.spores_of_saturation","hover_event":{"action":"show_text","value":{"translate":"event.shroomhearth.spores_of_saturation.tooltip"}}},{"text":"]"},{"color":"white","text":" have dissipated"}]

# Play sound
execute as @a at @s run playsound block.beacon.deactivate player @s ~ ~ ~ 1 1.7

# Update active spores
scoreboard players remove active_spores shroomhearth.harmony 1
