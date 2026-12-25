# Запрет взрывных сущностей в Перемирие и Цикле 1 («Ночь ножей»)
execute as @e[type=minecraft:end_crystal] at @s run tellraw @a[distance=..12] {text:"[ЭСКАЛАЦИЯ] Кристаллы Энда открываются только с 3-й Судной ночи!",color:"red"}
kill @e[type=minecraft:end_crystal]
execute as @e[type=minecraft:tnt_minecart] at @s run tellraw @a[distance=..12] {text:"[ЭСКАЛАЦИЯ] Динамитные вагонетки открываются со 2-й Судной ночи!",color:"red"}
kill @e[type=minecraft:tnt_minecart]
execute as @e[type=minecraft:wither] at @s run tellraw @a[distance=..24] {text:"[ЭСКАЛАЦИЯ] Призыв Визера открывается только с 3-й Судной ночи!",color:"red"}
kill @e[type=minecraft:wither]
