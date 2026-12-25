execute if score #p_hit pc_sys matches 1 run return 0
execute if score @s pc_id = #u_id pc_sys run return 0
execute if score #u_col pc_sys matches 1.. if score @s pc_col = #u_col pc_sys run return 0

scoreboard players set #p_hit pc_sys 1
execute store result score #prand pc_sys run random value 1..10
execute if score #prand pc_sys matches 1..7 at @s run playsound minecraft:entity.creeper.primed hostile @s ~ ~ ~ 1.4 1.0
execute if score #prand pc_sys matches 8..10 at @s run playsound minecraft:entity.warden.nearby_closest hostile @s ~ ~ ~ 1.4 1.0
execute as @a[tag=pc_panic_user,limit=1] run title @s actionbar {text:"👻 Свиток паники сработал за спиной врага!",color:"yellow"}
