#> Description: Decrements the in-flight lifespan timer for pollen bomb

# If the pollen bomb timer has reached 0, kill the pollem bomb and return.
execute as @e[tag=pollen.bomb,scores={ogvz.marker.pollen_bomb.flight.ticks=..0}] run return run kill @s

# Decrement the pollen flight timer by 1.
scoreboard players remove @s ogvz.marker.pollen_bomb.flight.ticks 1
