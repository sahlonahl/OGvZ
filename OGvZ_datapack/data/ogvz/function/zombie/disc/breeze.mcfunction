#> Description: Turns the player into the Breeze.

# Clear the player's inventory and effects.
clear @s
effect clear @s

# Give player temporary spawn effects
execute as @s at @s run function ogvz:zombie/spawn_effects

# Remove tags, attributes and clear scoreboards off the player.
execute as @s at @s run function ogvz:misc/remove_tags
execute as @s at @s run function ogvz:misc/remove_attributes
execute as @s at @s run function ogvz:misc/clear_scoreboards

# Give the player the proper tags.
tag @s add ogvz.zombie
tag @s add ogvz.zombie.class
tag @s add ogvz.zombie.class.breeze

# Give the player the air element tag.
tag @s add ogvz.zombie.element.air

# Attributes: immune to fall damage, jump boost and slowfalling
attribute @s minecraft:fall_damage_multiplier modifier add ogvz:blaze.fall_immunity -1 add_value
attribute @s minecraft:jump_strength modifier add ogvz:breeze.jump_strength 0.2 add_value
attribute @s minecraft:gravity modifier add ogvz:breeze.gravity -0.5 add_multiplied_total

# Put the player on the breeze zombie team.
team join z3BREEZE @s

### Equip the player with breeze armor (leather tier).
# Head (Helmet)
item replace entity @s armor.head with minecraft:leather_helmet[ \
  minecraft:unbreakable={}, \
  minecraft:item_name={text:"Breeze Head",color:"aqua"}, \
  minecraft:item_model="ogvz:breeze_head", \
  minecraft:equippable={slot:"head"}, \
  minecraft:enchantment_glint_override=false, \
  minecraft:enchantments={ \
    "minecraft:binding_curse":1, \
    "ogvz:wind_immunity":1 \
  }, \
  minecraft:attribute_modifiers=[ \
    {type:"minecraft:armor",amount:1,operation:"add_value",slot:"head",id:"ogvz:head"} \
  ], \
  minecraft:tooltip_display={ \
    hidden_components:[ \
      "minecraft:unbreakable" \
    ] \
  } \
]
# Chestplate
item replace entity @s armor.chest with minecraft:leather_chestplate[ \
  minecraft:unbreakable={}, \
  minecraft:item_name={text:"Breeze Chestplate"}, \
  minecraft:dyed_color=14202623, \
  minecraft:enchantment_glint_override=false, \
  minecraft:enchantments={ \
    "blast_protection":4, \
    "minecraft:binding_curse":1, \
    "ogvz:wind_immunity":1 \
  }, \
  minecraft:attribute_modifiers=[ \
    {type:"minecraft:armor",amount:3,operation:"add_value",slot:"chest",id:"ogvz:chest"} \    
  ], \
  minecraft:tooltip_display={ \
    hidden_components:[ \
      "minecraft:dyed_color" \
    ] \
  } \
]
# Leggings
item replace entity @s armor.legs with minecraft:leather_leggings[ \
  minecraft:unbreakable={}, \
  minecraft:item_name={text:"Breeze Leggings"}, \
  minecraft:dyed_color=11103736, \
  minecraft:enchantment_glint_override=false, \
  minecraft:enchantments={ \
    "minecraft:binding_curse":1, \
    "ogvz:wind_immunity":1 \
  }, \
  minecraft:attribute_modifiers=[ \
    {type:"minecraft:armor",amount:2,operation:"add_value",slot:"legs",id:"ogvz:legs"} \
  ], \
  minecraft:tooltip_display={ \
    hidden_components:[ \
      "minecraft:dyed_color" \
    ] \
  } \
]
# Boots
item replace entity @s armor.feet with minecraft:leather_boots[ \
  minecraft:unbreakable={}, \
  minecraft:item_name={text:"Breeze Boots"}, \
  minecraft:dyed_color=4549262, \
  minecraft:enchantment_glint_override=false, \
  minecraft:enchantments={ \
    "minecraft:binding_curse":1, \
    "ogvz:wind_immunity":1, \
    "minecraft:feather_falling":10 \
  }, \
  minecraft:attribute_modifiers=[ \
    {type:"minecraft:armor",amount:1,operation:"add_value",slot:"feet",id:"ogvz:feet"} \
  ], \
  minecraft:tooltip_display={ \
    hidden_components:[ \
      "minecraft:dyed_color" \
    ] \
  } \
]

### Give the player all the breeze items.
# Windcharge
give @s minecraft:carrot_on_a_stick[ \
  minecraft:custom_data={active_id:6290}, \
  minecraft:item_model="minecraft:wind_charge", \
  minecraft:unbreakable={}, \
  minecraft:item_name={text:"Windcharge",color:"gold"}, \
  minecraft:lore=[ \
    {text:"Shoot a Windcharge that deals no",color:"blue"}, \
    {text:"damage and knocks people back.",color:"blue"}, \
    {text:"4 second cooldown",color:"red",italic:false}, \
    {text:"Active Ability",color:"green",italic:false} \
  ], \
  minecraft:tooltip_display={ \
    hidden_components:[ \
      "minecraft:unbreakable" \
    ] \
  } \
]
# Firefly
# give @s minecraft:carrot_on_a_stick\
[ \
  minecraft:custom_data={active_id:6301}, \
  minecraft:item_model="ogvz:firefly", \
  minecraft:unbreakable={}, \
  minecraft:item_name={text:"Firefly",color:"gold"}, \
  minecraft:lore=[ \
    {text:"Turn into a fireball and fly in",color:"blue"}, \
    {text:"the direction you are looking.",color:"blue"}, \
    {text:"You are invulnerable in this",color:"blue"}, \
    {text:"state.",color:"blue"}, \
    {text:"15 second cooldown",color:"red",italic:false}, \
    {text:"Active Ability",color:"green",italic:false} \
  ], \
  minecraft:tooltip_display={ \
    hidden_components:[ \
      "minecraft:unbreakable" \
    ] \
  } \
]

# Breeze Rod Weapon
give @s minecraft:breeze_rod[ \
  minecraft:unbreakable={}, \
  minecraft:item_name={text:"Windy Breeze Rod",color:"gold"}, \
  minecraft:enchantments={knockback:3} \
]
# mysterious next item

# Steak x64
give @s minecraft:cooked_beef 64

# give the player a shrine tracking compass
function ogvz:zombie/shrine_compass

# Give the player the Ender Eye ability if the ender portal exists.
execute if entity @e[type=minecraft:marker,tag=ogvz.marker.ender_portal] as @s at @s run function ogvz:give/other/ender_eye

# Give the player the Suicide Pill.
execute as @s at @s run function ogvz:give/hidden/suicide_pill_slot_0

# Give the player the punish tag and set a timer for it's removal.
tag @s add ogvz.zombie.punish
scoreboard players set @s ogvz.zombie.punish_timer.ticks 600

# Dismount the player so they can move.
ride @s dismount
