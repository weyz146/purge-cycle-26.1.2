# Проверка целостности всех установленных Сердец Коалиций
execute as @e[type=minecraft:marker,tag=pc_heart_c1] at @s unless block ~ ~ ~ minecraft:lodestone run function purge_cycle:coalition/heart_broken_c1
execute as @e[type=minecraft:marker,tag=pc_heart_c2] at @s unless block ~ ~ ~ minecraft:lodestone run function purge_cycle:coalition/heart_broken_c2
execute as @e[type=minecraft:marker,tag=pc_heart_c3] at @s unless block ~ ~ ~ minecraft:lodestone run function purge_cycle:coalition/heart_broken_c3
execute as @e[type=minecraft:marker,tag=pc_heart_c4] at @s unless block ~ ~ ~ minecraft:lodestone run function purge_cycle:coalition/heart_broken_c4
