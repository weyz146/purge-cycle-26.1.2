scoreboard players operation #loss pc_sys = @s pc_points
scoreboard players operation #loss pc_sys /= #c10 pc_sys
scoreboard players operation @s pc_points -= #loss pc_sys
effect give @s minecraft:weakness 300 0 false
effect give @s minecraft:glowing 15 0 false
tellraw @s ["",{text:"[ТРЕВОГА] Сердце вашей коалиции разрушено! Потеряно -",color:"dark_red",bold:true},{score:{name:"#loss",objective:"pc_sys"},color:"red"},{text:" ОВ (Слабость 5 мин).",color:"red"}]
