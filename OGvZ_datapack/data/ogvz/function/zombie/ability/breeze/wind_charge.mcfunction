#> Description: Shoot a wind charge.

# Display a fail message and return if ability is on cooldown.
execute if entity @s[scores={ogvz.breeze.wind_charge.cooldown.seconds=1..}] run title @s actionbar [ \
  "", \
  {text:"[Wind Charge]",bold:true,color:"red"}, \
  {text:" You have ",color:"red"}, \
  {"score":{"name":"@s","objective":"ogvz.breeze.wind_charge.cooldown.seconds"},bold:true,color:"red"}, \
  {text:" seconds remaining!",color:"red"} \
]
execute if entity @s[scores={ogvz.breeze.wind_charge.cooldown.seconds=1..}] run return 0

# Set cooldown.
scoreboard players set @s ogvz.breeze.wind_charge.cooldown.seconds 4

# Display an activation message.
title @s actionbar [ \
  "", \
  {text:"[Wind Charge]",bold:true,color:"green"}, \
  {text:" Poof!",color:"green"} \
]

# Play an activation sound.
playsound minecraft:entity.breeze.shoot player @a ~ ~ ~ 1 1

# Summon a vector marker and point it in the same direction as the player, lastly teleport it forward, so it can be considered a vector.
# You can change the speed of the wind charge by modifying the length of the marker teleport.
execute in minecraft:overworld positioned 0.0 0.0 0.0 summon minecraft:marker run tag @s add temp.vector
execute rotated as @s run rotate @n[type=minecraft:marker,tag=temp.vector] ~ ~
execute as @n[type=minecraft:marker,tag=temp.vector] at @s run tp @s ^ ^ ^0.1

# Summon a wind charge and give it a temporary tag.
execute at @s anchored eyes positioned ^ ^ ^0.5 summon minecraft:wind_charge run tag @s add temp.processing

# Set the wind charge's acceleration.
data modify entity @n[type=minecraft:wind_charge,tag=temp.processing] acceleration_power set value 0.1d

# Copy the vector values into the motion values of the wind charge.
data modify entity @n[type=minecraft:wind_charge,tag=temp.processing] Motion[0] set from entity @n[type=minecraft:marker,tag=temp.vector] Pos[0]
data modify entity @n[type=minecraft:wind_charge,tag=temp.processing] Motion[1] set from entity @n[type=minecraft:marker,tag=temp.vector] Pos[1]
data modify entity @n[type=minecraft:wind_charge,tag=temp.processing] Motion[2] set from entity @n[type=minecraft:marker,tag=temp.vector] Pos[2]

# Set the wind charge's owner to the UUID of the player that shot it.
data modify entity @n[type=minecraft:wind_charge,tag=temp.processing] Owner set from entity @s UUID

# Set the wind charge's lifetime. With speed of 0.1, acceleration of 0.1 and lifetime of 50 ticks, the wind charge travels ~64 blocks.
# scoreboard players set @n[type=minecraft:wind_charge,tag=temp.processing] ogvz.blaze.wind_charge.lifetime.ticks 50

# Add a new tag and remove the temporary one from the wind charge.
tag @n[type=minecraft:wind_charge,tag=temp.processing] add ogvz.projectile.breeze_wind_charge
tag @n[type=minecraft:wind_charge,tag=temp.processing] remove temp.processing

# Kill the temporary marker.
kill @e[type=minecraft:marker,tag=temp.vector]
