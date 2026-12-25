# Запрет Кристаллов Энда и Визера в Цикле 2 («Осада», TNT уже разрешён!)
execute as @e[type=minecraft:end_crystal] at @s run tellraw @a[distance=..12] {text:"[ЭСКАЛАЦИЯ] Кристаллы Энда открываются только с 3-й Судной ночи!",color:"red"}
kill @e[type=minecraft:end_crystal]
execute as @e[type=minecraft:wither] at @s run tellraw @a[distance=..24] {text:"[ЭСКАЛАЦИЯ] Призыв Визера открывается только с 3-й Судной ночи!",color:"red"}
kill @e[type=minecraft:wither]
