# Executor: Server
# Location: Spawn

tellraw @a[tag=debug_harmony] [{"text":"[shroomhearth:harmony/spores/saturation/1s] processing "},{"translate":"event.shroomhearth.spores_of_saturation"}]

# Reduce timer for Spores of Saturation
scoreboard players remove spores_of_saturation shroomhearth.harmony 1

# Update boss bar for Spores of Saturation duration
execute store result bossbar shroomhearth:spores_of_saturation value run scoreboard players get spores_of_saturation shroomhearth.harmony
bossbar set shroomhearth:spores_of_saturation players @a[scores={show_timer_bars=1}]

# Deactivate Spores of Saturation if score reached zero
execute if score spores_of_saturation shroomhearth.harmony matches ..0 run function shroomhearth:harmony/spores/saturation/deactivate

# Chance to play particle effect around players
execute as @r at @s if predicate shroomhearth:harmony/spores_particle_chance run particle minecraft:dust{color:[0.97, 0.14, 0.13], scale: 1} ~ ~1 ~ 10 10 10 0.01 1 force
