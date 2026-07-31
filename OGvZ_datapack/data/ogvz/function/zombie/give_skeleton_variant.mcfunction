#> Description: Gives the player zombie and skeleton variants that are not the boss.

# Alternative to skeleton (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 1 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/wither_skeleton
execute as @s at @s if score &ogvz ogvz.game.boss matches 1 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/guardian
execute as @s at @s if score &ogvz ogvz.game.boss matches 1 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/pillager

# Alternative to wither_skeleton (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 2 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/skeleton
execute as @s at @s if score &ogvz ogvz.game.boss matches 2 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/guardian
execute as @s at @s if score &ogvz ogvz.game.boss matches 2 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/pillager

# Alternative to guardian (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 3 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/skeleton
execute as @s at @s if score &ogvz ogvz.game.boss matches 3 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/wither_skeleton
execute as @s at @s if score &ogvz ogvz.game.boss matches 3 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/pillager

# Alternative to pillager (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 4 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/skeleton
execute as @s at @s if score &ogvz ogvz.game.boss matches 4 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/wither_skeleton
execute as @s at @s if score &ogvz ogvz.game.boss matches 4 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/guardian
