# Executor: A player that just consumed Spores of Saturation

tellraw @a[tag=debug_harmony] [{"text":"[shroomhearth:harmony/advancement_reward/consume_spores/saturation] "},{"translate":"event.shroomhearth.spores_of_saturation"},{"text":" consumed by "},{"selector":"@s"}]

# Activate or extend Spores of Saturation
execute if score spores_of_saturation shroomhearth.harmony matches 1.. run function shroomhearth:harmony/spores/saturation/extend
execute unless score spores_of_saturation shroomhearth.harmony matches 1.. run function shroomhearth:harmony/spores/saturation/activate

# Play particles
particle minecraft:instant_effect{color: [0.97, 0.14, 0.13], scale: 2} ~ ~1 ~ 0.5 0.5 0.5 1 16

# Play sound
playsound minecraft:block.vault.open_shutter player @a ~ ~ ~ 1 1.35

# Grant advancement
advancement grant @s only shroomhearth:harmony/spore_barer

# Reset advancement trigger
advancement revoke @s only shroomhearth:harmony/consume_spores/saturation
