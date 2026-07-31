#> Description: Gives the player zombie and skeleton variants that are not the boss.

# Alternative to Zombie (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 1 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/husk
execute as @s at @s if score &ogvz ogvz.game.boss matches 1 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/drowned
execute as @s at @s if score &ogvz ogvz.game.boss matches 1 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/vindicator

# Alternative to Husk (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 2 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/zombie
execute as @s at @s if score &ogvz ogvz.game.boss matches 2 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/drowned
execute as @s at @s if score &ogvz ogvz.game.boss matches 2 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/vindicator

# Alternative to Drowned (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 3 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/zombie
execute as @s at @s if score &ogvz ogvz.game.boss matches 3 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/husk
execute as @s at @s if score &ogvz ogvz.game.boss matches 3 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/vindicator

# Alternative to Vindicator (10% each)
execute as @s at @s if score &ogvz ogvz.game.boss matches 4 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/zombie
execute as @s at @s if score &ogvz ogvz.game.boss matches 4 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/husk
execute as @s at @s if score &ogvz ogvz.game.boss matches 4 if predicate {condition:"minecraft:random_chance",chance:0.10} run return run function ogvz:give/disc/zombie/drowned
