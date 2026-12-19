# Executor: A player who just consumed hunger-restoring food

tellraw @a[tag=debug_harmony] [{"text":"[shroomhearth:harmony/advancement_reward/consume_hunger_restoring_food] "},{"selector":"@s"},{"text":" consumed hunger-restoring food"}]
  
# Apply saturation effect if the player has spores of saturation score of 1 or more
execute if score spores_of_saturation shroomhearth.harmony matches 1.. run effect give @s minecraft:saturation 1

# Reset advancement trigger
advancement revoke @s only shroomhearth:harmony/consume_hunger_restoring_food
