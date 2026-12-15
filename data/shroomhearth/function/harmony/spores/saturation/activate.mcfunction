# Executor: A player that just consumed Spores of Saturation
# Location: The player's current location

tellraw @a[tag=debug_harmony] [{"text":"[shroomhearth:harmony/spores/saturation/activate] "},{"translate":"event.shroomhearth.spores_of_saturation"},{"text":" activated by "},{"selector":"@s"}]

# Update active spores if not already active
scoreboard players add active_spores shroomhearth.harmony 1

# Add value to timer - 3600 seconds in an hour
scoreboard players add spores_of_saturation shroomhearth.harmony 3600

# Create bossbar
bossbar add shroomhearth:spores_of_saturation [{"color":"#F82421","translate":"event.shroomhearth.spores_of_saturation"},{"color":"white","text":" - "},{"selector": "@s"}]
bossbar set shroomhearth:spores_of_saturation max 3600
bossbar set shroomhearth:spores_of_saturation style progress
bossbar set shroomhearth:spores_of_saturation value 3600
bossbar set shroomhearth:spores_of_saturation visible true
bossbar set shroomhearth:spores_of_saturation players @a[scores={show_timer_bars=1}]

# Announce activation
tellraw @a [{"color":"#F82421","text":"["},{"translate":"event.shroomhearth.spores_of_saturation","hover_event":{"action":"show_text","value":{"translate":"event.shroomhearth.spores_of_saturation.tooltip"}}},{"text":"]"},{"color":"white","text":" were dispersed by "},{"selector":"@s"}]

# Play sound 
execute as @a at @s run playsound block.beacon.power_select player @s ~ ~ ~ 1 1.7
